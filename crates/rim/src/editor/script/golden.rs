//! Cases whose expected output was recorded from Neovim (`tools/vimscript_oracle.py`): each
//! script of a `cases/*.vim` file runs in the editor and what it prints must equal the section of
//! the `.golden` file, as `:redir` collected it.

use std::fs;

use crate::editor::tests::ed;

const SEP: &str = "\n\"---\n";

/// Scripts of a case file, and the outputs of its golden file.
fn load(vim: &str, golden: &str) -> (Vec<String>, Vec<String>) {
    let scripts = vim.split("\n\"---\n").map(str::to_string).collect();
    let outs = golden
        .split_once('\n')
        .expect("a version line")
        .1
        .split(SEP)
        .map(str::to_string)
        .collect();
    (scripts, outs)
}

/// Cases that differ from Neovim and are known to: (file, case numbers, from 0). Each phase of
/// docs/reference/vimscript.md empties its part of this list; it never grows.
/// The corpora whose cases make files and read the directory: each case runs in a directory of its own, as the oracle's does.
/// Corpora whose case file has a fixed path, the one `tools/vimscript_oracle.py` gives it: their cases match patterns against the
/// name of the script (`assert_fails()` and its context), which must not depend on a random directory.
const FIXED_CASE_PATH: &[&str] = &["testing"];
const CWD_CORPORA: &[&str] = &[
    "moreopts",
    "float",
    "compl13",
    "compl6",
    "compl9",
    "compl10",
    "compl11",
    "compl12",
    "verbose",
    "colors",
    "system",
    "morefuncs",
    "winargs",
    "blob2",
    "blob3",
    "blobargs",
    "expandone",
    "arglist",
    "cmdarg",
    "bufopts",
    "readerr",
    "bufline",
    "bufinfo",
    "tick",
    "nul",
    "sfname",
    "bufwin",
    "changelist",
    "setreg",
    "setlocal",
    "file",
    "buftype",
    "mkview",
    "arglocal",
    "sign",
    "signedit",
    "argidx",
    "textoff",
    "stlbuild",
    "stlopt",
    "readcmd",
    "filter",
    "autocmd4",
    "autocmd5",
    "autocmd6",
    "autocmd7",
    "autocmd10",
    "autocmd12",
    "autocmd16",
    "strfuncs",
    "sysfuncs",
    "filesearch",
    "testing",
    "localdir",
    "cdpath",
    "statefuncs",
    "miscfuncs",
    "ctx",
    "cmdlinecomp",
    "wildinsert",
    "compl2",
    "listdo",
    "gotofile",
    "tag",
    "qf",
    "qfwin",
    "tabpage",
    "bind",
    "autowrite",
    "diff",
    "checktime",
    "shada",
    "swap",
    "mksession",
    "mkrc",
    "readmsg",
    "lockmarks",
];

/// The current directory is the process's: the tests that change it take this lock for writing, the ones that read it (a
/// relative name, a wildcard) for reading.
pub(in crate::editor) static CWD_LOCK: parking_lot::RwLock<()> = parking_lot::RwLock::new(());

/// The corpora whose recorded output depends on real time (`job`: a shell that must exit within a `sleep 30m`): they
/// take `LOAD_LOCK` for writing, so no other corpus loads the cores while they run.
const TIMED_CORPORA: &[&str] = &["job"];

/// Every corpus takes this lock, for reading unless it is in `TIMED_CORPORA`; so does every editor a test makes (`load_share`), or
/// the editor tests, which take no corpus lock, would load the cores while `job` runs.
pub(in crate::editor) static LOAD_LOCK: parking_lot::RwLock<()> = parking_lot::RwLock::new(());

thread_local! {
    /// This thread runs the cases of a corpus of `TIMED_CORPORA` (`run_shard`): `run_as` holds `LOAD_LOCK` for writing, the editors
    /// of the cases take no share.
    static TIMED: std::cell::Cell<bool> = const { std::cell::Cell::new(false) };
}

/// The share of `LOAD_LOCK` an editor of a test holds (recursive: a corpus that holds a share makes editors, and a writer may be
/// waiting).
pub(in crate::editor) fn load_share() -> Option<parking_lot::RwLockReadGuard<'static, ()>> {
    (!TIMED.with(std::cell::Cell::get)).then(|| LOAD_LOCK.read_recursive())
}

/// The corpora whose `:ls t` sorts the buffers by the second they were last used in: Neovim recorded each case within one
/// second, so the clock stands still during a case (a loaded machine crosses a second between `:e a` and `:e b`).
const FROZEN_CLOCK_CORPORA: &[&str] = &["buffers4"];

// `insarrow.typed`: `3iab<Down>`; `layout`: see limitations.md.
const KNOWN: &[(&str, &[usize])] = &[
    ("range", &[]),
    ("typed", &[]),
    ("cmd", &[]),
    ("bar", &[]),
    ("let", &[]),
    ("funcs", &[]),
    ("expr", &[]),
    ("edge", &[]),
    ("args", &[]),
    ("mixed", &[]),
    ("extreme", &[]),
    ("triple", &[]),
    ("double", &[]),
    ("valid", &[]),
    ("sort", &[]),
    ("heredoc", &[]),
    ("heredoc.typed", &[]),
    ("function", &[]),
    ("function.typed", &[]),
    ("call", &[]),
    ("call2", &[]),
    ("call.typed", &[]),
    ("funcref", &[]),
    ("lambda", &[]),
    ("dictfunc", &[]),
    ("dictorder", &[]),
    ("try", &[]),
    ("try2", &[]),
    ("execute", &[]),
    ("append", &[]),
    ("append.typed", &[]),
    ("excur", &[]),
    ("normcur", &[]),
    ("defer", &[]),
    ("lock", &[]),
    ("lock2", &[]),
    ("trycall", &[]),
    ("callname", &[]),
    ("const", &[]),
    ("const.typed", &[]),
    ("linecmd", &[]),
    ("limits", &[]),
    ("marks", &[]),
    ("motions", &[]),
    ("searchchain", &[]),
    ("wrapscan", &[]),
    ("reselect", &[]),
    ("cdpath", &[]),
    ("subexpr", &[]),
    ("subexpr2", &[]),
    ("fmarks", &[]),
    ("putdot.typed", &[]),
    ("subg", &[]),
    ("sortretab", &[]),
    ("tabs", &[]),
    ("curswant", &[]),
    ("winview", &[]),
    ("vartabstop", &[]),
    ("smarttab", &[]),
    ("abort", &[]),
    ("fname", &[]),
    ("block", &[]),
    ("block2", &[]),
    ("block3", &[]),
    ("insarrow.typed", &[]),
    ("wordclass", &[]),
    ("cwempty", &[]),
    ("bigword", &[]),
    ("undo", &[]),
    ("undo2", &[]),
    ("undo.typed", &[]),
    ("typedstate.typed", &[]),
    ("marks2", &[]),
    ("jumps", &[]),
    ("winmarks", &[]),
    ("visual2", &[]),
    ("selection", &[]),
    ("selmot", &[]),
    ("selmoti", &[]),
    ("matchpct", &[]),
    ("brackets", &[]),
    ("seltag", &[]),
    ("region", &[]),
    ("selection2", &[]),
    ("undoline", &[]),
    ("bufarg", &[]),
    ("undolevels", &[]),
    ("undoflags", &[]),
    ("undosub", &[]),
    ("buffers", &[]),
    ("evalvars", &[]),
    ("evalvars2", &[]),
    ("buffuncs", &[]),
    ("buffers2", &[]),
    ("buffers3", &[]),
    ("buffers4", &[]),
    ("hidden", &[]),
    ("bufdel", &[]),
    ("windows", &[]),
    ("expandone", &[]),
    ("arglist", &[]),
    ("evalvars3", &[]),
    ("cmdarg", &[]),
    ("bufopts", &[]),
    ("escapes", &[]),
    ("readerr", &[]),
    ("bufline", &[]),
    ("bufinfo", &[]),
    ("tick", &[]),
    ("nul", &[]),
    ("bufvaropts", &[]),
    ("wincell", &[]),
    ("smoothscroll", &[]),
    ("cpon", &[]),
    ("lastst", &[]),
    ("lastst3", &[]),
    ("cmdheight0", &[]),
    ("splitmove", &[]),
    ("wheel", &[]),
    ("countins", &[]),
    ("inactive", &[]),
    ("scrolljump", &[]),
    ("editview", &[]),
    ("sidescroll", &[]),
    ("scroll", &[]),
    ("page", &[]),
    ("saveview", &[]),
    ("layout", &[]),
    ("topline", &[]),
    ("sfname", &[]),
    ("bufwin", &[]),
    ("match", &[]),
    ("changelist", &[]),
    ("setreg", &[]),
    ("setlocal", &[]),
    ("file", &[]),
    ("transchar", &[]),
    ("set", &[]),
    ("buftype", &[]),
    ("winfix", &[]),
    ("gscreen", &[]),
    ("wrapkeys", &[]),
    ("fold", &[]),
    ("fold2", &[]),
    ("fold3", &[]),
    ("fold4", &[]),
    ("fold5", &[]),
    ("fold6", &[]),
    ("fold7", &[]),
    ("fold8", &[]),
    ("fold9", &[]),
    ("comments", &[]),
    ("fold10", &[]),
    ("foldmark", &[]),
    ("lineops", &[]),
    ("sol", &[]),
    ("force", &[]),
    ("visfold", &[]),
    ("vput", &[]),
    ("objects", &[]),
    ("quotes", &[]),
    ("blockput", &[]),
    ("jumpstart", &[]),
    ("enter", &[]),
    ("diffput", &[]),
    ("fcs", &[]),
    ("fdtlist", &[]),
    ("foldts", &[]),
    ("fold11", &[]),
    ("foldts2", &[]),
    ("foldts3", &[]),
    ("splices", &[]),
    ("blob", &[]),
    ("blob2", &[]),
    ("blob3", &[]),
    ("blobargs", &[]),
    ("winargs", &[]),
    ("morefuncs", &[]),
    ("highlight", &[]),
    ("system", &[]),
    ("mpjson", &[]),
    ("colors", &[]),
    ("verbose", &[]),
    ("mkview", &[]),
    ("arglocal", &[]),
    ("sign", &[]),
    ("signedit", &[]),
    ("argidx", &[]),
    ("textoff", &[]),
    ("stlbuild", &[]),
    ("stlopt", &[]),
    ("readcmd", &[]),
    ("filter", &[]),
    ("menu", &[]),
    ("emsg", &[]),
    ("usercmd", &[]),
    ("usercmd.typed", &[]),
    ("cmdfilter", &[]),
    ("sandbox", &[]),
    ("autocmd", &[]),
    ("autocmd2", &[]),
    ("autocmd3", &[]),
    ("autocmd4", &[]),
    ("autocmd5", &[]),
    ("autocmd6", &[]),
    ("autocmd7", &[]),
    ("cmdexpand", &[]),
    ("autocmdapi", &[]),
    ("autocmd8", &[]),
    ("autocmd9", &[]),
    ("autocmd10", &[]),
    ("autocmd11", &[]),
    ("autocmd12", &[]),
    ("autocmd13", &[]),
    ("autocmd14", &[]),
    ("autocmd15", &[]),
    ("delmarks", &[]),
    ("autocmd16", &[]),
    ("textfuncs", &[]),
    ("searchfuncs", &[]),
    ("strfuncs", &[]),
    ("iskeyword", &[]),
    ("complopt", &[]),
    ("compl", &[]),
    ("compl2", &[]),
    ("compl3", &[]),
    ("compl4", &[]),
    ("splitcount", &[]),
    ("compl5", &[]),
    ("compl6", &[]),
    ("compl7", &[]),
    ("compl8", &[]),
    ("compl9", &[]),
    ("compl10", &[]),
    ("float", &[]),
    ("replace", &[]),
    ("inspage", &[]),
    ("screenopts", &[]),
    ("pumopts", &[]),
    ("showbreak", &[]),
    ("rightleft", &[]),
    ("listchars", &[]),
    ("display", &[]),
    ("linebreak", &[]),
    ("keymap", &[]),
    ("arabic", &[]),
    ("conceal", &[]),
    ("extmark", &[]),
    ("conceallines", &[]),
    ("concealwrap", &[]),
    ("select", &[]),
    ("virttext", &[]),
    ("virtlines", &[]),
    ("virtinline", &[]),
    ("tshl", &[]),
    ("tsconceal", &[]),
    ("diff", &[]),
    ("checktime", &[]),
    ("textformat", &[]),
    ("textformat2", &[]),
    ("textformat3", &[]),
    ("textformat4", &[]),
    ("textformat5", &[]),
    ("virtualedit", &[]),
    ("opfunc", &[]),
    ("lockmarks", &[]),
    ("addsub", &[]),
    ("mousekeys", &[]),
    ("mousekeys2", &[]),
    ("mousekeys3", &[]),
    // `d<2-LeftMouse>`: the word Visual area of a double click under an operator (`do_mouse` multi-click with `oap`) is not ported.
    ("mousekeys4", &[]),
    ("textput", &[]),
    ("reindent", &[]),
    ("cindent", &[]),
    ("timer", &[]),
    ("job", &[]),
    ("api", &[]),
    ("shada", &[]),
    ("swap", &[]),
    ("winbar", &[]),
    ("mksession", &[]),
    ("mkrc", &[]),
    ("readmsg", &[]),
    ("autoindent", &[]),
    ("scrolloffpad", &[]),
    ("moreopts", &[]),
];

