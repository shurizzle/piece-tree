//! Reading the tty for the event loop (unix).
//!
//! The loop takes the tty as a file descriptor (`calloop::generic::Generic`). Some descriptors the poller of a platform cannot take:
//! kqueue refuses a tty opened by name (`/dev/tty`, which is what `rim -` has, with stdin the text), and then `insert_source` fails with
//! `EINVAL`. For those, and whenever `RIM_INPUT_THREAD=1` (so that both paths are tried on every platform), `Thread` reads it: a thread
//! that waits with `select(2)`, the one call macOS has for a tty by name (what `filedescriptor::poll` does there for the libraries that read a tty by name), and sends what it reads to the loop through a channel that wakes it.
//!
//! The thread can be put on hold (`Thread::hold`), which `query_terminal` does while it reads the answer of the terminal itself: the
//! thread is outside of any read when `hold` returns, and reads nothing until the guard is dropped. (The commands rim starts take no
//! input from the tty: `system()` and the shell of a wildcard have `/dev/null` or a pipe.)

use std::io;
use std::os::fd::{AsFd, AsRawFd, OwnedFd};
use std::sync::Arc;
use std::sync::atomic::{AtomicUsize, Ordering};

use calloop::channel::Sender;
use parking_lot::{Condvar, Mutex};
use rustix::event::{
    FdSetElement, FdSetIter, fd_set_bound, fd_set_insert, fd_set_num_elements, select,
};

/// What `hold` and the thread share.
struct Shared {
    state: Mutex<State>,
    changed: Condvar,
    /// The write end of the pipe that wakes the thread out of `select`.
    wake: OwnedFd,
}

#[derive(Default)]
struct State {
    held: bool,
    /// The thread is outside of a read, waiting for the hold to end.
    parked: bool,
}

/// The thread that reads the tty, as seen from the loop.
pub struct Thread {
    shared: Arc<Shared>,
    /// Chunks sent and not yet taken by the loop (`input_waiting`).
    queued: Arc<AtomicUsize>,
}

/// While it lives the thread reads nothing.
pub struct Hold(Arc<Shared>);

impl Drop for Hold {
    fn drop(&mut self) {
        self.0.state.lock().held = false;
        self.0.changed.notify_all();
    }
}

impl Thread {
    /// Starts the thread on `tty`; what it reads goes to `tx` (the loop wakes, takes the chunk and lowers `counter`).
    pub fn spawn(tty: OwnedFd, tx: Sender<Vec<u8>>) -> io::Result<Self> {
        let (wake_rd, wake_wr) = rustix::pipe::pipe()?;
        rustix::fs::fcntl_setfl(&wake_rd, rustix::fs::OFlags::NONBLOCK)?;
        let shared = Arc::new(Shared {
            state: Mutex::new(State::default()),
            changed: Condvar::new(),
            wake: wake_wr,
        });
        let queued = Arc::new(AtomicUsize::new(0));
        let (s, q) = (Arc::clone(&shared), Arc::clone(&queued));
        std::thread::Builder::new()
            .name("rim-tty".into())
            .spawn(move || run(&s, &tty, &wake_rd, &tx, &q))?;
        Ok(Self { shared, queued })
    }

    /// Puts the thread on hold: it is outside of a read when this returns.
    pub fn hold(&self) -> Hold {
        let mut st = self.shared.state.lock();
        st.held = true;
        // Out of `select` if it is in it; a full pipe means it is already woken.
        let _ = rustix::io::write(&self.shared.wake, &[0]);
        while !st.parked {
            self.shared.changed.wait(&mut st);
        }
        drop(st);
        Hold(Arc::clone(&self.shared))
    }

    /// The count the loop lowers as it takes each chunk.
    pub fn counter(&self) -> Arc<AtomicUsize> {
        Arc::clone(&self.queued)
    }
}

