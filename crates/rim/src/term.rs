//! The terminal as the OS gives it (unix): the descriptor of the tty, raw mode, and the size of the window.
//!
//! The tty is stdin when stdin is one, else `/dev/tty` (`rim -` has the text on stdin and the keys on the tty).

use std::fs::OpenOptions;
use std::io;
use std::os::fd::{AsFd, BorrowedFd, OwnedFd};
use std::sync::OnceLock;

use rustix::termios::{self, OptionalActions, Termios};

/// The tty, found once: a descriptor of its own, so it outlives what the process does with stdin.
fn tty() -> io::Result<BorrowedFd<'static>> {
    static TTY: OnceLock<Option<OwnedFd>> = OnceLock::new();
    let fd = TTY.get_or_init(|| {
        let stdin = io::stdin();
        if termios::isatty(&stdin) {
            stdin.as_fd().try_clone_to_owned().ok()
        } else {
            OpenOptions::new()
                .read(true)
                .write(true)
                .open("/dev/tty")
                .ok()
                .map(OwnedFd::from)
        }
    });
    fd.as_ref()
        .map(OwnedFd::as_fd)
        .ok_or_else(|| io::Error::other("no terminal"))
}

/// The terminal is in raw mode (`cfmakeraw`: no echo, no line editing, no signals from keys, every byte as it is) while this lives.
pub struct RawMode {
    saved: Termios,
    raw: Termios,
}

impl RawMode {
    pub fn enter() -> io::Result<Self> {
        Self::enter_on(tty()?)
    }

    fn enter_on(fd: BorrowedFd<'_>) -> io::Result<Self> {
        let saved = termios::tcgetattr(fd)?;
        let mut raw = saved.clone();
        raw.make_raw();
        termios::tcsetattr(fd, OptionalActions::Now, &raw)?;
        Ok(Self { saved, raw })
    }

    /// The terminal as it was before, while the process is stopped or runs something that owns it.
    pub fn suspend(&self) -> io::Result<()> {
        self.leave_on(tty()?)
    }

    /// Raw mode again after `suspend`.
    pub fn resume(&self) -> io::Result<()> {
        termios::tcsetattr(tty()?, OptionalActions::Now, &self.raw)?;
        Ok(())
    }

    fn leave_on(&self, fd: BorrowedFd<'_>) -> io::Result<()> {
        termios::tcsetattr(fd, OptionalActions::Now, &self.saved)?;
        Ok(())
    }
}

impl Drop for RawMode {
    fn drop(&mut self) {
        if let Ok(fd) = tty() {
            let _ = self.leave_on(fd);
        }
    }
}

/// The size of the window: columns and rows.
pub fn size() -> io::Result<(u16, u16)> {
    size_on(tty()?)
}

fn size_on(fd: BorrowedFd<'_>) -> io::Result<(u16, u16)> {
    let w = termios::tcgetwinsize(fd)?;
    Ok((w.ws_col, w.ws_row))
}

#[cfg(test)]
mod tests {
    use super::*;
    use rustix::termios::LocalModes;

    /// A pty: its master side, and the slave a program would have as its terminal.
    fn pty() -> (OwnedFd, OwnedFd) {
        let (mut m, mut s) = (-1, -1);
        // SAFETY: `openpty` fills the two descriptors it is given and takes no other pointer.
        let r = unsafe {
            libc::openpty(
                &mut m,
                &mut s,
                std::ptr::null_mut(),
                std::ptr::null_mut(),
                std::ptr::null_mut(),
            )
        };
        assert_eq!(r, 0);
        // SAFETY: both descriptors were just opened and nothing else owns them.
        unsafe {
            (
                std::os::fd::FromRawFd::from_raw_fd(m),
                std::os::fd::FromRawFd::from_raw_fd(s),
            )
        }
    }

    #[cfg_attr(miri, ignore = "needs a pty: foreign code Miri cannot run")]
    #[test]
    fn raw_mode_turns_the_line_discipline_off_and_gives_it_back() {
        let (_master, slave) = pty();
        let cooked = termios::tcgetattr(&slave).unwrap().local_modes;
        assert!(cooked.contains(LocalModes::ICANON | LocalModes::ECHO));
        let raw = RawMode::enter_on(slave.as_fd()).unwrap();
        let during = termios::tcgetattr(&slave).unwrap().local_modes;
        assert!(!during.intersects(LocalModes::ICANON | LocalModes::ECHO | LocalModes::ISIG));
        raw.leave_on(slave.as_fd()).unwrap();
        // `PENDIN` is the kernel's own mark that input has to be retyped after a change of mode.
        assert_eq!(
            termios::tcgetattr(&slave).unwrap().local_modes - LocalModes::PENDIN,
            cooked
        );
    }

    #[cfg_attr(miri, ignore = "needs a pty: foreign code Miri cannot run")]
    #[test]
    fn the_size_is_columns_then_rows() {
        let (_master, slave) = pty();
        let w = libc::winsize {
            ws_row: 24,
            ws_col: 80,
            ws_xpixel: 0,
            ws_ypixel: 0,
        };
        // SAFETY: `TIOCSWINSZ` reads one `winsize` through the pointer, which is valid for the call.
        assert_eq!(
            unsafe {
                libc::ioctl(
                    std::os::fd::AsRawFd::as_raw_fd(&slave),
                    libc::TIOCSWINSZ,
                    &w,
                )
            },
            0
        );
        assert_eq!(size_on(slave.as_fd()).unwrap(), (80, 24));
    }
}