/// Cases where Neovim has a bug that rim does not copy, on purpose (docs/reference/limitations.md, "Neovim bugs not copied"): they
/// differ and always will. Not work to do: a case goes here only with its bug documented there, never to silence a difference of rim.
// `conceal`: a hidden or replaced wide char at the last cell of a row (`drawline.c`: the replacement is lost past the
// window, a hidden char is read again one byte on); `virtinline` 378 (and case 211 of seed 232): the leftover
// `saved_search_attr_from_match` of a `combine` inline text; `valid` 319: `range()` up to the largest Number never ends
// (`f_range`: `i += stride` overflows), the oracle records a case killed after its timeout as `<hang: ...>`; `virtualedit` 564:
// `x` with a `coladd` on a wide char, `charwise_block_prep`'s `startcol++` moves one byte into the char and the register gets
// its other bytes, invalid UTF-8.
const NEOVIM_BUGS: &[(&str, &[usize])] = &[
    ("valid", &[319]),
    ("virtualedit", &[564]),
    ("conceal", &[44, 60]),
    ("virtinline", &[378]),
];

/// The lines of `s` in order.
fn sorted_lines(s: &str) -> String {
    let mut l: Vec<&str> = s.lines().collect();
    l.sort_unstable();
    l.join("\n")
}

/// The splice lines of an output (`start_row start_col start_byte old_row old_col old_byte new_row new_col new_byte`), the runs of
/// deletes inside one line that touch each other made one: Neovim takes the autoindent away in a call or char by char, which the tree
/// and the folds cannot tell apart (a parse follows all of them).
fn merge_splices(t: &str) -> String {
    let mut out: Vec<[usize; 9]> = Vec::new();
    for l in t
        .lines()
        .filter(|l| !l.is_empty() && l.bytes().all(|b| b.is_ascii_digit() || b == b' '))
    {
        let n: Vec<usize> = l.split(' ').map(|x| x.parse().expect("a number")).collect();
        let mut n: [usize; 9] = n.try_into().expect("nine numbers");
        if let Some(p) = out.last_mut() {
            // [row, col, byte, old row, old col, old byte, new row, new col, new byte]
            let inside = |q: &[usize; 9]| q[0] == n[0] && q[3] == 0 && q[6] == 0 && q[8] == 0;
            if inside(p) && inside(&n) && n[1] == p[1] {
                (p[4], p[5]) = (p[4] + n[4], p[5] + n[5]);
                continue;
            }
            if inside(p) && inside(&n) && n[1] + n[4] == p[1] {
                n[4] += p[4];
                n[5] += p[5];
                *p = n;
                continue;
            }
        }
        out.push(n);
    }
    out.iter()
        .map(|n| n.map(|x| x.to_string()).join(" "))
        .collect::<Vec<_>>()
        .join("\n")
}

fn run(name: &str, vim: &str, golden: &str) {
    run_as(name, vim, golden, false);
}

/// `typed`: each line of a script is typed at the `:` prompt, as in `*.typed.vim`.
fn run_as(name: &str, vim: &str, golden: &str, typed: bool) {
    let (_alone, _shared) = if TIMED_CORPORA.contains(&name) {
        (Some(LOAD_LOCK.write()), None)
    } else {
        // Recursive: a plain read waits behind the writer that waits, and the test threads of the corpora would stand idle until
        // every editor test lets go; this way the timed corpus runs when nothing else does.
        (None, Some(LOAD_LOCK.read_recursive()))
    };
    // A corpus whose cases do not touch the process runs on every core, each thread taking every `n`th case.
    // Only the fold corpora: the cases of the others share the environment variables, files or options of the process (`edge` sets `$VAR`).
    let n = if name.starts_with("fold") && !CWD_CORPORA.contains(&name) {
        std::thread::available_parallelism()
            .map_or(1, |n| n.get())
            .min(16)
    } else {
        1
    };
    let mut bad = Vec::new();
    std::thread::scope(|s| {
        let shards: Vec<_> = (0..n)
            .map(|k| s.spawn(move || run_shard(name, vim, golden, typed, k, n)))
            .collect();
        for h in shards {
            match h.join() {
                Ok(b) => bad.extend(b),
                Err(e) => std::panic::resume_unwind(e),
            }
        }
    });
    assert!(
        bad.is_empty(),
        "{name}: {} cases differ from Neovim\n\n{}",
        bad.len(),
        bad.join("\n\n")
    );
}