/// The thread: waits for the tty (or for the wake pipe), reads once, sends, again, until the loop is gone.
fn run(shared: &Shared, tty: &OwnedFd, wake: &OwnedFd, tx: &Sender<Vec<u8>>, queued: &AtomicUsize) {
    let (fd, wfd) = (tty.as_raw_fd(), wake.as_raw_fd());
    let mut buf = [0u8; 4096];
    loop {
        {
            let mut st = shared.state.lock();
            while st.held {
                st.parked = true;
                shared.changed.notify_all();
                shared.changed.wait(&mut st);
            }
            st.parked = false;
        }
        let mut set = vec![FdSetElement::default(); fd_set_num_elements(2, fd.max(wfd) + 1)];
        fd_set_insert(&mut set, fd);
        fd_set_insert(&mut set, wfd);
        // SAFETY: `fd` and `wfd` are open for as long as `tty` and `wake`, which this function borrows.
        match unsafe { select(fd_set_bound(&set), Some(&mut set), None, None, None) } {
            Ok(_) => {}
            Err(rustix::io::Errno::INTR) => continue,
            Err(_) => return,
        }
        let ready: Vec<_> = FdSetIter::new(&set).collect();
        if ready.contains(&wfd) {
            // A hold, or the end: the top of the loop knows which.
            let mut sink = [0u8; 64];
            while rustix::io::read(wake, &mut sink).is_ok_and(|n| n > 0) {}
        }
        if ready.contains(&fd) {
            // Read under the lock, so a hold that began meanwhile finds the thread parked or waits until it is.
            let st = shared.state.lock();
            if st.held {
                continue;
            }
            match rustix::io::read(tty, &mut buf) {
                Ok(0) | Err(rustix::io::Errno::BADF) => return,
                Ok(n) => {
                    queued.fetch_add(1, Ordering::AcqRel);
                    drop(st);
                    if tx.send(buf[..n].to_vec()).is_err() {
                        return;
                    }
                }
                Err(_) => {}
            }
        }
    }
}

/// Whether input waits on `fd`: a tty that is stdin answers `FIONREAD` with the bytes it has (`input_waiting`). `poll` with no wait took
/// ~50 µs a call on a tty on macOS and the loop asks after every event: 1000 times for a paste of 1 MiB.
pub fn readable_now(fd: impl AsFd) -> bool {
    rustix::io::ioctl_fionread(fd).is_ok_and(|n| n > 0)
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::io::Write;
    use std::time::Duration;

    #[cfg_attr(
        miri,
        ignore = "needs select(2) and a thread: foreign code Miri cannot run"
    )]
    #[test]
    fn the_thread_reads_what_a_pipe_gets_and_stops_on_hold() {
        let (rd, wr) = rustix::pipe::pipe().unwrap();
        let (tx, rx) = calloop::channel::channel::<Vec<u8>>();
        let t = Thread::spawn(rd, tx).unwrap();
        let mut got = Vec::new();
        let mut el: calloop::EventLoop<Vec<u8>> = calloop::EventLoop::try_new().unwrap();
        el.handle()
            .insert_source(rx, |ev, _, got| {
                if let calloop::channel::Event::Msg(m) = ev {
                    got.extend(m);
                }
            })
            .unwrap();
        let mut w = std::fs::File::from(wr);
        w.write_all(b"abc").unwrap();
        while got.len() < 3 {
            el.dispatch(Some(Duration::from_millis(500)), &mut got)
                .unwrap();
            while t.counter().load(Ordering::Acquire) > 0 {
                t.counter().fetch_sub(1, Ordering::AcqRel);
            }
        }
        assert_eq!(got, b"abc");
        // On hold it reads nothing, and takes it after.
        let hold = t.hold();
        w.write_all(b"def").unwrap();
        el.dispatch(Some(Duration::from_millis(150)), &mut got)
            .unwrap();
        assert_eq!(got, b"abc");
        drop(hold);
        while got.len() < 6 {
            el.dispatch(Some(Duration::from_millis(500)), &mut got)
                .unwrap();
        }
        assert_eq!(got, b"abcdef");
    }
}