/// The cases `k, k + n, k + 2n, ...` of a corpus; the ones that differ from Neovim.
fn run_shard(name: &str, vim: &str, golden: &str, typed: bool, k: usize, n: usize) -> Vec<String> {
    // (`run_as` holds `LOAD_LOCK` for writing for a timed corpus.)
    TIMED.with(|t| t.set(TIMED_CORPORA.contains(&name)));
    // Neovim met no wall-clock limit when it recorded the corpus: a loaded machine must not meet one either.
    super::super::undo::no_limits(true);
    let (scripts, outs) = load(vim, golden);
    // `RIM_GOLDEN_ONLY=N` runs the case N only (to look at one with prints).
    let only = std::env::var("RIM_GOLDEN_ONLY")
        .ok()
        .and_then(|v| v.parse::<usize>().ok());
    assert_eq!(
        scripts.len(),
        outs.len(),
        "{name}: cases and golden outputs differ in number"
    );
    // `RIM_GOLDEN_SHOW=1` lists every difference, the known ones too.
    let of = |list: &[(&str, &'static [usize])]| {
        list.iter()
            .find(|(n, _)| *n == name)
            .map_or(&[][..], |(_, k)| *k)
    };
    let (known, bugs) = if std::env::var_os("RIM_GOLDEN_SHOW").is_some() {
        (&[][..], &[][..])
    } else {
        (of(KNOWN), of(NEOVIM_BUGS))
    };
    let dir = std::env::temp_dir().join(format!("rim-golden-{name}-{}-{k}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    // A sourced file is named by its real directory.
    let dir = fs::canonicalize(&dir).unwrap();
    let mut bad = Vec::new();
    let uses_cwd = CWD_CORPORA.contains(&name);
    let (_write, _read) = if uses_cwd {
        (Some(CWD_LOCK.write()), None)
    } else {
        (None, Some(CWD_LOCK.read()))
    };
    let old_cwd = uses_cwd.then(|| std::env::current_dir().expect("a current directory"));
    let mut case_root = std::path::PathBuf::new();
    let tmp_dir =
        regex::Regex::new(r"(?:(?:/private)?/var/folders/[^/\s]+/[^/\s]+/T|/tmp)/tmp[0-9A-Za-z_]+")
            .expect("valid");
    for (i, (script, want)) in scripts
        .iter()
        .zip(&outs)
        .enumerate()
        .filter(|(i, _)| i % n == k && only.is_none_or(|o| o == *i))
    {
        if uses_cwd {
            let here = dir.join(format!("c{i}"));
            fs::create_dir_all(&here).unwrap();
            std::env::set_current_dir(&here).unwrap();
            case_root = std::env::current_dir().expect("a current directory");
        }
        if std::env::var_os("RIM_GOLDEN_TRACE").is_some() {
            eprintln!("case {i}");
        }
        if FROZEN_CLOCK_CORPORA.contains(&name) {
            super::super::undo::thaw_clock();
            super::super::undo::freeze_clock(super::super::undo::now());
        }
        // `FIXED_CASE_PATH` of `tools/vimscript_oracle.py`: the case file where the oracle put it.
        let path = if FIXED_CASE_PATH.contains(&name) {
            let c = fs::canonicalize("/tmp")
                .unwrap()
                .join("rim-case")
                .join(name)
                .join(i.to_string());
            fs::create_dir_all(&c).unwrap();
            c.join("case.vim")
        } else {
            dir.join("case.vim")
        };
        fs::write(&path, format!("{script}\n")).unwrap();
        let mut e = ed("");
        // The groups of Neovim, not the palette of the other tests.
        e.hl_groups = crate::editor::highlight::Highlights::default();
        // `RIM_GOLDEN_RUNTIME=<dir>` loads the grammars of `<dir>/grammars` instead of the built-in ones (to compare with the parsers of the Neovim that recorded the corpus).
        if let Some(d) = std::env::var_os("RIM_GOLDEN_RUNTIME") {
            e.runtime = Some(d.into());
        }

        // The unit tests start with the old look (`Options::start`): a case runs with the defaults of Neovim, as the oracle does.
        let mut defaults = crate::editor::options::Options::default();
        // The oracle runs Neovim with `-n`: `'updatecount'` is 0 until a case sets it.
        defaults.updatecount = 0;
        // And with `-i NONE`: 'shadafile' was set (`was_set` of `nvim_get_option_info2()`).
        for local in [false, true] {
            e.opt_last_set.insert(("shadafile".into(), local), (0, 0));
        }
        let win = crate::editor::options::WinOpts::load(&defaults, None, None);
        (e.buf.opts, e.global_opts, e.win.opts, e.win.all_opts) =
            (defaults.clone(), defaults, win.clone(), win);
        // Only the swap corpus enables the swap subsystem: the others stay off the user's swap directory.
        e.swap_enabled = name == "swap";
        // The corpora `tsconceal` and `tshl` run the Lua grammar with the query Neovim was given (`vim.treesitter.query.set()`).
        if name == "tsconceal" {
            e.set_highlights_query("lua", include_str!("cases/tsconceal.scm"), "")
                .expect("the query compiles");
        }
        if name == "tshl" {
            e.set_highlights_query("lua", include_str!("cases/tshl.scm"), "")
                .expect("the query compiles");
        }
        // `tsinject` gives the Lua grammar an injections query too: strings hold Lua (`cases/tsinject.injections.scm`).
        if name == "tsinject" {
            e.set_highlights_query(
                "lua",
                include_str!("cases/tsinject.scm"),
                include_str!("cases/tsinject.injections.scm"),
            )
            .expect("the queries compile");
        }
        // Neovim starts with one buffer, number 1, without a name, and no startup hint of rim's.
        e.buf.path = None;
        e.msgs.clear();
        // Neovim's headless window is 80 columns wide (no frame is drawn here, so the width a wrapped line needs is set by hand).
        (e.win.text_w, e.win.width) = (80, 80);
        // 24 lines: the window, its status row and the command line.
        e.win.rows = 22;
        // Neovim has drawn its screen when a script runs: `:resize` works.
        e.screen_drawn = true;
        e.headless = true;
        e.ui_active = false;
        // Neovim starts in its first buffer: nothing is alternate.
        e.win.alt = None;
        // `main()` calls `setpcmark()` before it runs `-c` and `-S`.
        e.set_jump();
        e.msgs.redir = Some(String::new());
        if typed {
            for line in script.lines().filter(|l| !l.trim().is_empty()) {
                // A line that starts with a backslash is typed after the one before, without the `:` (a here document).
                // Neovim's `feedkeys()` ends with the group: a here document still open is cut short (Esc), and the lines
                // of a command that failed (its typeahead is flushed) are not commands.
                match line.strip_prefix('\\') {
                    Some(l) if e.typed_input_pending() => {
                        // The prompt of `:append` starts with the autoindent: the typed text comes after it.
                        let line = format!("{}{l}", e.append_prompt());
                        e.run_command(&line)
                    }
                    Some(_) => {}
                    None => {
                        if e.typed_input_pending() {
                            e.typed_abort();
                        }
                        // Neovim's main loop (`normal_check`) updates `curswant` before it reads the next typed line, as the
                        // `:` key does in rim.
                        e.update_topline_cursor();
                        // The line is typed after `:`, a command of Normal mode: its frame is the toplevel one.
                        e.atom_frame(|e| e.run_command(line));
                    }
                }
            }
            if e.typed_input_pending() {
                e.typed_abort();
            }
        } else {
            if name.starts_with("splices") {
                // The splices of the edits after the `"attach` line, as `on_bytes` of Neovim has them (the oracle prints them with `lua`).
                let (head, tail) = script.split_once("\"attach").unwrap_or((script, ""));
                fs::write(&path, format!("{head}\n")).unwrap();
                e.command(&format!("source {}", path.display()));
                crate::editor::sign::SPLICE_LOG.with(|l| l.borrow_mut().clear());
                fs::write(&path, format!("{tail}\n")).unwrap();
                e.command(&format!("source {}", path.display()));
                let log = crate::editor::sign::SPLICE_LOG.with(|l| l.borrow().join("\\n"));
                if !log.is_empty() {
                    e.command(&format!("echo \"{log}\""));
                }
            } else {
                e.command(&format!("source {}", path.display()));
            }
        }
        let mut got = e
            .msgs
            .redir
            .take()
            .unwrap()
            .replace(&path.display().to_string(), "{file}");
        let mut want = want.clone();
        if uses_cwd {
            // The directory of the case is `TMP` on both sides: its name is a made-up one.
            got = got.replace(&case_root.display().to_string(), "TMP");
            want = tmp_dir.replace_all(&want, "TMP").into_owned();
        }
        let want = &want;
        // `"unordered` first: the output is a set of lines (a `:let` listing walks a `HashMap`, whose order is arbitrary).
        // An undo message says how long ago the change was made, which the recording and the run do not share.
        let age = |t: &str| {
            regex::Regex::new(r"\d+ seconds? ago")
                .expect("valid")
                .replace_all(t, "N seconds ago")
                .into_owned()
        };
        let (got, want) = (age(&got), age(want));
        // A message a typed key gives inside a typed command line starts a line of its own in Neovim (the command line is on the
        // message row: `msg_didout`); `undo.typed` has such messages in every case, so its blank lines are not compared.
        let blanks = |t: String| {
            if name == "undo.typed" {
                t.lines()
                    .filter(|l| !l.is_empty())
                    .collect::<Vec<_>>()
                    .join("\n")
            } else {
                t
            }
        };
        let (got, want) = (blanks(got), blanks(want));
        // Headless Neovim writes the `:`, `/` or `?` of a command-line window it opens to its output; that is the terminal, not a message.
        let prompt = |t: String| {
            if name == "buffers3" {
                t.lines()
                    .filter(|l| !matches!(*l, ":" | "/" | "?"))
                    .collect::<Vec<_>>()
                    .join("\n")
            } else {
                t
            }
        };
        let (got, want) = (prompt(got), prompt(want));
        // The `splices` corpus compares the splices only: the messages of the commands are other corpora's business.
        let splices = |t: String| {
            if name == "splices" {
                merge_splices(&t)
            } else {
                t
            }
        };
        let (got, want) = (splices(got), splices(want));
        let (got, want) = if script.starts_with("\"unordered\n") {
            (sorted_lines(&got), sorted_lines(&want))
        } else {
            (got, want)
        };
        let want = &want;
        if got != *want && !known.contains(&i) && !bugs.contains(&i) {
            bad.push(format!(
                "case {i}:\n{script}\n--- neovim:\n{want}\n--- rim:\n{got}"
            ));
        }
        if got == *want && known.contains(&i) {
            bad.push(format!("case {i} now matches: remove it from KNOWN"));
        }
        if got == *want && bugs.contains(&i) {
            bad.push(format!("case {i} now matches Neovim's bug: rim copies it now, remove it from NEOVIM_BUGS and from limitations.md"));
        }
    }
    if let Some(old) = old_cwd {
        std::env::set_current_dir(old).unwrap();
    }
    super::super::undo::thaw_clock();
    // A case may have made a directory with `mkdir()`'s protection mode, which keeps it from being read.
    fn make_removable(dir: &std::path::Path) {
        use std::os::unix::fs::PermissionsExt;
        let _ = fs::set_permissions(dir, fs::Permissions::from_mode(0o700));
        for entry in fs::read_dir(dir).into_iter().flatten().flatten() {
            if entry.file_type().is_ok_and(|t| t.is_dir()) {
                make_removable(&entry.path());
            }
        }
    }
    make_removable(&dir);
    fs::remove_dir_all(&dir).unwrap();
    bad
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn expr_cases_match_neovim() {
    run(
        "expr",
        include_str!("cases/expr.vim"),
        include_str!("cases/expr.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn bar_cases_match_neovim() {
    run(
        "bar",
        include_str!("cases/bar.vim"),
        include_str!("cases/bar.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn range_cases_match_neovim() {
    run(
        "range",
        include_str!("cases/range.vim"),
        include_str!("cases/range.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn typed_cases_match_neovim() {
    run_as(
        "typed",
        include_str!("cases/typed.typed.vim"),
        include_str!("cases/typed.typed.golden"),
        true,
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn usercmd_cases_match_neovim() {
    run(
        "usercmd",
        include_str!("cases/usercmd.vim"),
        include_str!("cases/usercmd.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn cmdfilter_cases_match_neovim() {
    run(
        "cmdfilter",
        include_str!("cases/cmdfilter.vim"),
        include_str!("cases/cmdfilter.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn sandbox_cases_match_neovim() {
    run(
        "sandbox",
        include_str!("cases/sandbox.vim"),
        include_str!("cases/sandbox.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn autocmd_cases_match_neovim() {
    run(
        "autocmd",
        include_str!("cases/autocmd.vim"),
        include_str!("cases/autocmd.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn autocmd2_cases_match_neovim() {
    run(
        "autocmd2",
        include_str!("cases/autocmd2.vim"),
        include_str!("cases/autocmd2.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn autocmd3_cases_match_neovim() {
    run(
        "autocmd3",
        include_str!("cases/autocmd3.vim"),
        include_str!("cases/autocmd3.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn autocmd4_cases_match_neovim() {
    run(
        "autocmd4",
        include_str!("cases/autocmd4.vim"),
        include_str!("cases/autocmd4.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn autocmd5_cases_match_neovim() {
    run(
        "autocmd5",
        include_str!("cases/autocmd5.vim"),
        include_str!("cases/autocmd5.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn autocmd6_cases_match_neovim() {
    run(
        "autocmd6",
        include_str!("cases/autocmd6.vim"),
        include_str!("cases/autocmd6.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn autocmd7_cases_match_neovim() {
    run(
        "autocmd7",
        include_str!("cases/autocmd7.vim"),
        include_str!("cases/autocmd7.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn cmdexpand_cases_match_neovim() {
    run(
        "cmdexpand",
        include_str!("cases/cmdexpand.vim"),
        include_str!("cases/cmdexpand.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn autocmdapi_cases_match_neovim() {
    run(
        "autocmdapi",
        include_str!("cases/autocmdapi.vim"),
        include_str!("cases/autocmdapi.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn usercmd_typed_cases_match_neovim() {
    run_as(
        "usercmd.typed",
        include_str!("cases/usercmd.typed.vim"),
        include_str!("cases/usercmd.typed.golden"),
        true,
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn cmd_cases_match_neovim() {
    run(
        "cmd",
        include_str!("cases/cmd.vim"),
        include_str!("cases/cmd.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn let_cases_match_neovim() {
    run(
        "let",
        include_str!("cases/let.vim"),
        include_str!("cases/let.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn funcs_cases_match_neovim() {
    run(
        "funcs",
        include_str!("cases/funcs.vim"),
        include_str!("cases/funcs.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn edge_cases_match_neovim() {
    run(
        "edge",
        include_str!("cases/edge.vim"),
        include_str!("cases/edge.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn args_cases_match_neovim() {
    run(
        "args",
        include_str!("cases/args.vim"),
        include_str!("cases/args.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn mixed_cases_match_neovim() {
    run(
        "mixed",
        include_str!("cases/mixed.vim"),
        include_str!("cases/mixed.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn extreme_cases_match_neovim() {
    run(
        "extreme",
        include_str!("cases/extreme.vim"),
        include_str!("cases/extreme.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn triple_cases_match_neovim() {
    run(
        "triple",
        include_str!("cases/triple.vim"),
        include_str!("cases/triple.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn double_cases_match_neovim() {
    run(
        "double",
        include_str!("cases/double.vim"),
        include_str!("cases/double.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn valid_cases_match_neovim() {
    run(
        "valid",
        include_str!("cases/valid.vim"),
        include_str!("cases/valid.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn sort_cases_match_neovim() {
    run(
        "sort",
        include_str!("cases/sort.vim"),
        include_str!("cases/sort.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn function_cases_match_neovim() {
    run(
        "function",
        include_str!("cases/function.vim"),
        include_str!("cases/function.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn typed_function_cases_match_neovim() {
    run_as(
        "function.typed",
        include_str!("cases/function.typed.vim"),
        include_str!("cases/function.typed.golden"),
        true,
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn heredoc_cases_match_neovim() {
    run(
        "heredoc",
        include_str!("cases/heredoc.vim"),
        include_str!("cases/heredoc.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn typed_heredoc_cases_match_neovim() {
    run_as(
        "append.typed",
        include_str!("cases/append.typed.vim"),
        include_str!("cases/append.typed.golden"),
        true,
    );
    run_as(
        "heredoc.typed",
        include_str!("cases/heredoc.typed.vim"),
        include_str!("cases/heredoc.typed.golden"),
        true,
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn call_cases_match_neovim() {
    run(
        "call",
        include_str!("cases/call.vim"),
        include_str!("cases/call.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn call2_cases_match_neovim() {
    run(
        "call2",
        include_str!("cases/call2.vim"),
        include_str!("cases/call2.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn typed_call_cases_match_neovim() {
    run_as(
        "call.typed",
        include_str!("cases/call.typed.vim"),
        include_str!("cases/call.typed.golden"),
        true,
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn funcref_cases_match_neovim() {
    run(
        "funcref",
        include_str!("cases/funcref.vim"),
        include_str!("cases/funcref.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn lambda_cases_match_neovim() {
    run(
        "lambda",
        include_str!("cases/lambda.vim"),
        include_str!("cases/lambda.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn dictorder_cases_match_neovim() {
    run(
        "dictorder",
        include_str!("cases/dictorder.vim"),
        include_str!("cases/dictorder.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn dictfunc_cases_match_neovim() {
    run(
        "dictfunc",
        include_str!("cases/dictfunc.vim"),
        include_str!("cases/dictfunc.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn execute_cases_match_neovim() {
    run(
        "execute",
        include_str!("cases/execute.vim"),
        include_str!("cases/execute.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn append_cases_match_neovim() {
    run(
        "append",
        include_str!("cases/append.vim"),
        include_str!("cases/append.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn excur_cases_match_neovim() {
    run(
        "excur",
        include_str!("cases/excur.vim"),
        include_str!("cases/excur.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn normcur_cases_match_neovim() {
    run(
        "normcur",
        include_str!("cases/normcur.vim"),
        include_str!("cases/normcur.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn defer_cases_match_neovim() {
    run(
        "defer",
        include_str!("cases/defer.vim"),
        include_str!("cases/defer.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn try_cases_match_neovim() {
    run(
        "try",
        include_str!("cases/try.vim"),
        include_str!("cases/try.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn try2_cases_match_neovim() {
    run(
        "try2",
        include_str!("cases/try2.vim"),
        include_str!("cases/try2.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn lock_cases_match_neovim() {
    run(
        "lock",
        include_str!("cases/lock.vim"),
        include_str!("cases/lock.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn lock2_cases_match_neovim() {
    run(
        "lock2",
        include_str!("cases/lock2.vim"),
        include_str!("cases/lock2.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn trycall_cases_match_neovim() {
    run(
        "trycall",
        include_str!("cases/trycall.vim"),
        include_str!("cases/trycall.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn callname_cases_match_neovim() {
    run(
        "callname",
        include_str!("cases/callname.vim"),
        include_str!("cases/callname.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn const_cases_match_neovim() {
    run(
        "const",
        include_str!("cases/const.vim"),
        include_str!("cases/const.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn const_typed_cases_match_neovim() {
    run_as(
        "const.typed",
        include_str!("cases/const.typed.vim"),
        include_str!("cases/const.typed.golden"),
        true,
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn linecmd_cases_match_neovim() {
    run(
        "linecmd",
        include_str!("cases/linecmd.vim"),
        include_str!("cases/linecmd.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn limits_cases_match_neovim() {
    run(
        "limits",
        include_str!("cases/limits.vim"),
        include_str!("cases/limits.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn marks_cases_match_neovim() {
    run(
        "marks",
        include_str!("cases/marks.vim"),
        include_str!("cases/marks.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn motions_cases_match_neovim() {
    run(
        "motions",
        include_str!("cases/motions.vim"),
        include_str!("cases/motions.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn searchchain_cases_match_neovim() {
    run(
        "searchchain",
        include_str!("cases/searchchain.vim"),
        include_str!("cases/searchchain.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn wrapscan_cases_match_neovim() {
    run(
        "wrapscan",
        include_str!("cases/wrapscan.vim"),
        include_str!("cases/wrapscan.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn reselect_cases_match_neovim() {
    run(
        "reselect",
        include_str!("cases/reselect.vim"),
        include_str!("cases/reselect.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn cdpath_cases_match_neovim() {
    run(
        "cdpath",
        include_str!("cases/cdpath.vim"),
        include_str!("cases/cdpath.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn subexpr_cases_match_neovim() {
    run(
        "subexpr",
        include_str!("cases/subexpr.vim"),
        include_str!("cases/subexpr.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn subexpr2_cases_match_neovim() {
    run(
        "subexpr2",
        include_str!("cases/subexpr2.vim"),
        include_str!("cases/subexpr2.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn fmarks_cases_match_neovim() {
    run(
        "fmarks",
        include_str!("cases/fmarks.vim"),
        include_str!("cases/fmarks.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn typed_putdot_cases_match_neovim() {
    run_as(
        "putdot.typed",
        include_str!("cases/putdot.typed.vim"),
        include_str!("cases/putdot.typed.golden"),
        true,
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn subg_cases_match_neovim() {
    run(
        "subg",
        include_str!("cases/subg.vim"),
        include_str!("cases/subg.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn sortretab_cases_match_neovim() {
    run(
        "sortretab",
        include_str!("cases/sortretab.vim"),
        include_str!("cases/sortretab.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn tabs_cases_match_neovim() {
    run(
        "tabs",
        include_str!("cases/tabs.vim"),
        include_str!("cases/tabs.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn curswant_cases_match_neovim() {
    run(
        "curswant",
        include_str!("cases/curswant.vim"),
        include_str!("cases/curswant.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn winview_cases_match_neovim() {
    run(
        "winview",
        include_str!("cases/winview.vim"),
        include_str!("cases/winview.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn vartabstop_cases_match_neovim() {
    run(
        "vartabstop",
        include_str!("cases/vartabstop.vim"),
        include_str!("cases/vartabstop.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn smarttab_cases_match_neovim() {
    run(
        "smarttab",
        include_str!("cases/smarttab.vim"),
        include_str!("cases/smarttab.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn undo_cases_match_neovim() {
    run(
        "undo",
        include_str!("cases/undo.vim"),
        include_str!("cases/undo.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn undo2_cases_match_neovim() {
    run(
        "undo2",
        include_str!("cases/undo2.vim"),
        include_str!("cases/undo2.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn undo_typed_cases_match_neovim() {
    run_as(
        "undo.typed",
        include_str!("cases/undo.typed.vim"),
        include_str!("cases/undo.typed.golden"),
        true,
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn abort_cases_match_neovim() {
    run(
        "abort",
        include_str!("cases/abort.vim"),
        include_str!("cases/abort.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn fname_cases_match_neovim() {
    run(
        "fname",
        include_str!("cases/fname.vim"),
        include_str!("cases/fname.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn block_cases_match_neovim() {
    run(
        "block",
        include_str!("cases/block.vim"),
        include_str!("cases/block.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn block2_cases_match_neovim() {
    run(
        "block2",
        include_str!("cases/block2.vim"),
        include_str!("cases/block2.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn block3_cases_match_neovim() {
    run(
        "block3",
        include_str!("cases/block3.vim"),
        include_str!("cases/block3.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn insarrow_typed_cases_match_neovim() {
    run_as(
        "insarrow.typed",
        include_str!("cases/insarrow.typed.vim"),
        include_str!("cases/insarrow.typed.golden"),
        true,
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn buffers_cases_match_neovim() {
    run(
        "buffers",
        include_str!("cases/buffers.vim"),
        include_str!("cases/buffers.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn evalvars_cases_match_neovim() {
    run(
        "evalvars",
        include_str!("cases/evalvars.vim"),
        include_str!("cases/evalvars.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn evalvars2_cases_match_neovim() {
    run(
        "evalvars2",
        include_str!("cases/evalvars2.vim"),
        include_str!("cases/evalvars2.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn buffuncs_cases_match_neovim() {
    run(
        "buffuncs",
        include_str!("cases/buffuncs.vim"),
        include_str!("cases/buffuncs.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn buffers2_cases_match_neovim() {
    run(
        "buffers2",
        include_str!("cases/buffers2.vim"),
        include_str!("cases/buffers2.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn buffers3_cases_match_neovim() {
    run(
        "buffers3",
        include_str!("cases/buffers3.vim"),
        include_str!("cases/buffers3.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn buffers4_cases_match_neovim() {
    run(
        "buffers4",
        include_str!("cases/buffers4.vim"),
        include_str!("cases/buffers4.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn hidden_cases_match_neovim() {
    run(
        "hidden",
        include_str!("cases/hidden.vim"),
        include_str!("cases/hidden.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn bufdel_cases_match_neovim() {
    run(
        "bufdel",
        include_str!("cases/bufdel.vim"),
        include_str!("cases/bufdel.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn windows_cases_match_neovim() {
    run(
        "windows",
        include_str!("cases/windows.vim"),
        include_str!("cases/windows.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn expandone_cases_match_neovim() {
    run(
        "expandone",
        include_str!("cases/expandone.vim"),
        include_str!("cases/expandone.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn arglist_cases_match_neovim() {
    run(
        "arglist",
        include_str!("cases/arglist.vim"),
        include_str!("cases/arglist.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn evalvars3_cases_match_neovim() {
    run(
        "evalvars3",
        include_str!("cases/evalvars3.vim"),
        include_str!("cases/evalvars3.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn escapes_cases_match_neovim() {
    run(
        "escapes",
        include_str!("cases/escapes.vim"),
        include_str!("cases/escapes.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn topline_cases_match_neovim() {
    run(
        "topline",
        include_str!("cases/topline.vim"),
        include_str!("cases/topline.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn scrolloffpad_cases_match_neovim() {
    run(
        "scrolloffpad",
        include_str!("cases/scrolloffpad.vim"),
        include_str!("cases/scrolloffpad.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn layout_cases_match_neovim() {
    run(
        "layout",
        include_str!("cases/layout.vim"),
        include_str!("cases/layout.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn splitcount_cases_match_neovim() {
    run(
        "splitcount",
        include_str!("cases/splitcount.vim"),
        include_str!("cases/splitcount.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn compl5_cases_match_neovim() {
    run(
        "compl5",
        include_str!("cases/compl5.vim"),
        include_str!("cases/compl5.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn compl6_cases_match_neovim() {
    run(
        "compl6",
        include_str!("cases/compl6.vim"),
        include_str!("cases/compl6.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn compl7_cases_match_neovim() {
    run(
        "compl7",
        include_str!("cases/compl7.vim"),
        include_str!("cases/compl7.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn compl8_cases_match_neovim() {
    run(
        "compl8",
        include_str!("cases/compl8.vim"),
        include_str!("cases/compl8.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn compl9_cases_match_neovim() {
    run(
        "compl9",
        include_str!("cases/compl9.vim"),
        include_str!("cases/compl9.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn compl10_cases_match_neovim() {
    run(
        "compl10",
        include_str!("cases/compl10.vim"),
        include_str!("cases/compl10.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn compl11_cases_match_neovim() {
    run(
        "compl11",
        include_str!("cases/compl11.vim"),
        include_str!("cases/compl11.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn compl12_cases_match_neovim() {
    run(
        "compl12",
        include_str!("cases/compl12.vim"),
        include_str!("cases/compl12.golden"),
    );
}

#[test]
#[cfg_attr(miri, ignore = "golden corpus: safe Vimscript logic, no unsafe")]
fn compl13_cases_match_neovim() {
    run(
        "compl13",
        include_str!("cases/compl13.vim"),
        include_str!("cases/compl13.golden"),
    );
}

#[test]
#[cfg_attr(miri, ignore = "golden corpus: safe Vimscript logic, no unsafe")]
fn float_cases_match_neovim() {
    run(
        "float",
        include_str!("cases/float.vim"),
        include_str!("cases/float.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn replace_cases_match_neovim() {
    run(
        "replace",
        include_str!("cases/replace.vim"),
        include_str!("cases/replace.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn inspage_cases_match_neovim() {
    run(
        "inspage",
        include_str!("cases/inspage.vim"),
        include_str!("cases/inspage.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn screenopts_cases_match_neovim() {
    run(
        "screenopts",
        include_str!("cases/screenopts.vim"),
        include_str!("cases/screenopts.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn pumopts_cases_match_neovim() {
    run(
        "pumopts",
        include_str!("cases/pumopts.vim"),
        include_str!("cases/pumopts.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn showbreak_cases_match_neovim() {
    run(
        "showbreak",
        include_str!("cases/showbreak.vim"),
        include_str!("cases/showbreak.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn rightleft_cases_match_neovim() {
    run(
        "rightleft",
        include_str!("cases/rightleft.vim"),
        include_str!("cases/rightleft.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn listchars_cases_match_neovim() {
    run(
        "listchars",
        include_str!("cases/listchars.vim"),
        include_str!("cases/listchars.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn display_cases_match_neovim() {
    run(
        "display",
        include_str!("cases/display.vim"),
        include_str!("cases/display.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn concealwrap_cases_match_neovim() {
    run(
        "concealwrap",
        include_str!("cases/concealwrap.vim"),
        include_str!("cases/concealwrap.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn linebreak_cases_match_neovim() {
    run(
        "linebreak",
        include_str!("cases/linebreak.vim"),
        include_str!("cases/linebreak.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn keymap_cases_match_neovim() {
    run(
        "keymap",
        include_str!("cases/keymap.vim"),
        include_str!("cases/keymap.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn arabic_cases_match_neovim() {
    run(
        "arabic",
        include_str!("cases/arabic.vim"),
        include_str!("cases/arabic.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn saveview_cases_match_neovim() {
    run(
        "saveview",
        include_str!("cases/saveview.vim"),
        include_str!("cases/saveview.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn scroll_cases_match_neovim() {
    run(
        "scroll",
        include_str!("cases/scroll.vim"),
        include_str!("cases/scroll.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn page_cases_match_neovim() {
    run(
        "page",
        include_str!("cases/page.vim"),
        include_str!("cases/page.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn sidescroll_cases_match_neovim() {
    run(
        "sidescroll",
        include_str!("cases/sidescroll.vim"),
        include_str!("cases/sidescroll.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn editview_cases_match_neovim() {
    run(
        "editview",
        include_str!("cases/editview.vim"),
        include_str!("cases/editview.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn scrolljump_cases_match_neovim() {
    run(
        "scrolljump",
        include_str!("cases/scrolljump.vim"),
        include_str!("cases/scrolljump.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn inactive_cases_match_neovim() {
    run(
        "inactive",
        include_str!("cases/inactive.vim"),
        include_str!("cases/inactive.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn countins_cases_match_neovim() {
    run(
        "countins",
        include_str!("cases/countins.vim"),
        include_str!("cases/countins.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn wheel_cases_match_neovim() {
    run(
        "wheel",
        include_str!("cases/wheel.vim"),
        include_str!("cases/wheel.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn splitmove_cases_match_neovim() {
    run(
        "splitmove",
        include_str!("cases/splitmove.vim"),
        include_str!("cases/splitmove.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn cmdheight0_cases_match_neovim() {
    run(
        "cmdheight0",
        include_str!("cases/cmdheight0.vim"),
        include_str!("cases/cmdheight0.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn smoothscroll_cases_match_neovim() {
    run(
        "smoothscroll",
        include_str!("cases/smoothscroll.vim"),
        include_str!("cases/smoothscroll.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn wincell_cases_match_neovim() {
    run(
        "wincell",
        include_str!("cases/wincell.vim"),
        include_str!("cases/wincell.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn bufvaropts_cases_match_neovim() {
    run(
        "bufvaropts",
        include_str!("cases/bufvaropts.vim"),
        include_str!("cases/bufvaropts.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn transchar_cases_match_neovim() {
    run(
        "transchar",
        include_str!("cases/transchar.vim"),
        include_str!("cases/transchar.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn file_cases_match_neovim() {
    run(
        "file",
        include_str!("cases/file.vim"),
        include_str!("cases/file.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn setlocal_cases_match_neovim() {
    run(
        "setlocal",
        include_str!("cases/setlocal.vim"),
        include_str!("cases/setlocal.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn buftype_cases_match_neovim() {
    run(
        "buftype",
        include_str!("cases/buftype.vim"),
        include_str!("cases/buftype.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn winfix_cases_match_neovim() {
    run(
        "winfix",
        include_str!("cases/winfix.vim"),
        include_str!("cases/winfix.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn set_cases_match_neovim() {
    run(
        "set",
        include_str!("cases/set.vim"),
        include_str!("cases/set.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn setreg_cases_match_neovim() {
    run(
        "setreg",
        include_str!("cases/setreg.vim"),
        include_str!("cases/setreg.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn changelist_cases_match_neovim() {
    run(
        "changelist",
        include_str!("cases/changelist.vim"),
        include_str!("cases/changelist.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn match_cases_match_neovim() {
    run(
        "match",
        include_str!("cases/match.vim"),
        include_str!("cases/match.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn bufwin_cases_match_neovim() {
    run(
        "bufwin",
        include_str!("cases/bufwin.vim"),
        include_str!("cases/bufwin.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn sfname_cases_match_neovim() {
    run(
        "sfname",
        include_str!("cases/sfname.vim"),
        include_str!("cases/sfname.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn nul_cases_match_neovim() {
    run(
        "nul",
        include_str!("cases/nul.vim"),
        include_str!("cases/nul.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn tick_cases_match_neovim() {
    run(
        "tick",
        include_str!("cases/tick.vim"),
        include_str!("cases/tick.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn bufinfo_cases_match_neovim() {
    run(
        "bufinfo",
        include_str!("cases/bufinfo.vim"),
        include_str!("cases/bufinfo.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn bufline_cases_match_neovim() {
    run(
        "bufline",
        include_str!("cases/bufline.vim"),
        include_str!("cases/bufline.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn readerr_cases_match_neovim() {
    run(
        "readerr",
        include_str!("cases/readerr.vim"),
        include_str!("cases/readerr.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn bufopts_cases_match_neovim() {
    run(
        "bufopts",
        include_str!("cases/bufopts.vim"),
        include_str!("cases/bufopts.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn cmdarg_cases_match_neovim() {
    run(
        "cmdarg",
        include_str!("cases/cmdarg.vim"),
        include_str!("cases/cmdarg.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn wordclass_cases_match_neovim() {
    run(
        "wordclass",
        include_str!("cases/wordclass.vim"),
        include_str!("cases/wordclass.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn cwempty_cases_match_neovim() {
    run_as(
        "cwempty",
        include_str!("cases/cwempty.vim"),
        include_str!("cases/cwempty.golden"),
        false,
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn bigword_cases_match_neovim() {
    run(
        "bigword",
        include_str!("cases/bigword.vim"),
        include_str!("cases/bigword.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn typedstate_cases_match_neovim() {
    run_as(
        "typedstate.typed",
        include_str!("cases/typedstate.typed.vim"),
        include_str!("cases/typedstate.typed.golden"),
        true,
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn marks2_cases_match_neovim() {
    run(
        "marks2",
        include_str!("cases/marks2.vim"),
        include_str!("cases/marks2.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn jumps_cases_match_neovim() {
    run(
        "jumps",
        include_str!("cases/jumps.vim"),
        include_str!("cases/jumps.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn winmarks_cases_match_neovim() {
    run(
        "winmarks",
        include_str!("cases/winmarks.vim"),
        include_str!("cases/winmarks.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn visual2_cases_match_neovim() {
    run(
        "visual2",
        include_str!("cases/visual2.vim"),
        include_str!("cases/visual2.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn selection_cases_match_neovim() {
    run(
        "selection",
        include_str!("cases/selection.vim"),
        include_str!("cases/selection.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn selmot_cases_match_neovim() {
    run(
        "selmot",
        include_str!("cases/selmot.vim"),
        include_str!("cases/selmot.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn selmoti_cases_match_neovim() {
    run(
        "selmoti",
        include_str!("cases/selmoti.vim"),
        include_str!("cases/selmoti.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn selection2_cases_match_neovim() {
    run(
        "selection2",
        include_str!("cases/selection2.vim"),
        include_str!("cases/selection2.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn matchpct_cases_match_neovim() {
    run(
        "matchpct",
        include_str!("cases/matchpct.vim"),
        include_str!("cases/matchpct.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn brackets_cases_match_neovim() {
    run(
        "brackets",
        include_str!("cases/brackets.vim"),
        include_str!("cases/brackets.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn seltag_cases_match_neovim() {
    run(
        "seltag",
        include_str!("cases/seltag.vim"),
        include_str!("cases/seltag.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn region_cases_match_neovim() {
    run(
        "region",
        include_str!("cases/region.vim"),
        include_str!("cases/region.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn undoline_cases_match_neovim() {
    run(
        "undoline",
        include_str!("cases/undoline.vim"),
        include_str!("cases/undoline.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn bufarg_cases_match_neovim() {
    run(
        "bufarg",
        include_str!("cases/bufarg.vim"),
        include_str!("cases/bufarg.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn undolevels_cases_match_neovim() {
    run(
        "undolevels",
        include_str!("cases/undolevels.vim"),
        include_str!("cases/undolevels.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn undoflags_cases_match_neovim() {
    run(
        "undoflags",
        include_str!("cases/undoflags.vim"),
        include_str!("cases/undoflags.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn undosub_cases_match_neovim() {
    run(
        "undosub",
        include_str!("cases/undosub.vim"),
        include_str!("cases/undosub.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn cpon_cases_match_neovim() {
    run(
        "cpon",
        include_str!("cases/cpon.vim"),
        include_str!("cases/cpon.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn lastst_cases_match_neovim() {
    run(
        "lastst",
        include_str!("cases/lastst.vim"),
        include_str!("cases/lastst.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn lastst3_cases_match_neovim() {
    run(
        "lastst3",
        include_str!("cases/lastst3.vim"),
        include_str!("cases/lastst3.golden"),
    );
}

#[cfg_attr(miri, ignore = "oracle test of safe logic")]
#[test]
fn gscreen_cases_match_neovim() {
    run(
        "gscreen",
        include_str!("cases/gscreen.vim"),
        include_str!("cases/gscreen.golden"),
    );
}

#[cfg_attr(miri, ignore = "oracle test of safe logic")]
#[test]
fn wrapkeys_cases_match_neovim() {
    run(
        "wrapkeys",
        include_str!("cases/wrapkeys.vim"),
        include_str!("cases/wrapkeys.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn verbose_cases_match_neovim() {
    run(
        "verbose",
        include_str!("cases/verbose.vim"),
        include_str!("cases/verbose.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn colors_cases_match_neovim() {
    run(
        "colors",
        include_str!("cases/colors.vim"),
        include_str!("cases/colors.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn mpjson_cases_match_neovim() {
    run(
        "mpjson",
        include_str!("cases/mpjson.vim"),
        include_str!("cases/mpjson.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn system_cases_match_neovim() {
    run(
        "system",
        include_str!("cases/system.vim"),
        include_str!("cases/system.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn highlight_cases_match_neovim() {
    run(
        "highlight",
        include_str!("cases/highlight.vim"),
        include_str!("cases/highlight.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn morefuncs_cases_match_neovim() {
    run(
        "morefuncs",
        include_str!("cases/morefuncs.vim"),
        include_str!("cases/morefuncs.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn winargs_cases_match_neovim() {
    run(
        "winargs",
        include_str!("cases/winargs.vim"),
        include_str!("cases/winargs.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn blobargs_cases_match_neovim() {
    run(
        "blobargs",
        include_str!("cases/blobargs.vim"),
        include_str!("cases/blobargs.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn blob3_cases_match_neovim() {
    run(
        "blob3",
        include_str!("cases/blob3.vim"),
        include_str!("cases/blob3.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn blob2_cases_match_neovim() {
    run(
        "blob2",
        include_str!("cases/blob2.vim"),
        include_str!("cases/blob2.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn blob_cases_match_neovim() {
    run(
        "blob",
        include_str!("cases/blob.vim"),
        include_str!("cases/blob.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn fdtlist_cases_match_neovim() {
    run(
        "fdtlist",
        include_str!("cases/fdtlist.vim"),
        include_str!("cases/fdtlist.golden"),
    );
}

/// 'foldmethod' `syntax` is Neovim's `vim.treesitter.foldexpr()`: the corpus runs `fdm=expr` there.
#[cfg_attr(miri, ignore = "oracle test of safe logic")]
#[test]
fn foldts_cases_match_neovim() {
    run(
        "foldts",
        include_str!("cases/foldts.vim"),
        include_str!("cases/foldts.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn foldts2_cases_match_neovim() {
    run(
        "foldts2",
        include_str!("cases/foldts2.vim"),
        include_str!("cases/foldts2.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn foldts3_cases_match_neovim() {
    run(
        "foldts3",
        include_str!("cases/foldts3.vim"),
        include_str!("cases/foldts3.golden"),
    );
}

#[cfg_attr(miri, ignore = "oracle test of safe logic")]
#[test]
fn fold11_cases_match_neovim() {
    run(
        "fold11",
        include_str!("cases/fold11.vim"),
        include_str!("cases/fold11.golden"),
    );
}

#[test]
#[cfg_attr(
    miri,
    ignore = "oracle test of safe logic: the Vimscript layer has no unsafe of its own"
)]
fn fcs_cases_match_neovim() {
    run(
        "fcs",
        include_str!("cases/fcs.vim"),
        include_str!("cases/fcs.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn fold_cases_match_neovim() {
    run(
        "fold",
        include_str!("cases/fold.vim"),
        include_str!("cases/fold.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn fold2_cases_match_neovim() {
    run(
        "fold2",
        include_str!("cases/fold2.vim"),
        include_str!("cases/fold2.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn fold3_cases_match_neovim() {
    run(
        "fold3",
        include_str!("cases/fold3.vim"),
        include_str!("cases/fold3.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn fold4_cases_match_neovim() {
    run(
        "fold4",
        include_str!("cases/fold4.vim"),
        include_str!("cases/fold4.golden"),
    );
}

#[cfg_attr(miri, ignore = "oracle test of safe logic")]
#[test]
fn fold5_cases_match_neovim() {
    run(
        "fold5",
        include_str!("cases/fold5.vim"),
        include_str!("cases/fold5.golden"),
    );
}

#[cfg_attr(miri, ignore = "oracle test of safe logic")]
#[test]
fn fold6_cases_match_neovim() {
    run(
        "fold6",
        include_str!("cases/fold6.vim"),
        include_str!("cases/fold6.golden"),
    );
}

#[cfg_attr(miri, ignore = "oracle test of safe logic")]
#[test]
fn fold7_cases_match_neovim() {
    run(
        "fold7",
        include_str!("cases/fold7.vim"),
        include_str!("cases/fold7.golden"),
    );
}

#[cfg_attr(miri, ignore = "oracle test of safe logic")]
#[test]
fn fold8_cases_match_neovim() {
    run(
        "fold8",
        include_str!("cases/fold8.vim"),
        include_str!("cases/fold8.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn vput_cases_match_neovim() {
    run(
        "vput",
        include_str!("cases/vput.vim"),
        include_str!("cases/vput.golden"),
    );
}

#[cfg_attr(miri, ignore = "oracle test of safe logic")]
#[test]
fn diffput_cases_match_neovim() {
    run(
        "diffput",
        include_str!("cases/diffput.vim"),
        include_str!("cases/diffput.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn objects_cases_match_neovim() {
    run(
        "objects",
        include_str!("cases/objects.vim"),
        include_str!("cases/objects.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn quotes_cases_match_neovim() {
    run(
        "quotes",
        include_str!("cases/quotes.vim"),
        include_str!("cases/quotes.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn blockput_cases_match_neovim() {
    run(
        "blockput",
        include_str!("cases/blockput.vim"),
        include_str!("cases/blockput.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn jumpstart_cases_match_neovim() {
    run(
        "jumpstart",
        include_str!("cases/jumpstart.vim"),
        include_str!("cases/jumpstart.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn enter_cases_match_neovim() {
    run(
        "enter",
        include_str!("cases/enter.vim"),
        include_str!("cases/enter.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn fold9_cases_match_neovim() {
    run(
        "fold9",
        include_str!("cases/fold9.vim"),
        include_str!("cases/fold9.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn comments_cases_match_neovim() {
    run(
        "comments",
        include_str!("cases/comments.vim"),
        include_str!("cases/comments.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn fold10_cases_match_neovim() {
    run(
        "fold10",
        include_str!("cases/fold10.vim"),
        include_str!("cases/fold10.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn foldmark_cases_match_neovim() {
    run(
        "foldmark",
        include_str!("cases/foldmark.vim"),
        include_str!("cases/foldmark.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn lineops_cases_match_neovim() {
    run(
        "lineops",
        include_str!("cases/lineops.vim"),
        include_str!("cases/lineops.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn sol_cases_match_neovim() {
    run(
        "sol",
        include_str!("cases/sol.vim"),
        include_str!("cases/sol.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn force_cases_match_neovim() {
    run(
        "force",
        include_str!("cases/force.vim"),
        include_str!("cases/force.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn visfold_cases_match_neovim() {
    run(
        "visfold",
        include_str!("cases/visfold.vim"),
        include_str!("cases/visfold.golden"),
    );
}

#[test]
#[cfg_attr(miri, ignore = "oracle test of safe logic")]
fn mkview_cases_match_neovim() {
    run(
        "mkview",
        include_str!("cases/mkview.vim"),
        include_str!("cases/mkview.golden"),
    );
}

#[test]
#[cfg_attr(miri, ignore = "oracle test of safe logic")]
fn mksession_cases_match_neovim() {
    run(
        "mksession",
        include_str!("cases/mksession.vim"),
        include_str!("cases/mksession.golden"),
    );
}

#[test]
#[cfg_attr(miri, ignore = "oracle test of safe logic")]
fn readmsg_cases_match_neovim() {
    run(
        "readmsg",
        include_str!("cases/readmsg.vim"),
        include_str!("cases/readmsg.golden"),
    );
}

#[test]
#[cfg_attr(miri, ignore = "oracle test of safe logic")]
fn autoindent_cases_match_neovim() {
    run(
        "autoindent",
        include_str!("cases/autoindent.vim"),
        include_str!("cases/autoindent.golden"),
    );
}

#[test]
#[cfg_attr(miri, ignore = "oracle test of safe logic")]
fn mkrc_cases_match_neovim() {
    run(
        "mkrc",
        include_str!("cases/mkrc.vim"),
        include_str!("cases/mkrc.golden"),
    );
}

#[test]
#[cfg_attr(miri, ignore = "oracle test of safe logic")]
fn arglocal_cases_match_neovim() {
    run(
        "arglocal",
        include_str!("cases/arglocal.vim"),
        include_str!("cases/arglocal.golden"),
    );
}

#[test]
#[cfg_attr(miri, ignore = "oracle test of safe logic")]
fn sign_cases_match_neovim() {
    run(
        "sign",
        include_str!("cases/sign.vim"),
        include_str!("cases/sign.golden"),
    );
}

#[test]
#[cfg_attr(miri, ignore = "oracle test of safe logic")]
fn signedit_cases_match_neovim() {
    run(
        "signedit",
        include_str!("cases/signedit.vim"),
        include_str!("cases/signedit.golden"),
    );
}

#[test]
#[cfg_attr(miri, ignore = "oracle test of safe logic")]
fn argidx_cases_match_neovim() {
    run(
        "argidx",
        include_str!("cases/argidx.vim"),
        include_str!("cases/argidx.golden"),
    );
}

#[test]
#[cfg_attr(miri, ignore = "oracle test of safe logic")]
fn textoff_cases_match_neovim() {
    run(
        "textoff",
        include_str!("cases/textoff.vim"),
        include_str!("cases/textoff.golden"),
    );
}

#[test]
#[cfg_attr(miri, ignore = "oracle test of safe logic")]
fn stlbuild_cases_match_neovim() {
    run(
        "stlbuild",
        include_str!("cases/stlbuild.vim"),
        include_str!("cases/stlbuild.golden"),
    );
}

#[cfg_attr(miri, ignore = "oracle test of safe logic")]
#[test]
fn stlopt_cases_match_neovim() {
    run(
        "stlopt",
        include_str!("cases/stlopt.vim"),
        include_str!("cases/stlopt.golden"),
    );
}

#[cfg_attr(miri, ignore = "oracle test of safe logic")]
#[test]
fn readcmd_cases_match_neovim() {
    run(
        "readcmd",
        include_str!("cases/readcmd.vim"),
        include_str!("cases/readcmd.golden"),
    );
}

#[cfg_attr(miri, ignore = "oracle test of safe logic")]
#[test]
fn filter_cases_match_neovim() {
    run(
        "filter",
        include_str!("cases/filter.vim"),
        include_str!("cases/filter.golden"),
    );
}

/// The splices (`on_bytes`) of every edit, as Neovim's folds hear them.
#[cfg_attr(miri, ignore = "oracle test of safe logic")]
#[test]
fn splices_cases_match_neovim() {
    run(
        "splices",
        include_str!("cases/splices.vim"),
        include_str!("cases/splices.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn map_cases_match_neovim() {
    run(
        "map",
        include_str!("cases/map.vim"),
        include_str!("cases/map.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn mapx_cases_match_neovim() {
    run(
        "mapx",
        include_str!("cases/mapx.vim"),
        include_str!("cases/mapx.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn mapfunc_cases_match_neovim() {
    run(
        "mapfunc",
        include_str!("cases/mapfunc.vim"),
        include_str!("cases/mapfunc.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn abbr_cases_match_neovim() {
    run(
        "abbr",
        include_str!("cases/abbr.vim"),
        include_str!("cases/abbr.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn abbrx_cases_match_neovim() {
    run(
        "abbrx",
        include_str!("cases/abbrx.vim"),
        include_str!("cases/abbrx.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn lmapx_cases_match_neovim() {
    run(
        "lmapx",
        include_str!("cases/lmapx.vim"),
        include_str!("cases/lmapx.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn getchar_cases_match_neovim() {
    run(
        "getchar",
        include_str!("cases/getchar.vim"),
        include_str!("cases/getchar.golden"),
    );
}

#[cfg_attr(miri, ignore = "oracle test of safe logic")]
#[test]
fn menu_cases_match_neovim() {
    run(
        "menu",
        include_str!("cases/menu.vim"),
        include_str!("cases/menu.golden"),
    );
}

#[cfg_attr(miri, ignore = "oracle test of safe logic")]
#[test]
fn emsg_cases_match_neovim() {
    run(
        "emsg",
        include_str!("cases/emsg.vim"),
        include_str!("cases/emsg.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn autocmd8_cases_match_neovim() {
    run(
        "autocmd8",
        include_str!("cases/autocmd8.vim"),
        include_str!("cases/autocmd8.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn autocmd9_cases_match_neovim() {
    run(
        "autocmd9",
        include_str!("cases/autocmd9.vim"),
        include_str!("cases/autocmd9.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn autocmd10_cases_match_neovim() {
    run(
        "autocmd10",
        include_str!("cases/autocmd10.vim"),
        include_str!("cases/autocmd10.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn autocmd11_cases_match_neovim() {
    run(
        "autocmd11",
        include_str!("cases/autocmd11.vim"),
        include_str!("cases/autocmd11.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn autocmd12_cases_match_neovim() {
    run(
        "autocmd12",
        include_str!("cases/autocmd12.vim"),
        include_str!("cases/autocmd12.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn autocmd13_cases_match_neovim() {
    run(
        "autocmd13",
        include_str!("cases/autocmd13.vim"),
        include_str!("cases/autocmd13.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn autocmd14_cases_match_neovim() {
    run(
        "autocmd14",
        include_str!("cases/autocmd14.vim"),
        include_str!("cases/autocmd14.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn autocmd15_cases_match_neovim() {
    run(
        "autocmd15",
        include_str!("cases/autocmd15.vim"),
        include_str!("cases/autocmd15.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn delmarks_cases_match_neovim() {
    run(
        "delmarks",
        include_str!("cases/delmarks.vim"),
        include_str!("cases/delmarks.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn autocmd16_cases_match_neovim() {
    run(
        "autocmd16",
        include_str!("cases/autocmd16.vim"),
        include_str!("cases/autocmd16.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn textfuncs_cases_match_neovim() {
    run(
        "textfuncs",
        include_str!("cases/textfuncs.vim"),
        include_str!("cases/textfuncs.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn searchfuncs_cases_match_neovim() {
    run(
        "searchfuncs",
        include_str!("cases/searchfuncs.vim"),
        include_str!("cases/searchfuncs.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn strfuncs_cases_match_neovim() {
    run(
        "strfuncs",
        include_str!("cases/strfuncs.vim"),
        include_str!("cases/strfuncs.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn sysfuncs_cases_match_neovim() {
    run(
        "sysfuncs",
        include_str!("cases/sysfuncs.vim"),
        include_str!("cases/sysfuncs.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn exmode_cases_match_neovim() {
    run(
        "exmode",
        include_str!("cases/exmode.vim"),
        include_str!("cases/exmode.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn hlfuncs_cases_match_neovim() {
    run(
        "hlfuncs",
        include_str!("cases/hlfuncs.vim"),
        include_str!("cases/hlfuncs.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn filesearch_cases_match_neovim() {
    run(
        "filesearch",
        include_str!("cases/filesearch.vim"),
        include_str!("cases/filesearch.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn testing_cases_match_neovim() {
    run(
        "testing",
        include_str!("cases/testing.vim"),
        include_str!("cases/testing.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn digraph_cases_match_neovim() {
    run(
        "digraph",
        include_str!("cases/digraph.vim"),
        include_str!("cases/digraph.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn winfuncs_cases_match_neovim() {
    run(
        "winfuncs",
        include_str!("cases/winfuncs.vim"),
        include_str!("cases/winfuncs.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn localdir_cases_match_neovim() {
    run(
        "localdir",
        include_str!("cases/localdir.vim"),
        include_str!("cases/localdir.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn statefuncs_cases_match_neovim() {
    run(
        "statefuncs",
        include_str!("cases/statefuncs.vim"),
        include_str!("cases/statefuncs.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn miscfuncs_cases_match_neovim() {
    run(
        "miscfuncs",
        include_str!("cases/miscfuncs.vim"),
        include_str!("cases/miscfuncs.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn listdo_cases_match_neovim() {
    run(
        "listdo",
        include_str!("cases/listdo.vim"),
        include_str!("cases/listdo.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn gotofile_cases_match_neovim() {
    run(
        "gotofile",
        include_str!("cases/gotofile.vim"),
        include_str!("cases/gotofile.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn tag_cases_match_neovim() {
    run(
        "tag",
        include_str!("cases/tag.vim"),
        include_str!("cases/tag.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn qf_cases_match_neovim() {
    run(
        "qf",
        include_str!("cases/qf.vim"),
        include_str!("cases/qf.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn qfwin_cases_match_neovim() {
    run(
        "qfwin",
        include_str!("cases/qfwin.vim"),
        include_str!("cases/qfwin.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn tabpage_cases_match_neovim() {
    run(
        "tabpage",
        include_str!("cases/tabpage.vim"),
        include_str!("cases/tabpage.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn bind_cases_match_neovim() {
    run(
        "bind",
        include_str!("cases/bind.vim"),
        include_str!("cases/bind.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn autowrite_cases_match_neovim() {
    run(
        "autowrite",
        include_str!("cases/autowrite.vim"),
        include_str!("cases/autowrite.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn diff_cases_match_neovim() {
    run(
        "diff",
        include_str!("cases/diff.vim"),
        include_str!("cases/diff.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn checktime_cases_match_neovim() {
    run(
        "checktime",
        include_str!("cases/checktime.vim"),
        include_str!("cases/checktime.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn ctx_cases_match_neovim() {
    run(
        "ctx",
        include_str!("cases/ctx.vim"),
        include_str!("cases/ctx.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn cmdset_cases_match_neovim() {
    run(
        "cmdset",
        include_str!("cases/cmdset.vim"),
        include_str!("cases/cmdset.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn input_cases_match_neovim() {
    run(
        "input",
        include_str!("cases/input.vim"),
        include_str!("cases/input.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn cmdctx_cases_match_neovim() {
    run(
        "cmdctx",
        include_str!("cases/cmdctx.vim"),
        include_str!("cases/cmdctx.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn cmdcmp_cases_match_neovim() {
    run(
        "cmdcmp",
        include_str!("cases/cmdcmp.vim"),
        include_str!("cases/cmdcmp.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn cmdlinecomp_cases_match_neovim() {
    run(
        "cmdlinecomp",
        include_str!("cases/cmdlinecomp.vim"),
        include_str!("cases/cmdlinecomp.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn wildinsert_cases_match_neovim() {
    run(
        "wildinsert",
        include_str!("cases/wildinsert.vim"),
        include_str!("cases/wildinsert.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn iskeyword_cases_match_neovim() {
    run(
        "iskeyword",
        include_str!("cases/iskeyword.vim"),
        include_str!("cases/iskeyword.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn complopt_cases_match_neovim() {
    run(
        "complopt",
        include_str!("cases/complopt.vim"),
        include_str!("cases/complopt.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn compl_cases_match_neovim() {
    run(
        "compl",
        include_str!("cases/compl.vim"),
        include_str!("cases/compl.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn compl2_cases_match_neovim() {
    run(
        "compl2",
        include_str!("cases/compl2.vim"),
        include_str!("cases/compl2.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn compl3_cases_match_neovim() {
    run(
        "compl3",
        include_str!("cases/compl3.vim"),
        include_str!("cases/compl3.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn compl4_cases_match_neovim() {
    run(
        "compl4",
        include_str!("cases/compl4.vim"),
        include_str!("cases/compl4.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn conceal_cases_match_neovim() {
    run(
        "conceal",
        include_str!("cases/conceal.vim"),
        include_str!("cases/conceal.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn extmark_cases_match_neovim() {
    run(
        "extmark",
        include_str!("cases/extmark.vim"),
        include_str!("cases/extmark.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn tsconceal_cases_match_neovim() {
    run(
        "tsconceal",
        include_str!("cases/tsconceal.vim"),
        include_str!("cases/tsconceal.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn tshl_cases_match_neovim() {
    run(
        "tshl",
        include_str!("cases/tshl.vim"),
        include_str!("cases/tshl.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn tsinject_cases_match_neovim() {
    run(
        "tsinject",
        include_str!("cases/tsinject.vim"),
        include_str!("cases/tsinject.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn virtinline_cases_match_neovim() {
    run(
        "virtinline",
        include_str!("cases/virtinline.vim"),
        include_str!("cases/virtinline.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn virtlines_cases_match_neovim() {
    run(
        "virtlines",
        include_str!("cases/virtlines.vim"),
        include_str!("cases/virtlines.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn virttext_cases_match_neovim() {
    run(
        "virttext",
        include_str!("cases/virttext.vim"),
        include_str!("cases/virttext.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn select_cases_match_neovim() {
    run(
        "select",
        include_str!("cases/select.vim"),
        include_str!("cases/select.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn conceallines_cases_match_neovim() {
    run(
        "conceallines",
        include_str!("cases/conceallines.vim"),
        include_str!("cases/conceallines.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn textformat_cases_match_neovim() {
    run(
        "textformat",
        include_str!("cases/textformat.vim"),
        include_str!("cases/textformat.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn textformat2_cases_match_neovim() {
    run(
        "textformat2",
        include_str!("cases/textformat2.vim"),
        include_str!("cases/textformat2.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn textformat3_cases_match_neovim() {
    run(
        "textformat3",
        include_str!("cases/textformat3.vim"),
        include_str!("cases/textformat3.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn textformat4_cases_match_neovim() {
    run(
        "textformat4",
        include_str!("cases/textformat4.vim"),
        include_str!("cases/textformat4.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn textformat5_cases_match_neovim() {
    run(
        "textformat5",
        include_str!("cases/textformat5.vim"),
        include_str!("cases/textformat5.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn virtualedit_cases_match_neovim() {
    run(
        "virtualedit",
        include_str!("cases/virtualedit.vim"),
        include_str!("cases/virtualedit.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn reindent_cases_match_neovim() {
    run(
        "reindent",
        include_str!("cases/reindent.vim"),
        include_str!("cases/reindent.golden"),
    );
}

#[test]
fn cindent_cases_match_neovim() {
    run(
        "cindent",
        include_str!("cases/cindent.vim"),
        include_str!("cases/cindent.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn timer_cases_match_neovim() {
    run(
        "timer",
        include_str!("cases/timer.vim"),
        include_str!("cases/timer.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn job_cases_match_neovim() {
    run(
        "job",
        include_str!("cases/job.vim"),
        include_str!("cases/job.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn api_cases_match_neovim() {
    run(
        "api",
        include_str!("cases/api.vim"),
        include_str!("cases/api.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn shada_cases_match_neovim() {
    run(
        "shada",
        include_str!("cases/shada.vim"),
        include_str!("cases/shada.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn swap_cases_match_neovim() {
    run(
        "swap",
        include_str!("cases/swap.vim"),
        include_str!("cases/swap.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn winbar_cases_match_neovim() {
    run(
        "winbar",
        include_str!("cases/winbar.vim"),
        include_str!("cases/winbar.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn opfunc_cases_match_neovim() {
    run(
        "opfunc",
        include_str!("cases/opfunc.vim"),
        include_str!("cases/opfunc.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn lockmarks_cases_match_neovim() {
    run(
        "lockmarks",
        include_str!("cases/lockmarks.vim"),
        include_str!("cases/lockmarks.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn textput_cases_match_neovim() {
    run(
        "textput",
        include_str!("cases/textput.vim"),
        include_str!("cases/textput.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn addsub_cases_match_neovim() {
    run(
        "addsub",
        include_str!("cases/addsub.vim"),
        include_str!("cases/addsub.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn mousekeys_cases_match_neovim() {
    run(
        "mousekeys",
        include_str!("cases/mousekeys.vim"),
        include_str!("cases/mousekeys.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn mousekeys2_cases_match_neovim() {
    run(
        "mousekeys2",
        include_str!("cases/mousekeys2.vim"),
        include_str!("cases/mousekeys2.golden"),
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares scripts with recorded output"
)]
#[test]
fn mousekeys3_cases_match_neovim() {
    run(
        "mousekeys3",
        include_str!("cases/mousekeys3.vim"),
        include_str!("cases/mousekeys3.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn mousekeys4_cases_match_neovim() {
    run(
        "mousekeys4",
        include_str!("cases/mousekeys4.vim"),
        include_str!("cases/mousekeys4.golden"),
    );
}

#[cfg_attr(miri, ignore = "reads and writes files; safe editor logic")]
#[test]
fn moreopts_cases_match_neovim() {
    run(
        "moreopts",
        include_str!("cases/moreopts.vim"),
        include_str!("cases/moreopts.golden"),
    );
}
