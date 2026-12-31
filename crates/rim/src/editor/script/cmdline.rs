//! Where a command ends and the next one starts: the per-command rules of Neovim's `do_one_cmd`.
//!
//! Ported from `ex_docmd.c` (`separate_nextcmd`, `check_nextcmd`, `skip_cmd`), `ex_cmds.lua` (the
//! flags of each command), `ex_cmds.c` (`do_sub`, `ex_sort`, the argument loops that find their own
//! end), `eval/vars.c` (`ex_let`, `ex_unletlock`, `skip_var_list`), `eval.c` (`find_name_end`,
//! `ex_echo`) and `regexp.c` (`skip_regexp_ex`, `skip_anyof`). A command without the `TRLBAR` flag
//! finds its own end (`check_nextcmd` after parsing what it takes); the others go through
//! `separate_nextcmd`.

use super::exnames::NVIM_COMMANDS;
use crate::editor::Editor;

// ---- flags of `ex_cmds.lua`, the ones that decide how a command ends or what it may take ------

/// `|` and `"` end the argument.
pub(super) const TRLBAR: u32 = 1 << 0;
/// `"` is no comment.
pub(super) const NOTRLCOM: u32 = 1 << 1;
/// Arguments are allowed.
pub(super) const EXTRA: u32 = 1 << 2;
/// An argument is required.
pub(super) const NEEDARG: u32 = 1 << 3;
/// `!` is allowed.
pub(super) const BANG: u32 = 1 << 4;
/// A range is allowed.
pub(super) const RANGE: u32 = 1 << 5;
/// `Ctrl-V` is kept in the argument.
pub(super) const CTRLV: u32 = 1 << 6;
/// A count may follow.
pub(super) const COUNT: u32 = 1 << 7;
/// A register may follow.
pub(super) const REGSTR: u32 = 1 << 8;
/// `l`, `p`, `#` flags may follow.
pub(super) const FLAGS: u32 = 1 << 9;
/// A file name (`EX_FILE1`: `XFILE | NOSPC`).
pub(super) const XFILE: u32 = 1 << 10;
/// Line number zero is allowed (as a count too).
pub(super) const ZEROR: u32 = 1 << 11;
/// A buffer name or number.
pub(super) const BUFNAME: u32 = 1 << 12;
/// An unlisted buffer may be named too.
pub(super) const BUFUNL: u32 = 1 << 13;
/// One file name only (`EX_NOSPC`): a blank is part of the name.
pub(super) const NOSPC: u32 = 1 << 14;
/// A `+cmd` argument may come first (`EX_CMDARG`).
pub(super) const CMDARG: u32 = 1 << 15;
/// `++opt=val` arguments may come first (`EX_ARGOPT`).
pub(super) const ARGOPT: u32 = 1 << 16;
/// The range covers a closed fold completely (`EX_WHOLEFOLD`).
pub(super) const WHOLEFOLD: u32 = 1 << 17;
/// Without a range the whole file (`EX_DFLALL`): `-range=%` of a user command.
pub(super) const DFLALL: u32 = 1 << 18;
/// A user command runs in the script that calls it (`EX_KEEPSCRIPT`: `-keepscript`).
pub(super) const KEEPSCRIPT: u32 = 1 << 19;
/// Completion keeps the blanks of the argument (`EX_ARGSPACE`: `-nargs=_`).
pub(super) const ARGSPACE: u32 = 1 << 20;

/// The commands of Neovim's `ex_cmds.lua` without `EX_BUFLOCK_OK` (once `EX_CMDWIN`; the command modifiers left out), sorted: they may edit another buffer
/// or window, so `curbuf_locked` refuses them.
pub(super) const NO_CMDWIN: &[&str] = &[
    "Next",
    "all",
    "argadd",
    "argdedupe",
    "argdelete",
    "argdo",
    "argedit",
    "argglobal",
    "arglocal",
    "args",
    "argument",
    "bNext",
    "ball",
    "bdelete",
    "bfirst",
    "blast",
    "bmodified",
    "bnext",
    "bprevious",
    "brewind",
    "bufdo",
    "buffer",
    "bunload",
    "bwipeout",
    "cNext",
    "cNfile",
    "cabove",
    "caddbuffer",
    "caddexpr",
    "caddfile",
    "cafter",
    "cbefore",
    "cbelow",
    "cbottom",
    "cbuffer",
    "cc",
    "cclose",
    "cdo",
    "cexpr",
    "cfdo",
    "cfile",
    "cfirst",
    "cgetbuffer",
    "cgetexpr",
    "cgetfile",
    "checkhealth",
    "checktime",
    "chistory",
    "clast",
    "cnewer",
    "cnext",
    "cnfile",
    "colder",
    "connect",
    "copen",
    "cpfile",
    "cprevious",
    "cquit",
    "crewind",
    "cwindow",
    "detach",
    "diffget",
    "diffoff",
    "diffpatch",
    "diffput",
    "diffsplit",
    "diffthis",
    "diffupdate",
    "djump",
    "drop",
    "dsplit",
    "edit",
    "enew",
    "ex",
    "exmode",
    "exusage",
    "fclose",
    "file",
    "find",
    "first",
    "folddoclosed",
    "folddoopen",
    "grep",
    "grepadd",
    "help",
    "helpclose",
    "helpgrep",
    "hide",
    "ijump",
    "isplit",
    "lNext",
    "lNfile",
    "labove",
    "laddbuffer",
    "laddexpr",
    "laddfile",
    "lafter",
    "last",
    "lbefore",
    "lbelow",
    "lbottom",
    "lbuffer",
    "lclose",
    "ldo",
    "lexpr",
    "lfdo",
    "lfile",
    "lfirst",
    "lgetbuffer",
    "lgetexpr",
    "lgetfile",
    "lgrep",
    "lgrepadd",
    "lhelpgrep",
    "lhistory",
    "ll",
    "llast",
    "lmake",
    "lnewer",
    "lnext",
    "lnfile",
    "loadview",
    "log",
    "lolder",
    "lopen",
    "lpfile",
    "lprevious",
    "lrewind",
    "lsp",
    "ltag",
    "lvimgrep",
    "lvimgrepadd",
    "lwindow",
    "make",
    "mksession",
    "mkspell",
    "mkview",
    "new",
    "next",
    "only",
    "options",
    "packdel",
    "packupdate",
    "pbuffer",
    "pclose",
    "pedit",
    "pop",
    "ppop",
    "preserve",
    "previous",
    "psearch",
    "ptNext",
    "ptag",
    "ptfirst",
    "ptjump",
    "ptlast",
    "ptnext",
    "ptprevious",
    "ptrewind",
    "ptselect",
    "quitall",
    "recover",
    "restart",
    "rewind",
    "rundo",
    "sNext",
    "sall",
    "sargument",
    "sbNext",
    "sball",
    "sbfirst",
    "sblast",
    "sbmodified",
    "sbnext",
    "sbprevious",
    "sbrewind",
    "sbuffer",
    "sfind",
    "sfirst",
    "slast",
    "snext",
    "sort",
    "spelldump",
    "spellgood",
    "spellinfo",
    "spellrare",
    "spellrepall",
    "spellundo",
    "spellwrong",
    "split",
    "sprevious",
    "srewind",
    "stag",
    "stjump",
    "stselect",
    "sunhide",
    "sview",
    "syncbind",
    "tNext",
    "tabNext",
    "tabdo",
    "tabedit",
    "tabfind",
    "tabfirst",
    "tablast",
    "tabmove",
    "tabnew",
    "tabnext",
    "tabprevious",
    "tabrewind",
    "tag",
    "tfirst",
    "tjump",
    "tlast",
    "tnext",
    "tprevious",
    "trewind",
    "trust",
    "tselect",
    "unhide",
    "uniq",
    "update",
    "view",
    "vimgrep",
    "vimgrepadd",
    "visual",
    "viusage",
    "vnew",
    "vsplit",
    "wNext",
    "windo",
    "winsize",
    "wnext",
    "wprevious",
    "wq",
    "wqall",
    "wundo",
    "xall",
];

/// A command of rim: its shortest abbreviation, its name, and its flags.
pub(super) struct CmdDef {
    pub long: &'static str,
    pub argt: u32,
}

/// A command of rim; its abbreviations come from the table of Neovim (`find_command`).
const fn c(_short: &'static str, long: &'static str, argt: u32) -> CmdDef {
    CmdDef { long, argt }
}

/// Flags as in `ex_cmds.lua` (v0.13.0); `stats` and `compact` are rim's own, taken as `:nohlsearch`.
pub(super) const CMDS: &[CmdDef] = &[
    c(
        "w",
        "write",
        RANGE | BANG | XFILE | NOSPC | ARGOPT | TRLBAR | WHOLEFOLD,
    ),
    c(
        "up",
        "update",
        RANGE | BANG | XFILE | NOSPC | ARGOPT | TRLBAR | WHOLEFOLD,
    ),
    c(
        "wq",
        "wq",
        RANGE | BANG | XFILE | NOSPC | ARGOPT | TRLBAR | WHOLEFOLD,
    ),
    c(
        "x",
        "xit",
        RANGE | BANG | XFILE | NOSPC | ARGOPT | TRLBAR | WHOLEFOLD,
    ),
    c("wqa", "wqall", BANG | XFILE | NOSPC | TRLBAR),
    c("wa", "wall", BANG | TRLBAR),
    c(
        "wn",
        "wnext",
        RANGE | BANG | XFILE | EXTRA | NOSPC | ARGOPT | TRLBAR,
    ),
    c(
        "wN",
        "wNext",
        RANGE | WHOLEFOLD | BANG | XFILE | EXTRA | NOSPC | ARGOPT | TRLBAR,
    ),
    c(
        "wp",
        "wprevious",
        RANGE | BANG | XFILE | EXTRA | NOSPC | ARGOPT | TRLBAR,
    ),
    c(
        "dr",
        "drop",
        BANG | XFILE | EXTRA | CMDARG | NEEDARG | ARGOPT | TRLBAR,
    ),
    c("cq", "cquit", RANGE | COUNT | ZEROR | BANG | TRLBAR),
    c("xa", "xall", BANG | TRLBAR),
    c("q", "quit", BANG | RANGE | COUNT | TRLBAR),
    c("qa", "qall", BANG | TRLBAR),
    c("quita", "quitall", BANG | TRLBAR),
    c("clo", "close", BANG | RANGE | COUNT | TRLBAR),
    c("cle", "clearjumps", TRLBAR),
    c("hid", "hide", BANG | RANGE | COUNT | EXTRA | TRLBAR),
    c("cd", "cd", BANG | XFILE | NOSPC | TRLBAR),
    c("chd", "chdir", BANG | XFILE | NOSPC | TRLBAR),
    c("changes", "changes", TRLBAR),
    c("lc", "lcd", BANG | XFILE | NOSPC | TRLBAR),
    c("lch", "lchdir", BANG | XFILE | NOSPC | TRLBAR),
    c("tcd", "tcd", BANG | XFILE | NOSPC | TRLBAR),
    c("tch", "tchdir", BANG | XFILE | NOSPC | TRLBAR),
    c("bc", "bcd", BANG | XFILE | NOSPC | TRLBAR),
    c("bch", "bchdir", BANG | XFILE | NOSPC | TRLBAR),
    c("pw", "pwd", TRLBAR),
    c(
        "ar",
        "args",
        BANG | XFILE | EXTRA | CMDARG | ARGOPT | TRLBAR,
    ),
    c(
        "argl",
        "arglocal",
        BANG | XFILE | EXTRA | CMDARG | ARGOPT | TRLBAR,
    ),
    c(
        "argg",
        "argglobal",
        BANG | XFILE | EXTRA | CMDARG | ARGOPT | TRLBAR,
    ),
    c(
        "arga",
        "argadd",
        BANG | RANGE | ZEROR | XFILE | EXTRA | TRLBAR,
    ),
    c("argd", "argdelete", BANG | RANGE | XFILE | EXTRA | TRLBAR),
    c(
        "arge",
        "argedit",
        BANG | NEEDARG | RANGE | ZEROR | XFILE | EXTRA | CMDARG | ARGOPT | TRLBAR,
    ),
    c(
        "argu",
        "argument",
        BANG | RANGE | COUNT | EXTRA | CMDARG | ARGOPT | TRLBAR,
    ),
    c(
        "n",
        "next",
        RANGE | BANG | XFILE | EXTRA | CMDARG | ARGOPT | TRLBAR,
    ),
    c(
        "prev",
        "previous",
        EXTRA | RANGE | COUNT | BANG | CMDARG | ARGOPT | TRLBAR,
    ),
    c(
        "N",
        "Next",
        EXTRA | RANGE | COUNT | BANG | CMDARG | ARGOPT | TRLBAR,
    ),
    c("fir", "first", EXTRA | BANG | CMDARG | ARGOPT | TRLBAR),
    c("la", "last", EXTRA | BANG | CMDARG | ARGOPT | TRLBAR),
    c("rew", "rewind", EXTRA | BANG | CMDARG | ARGOPT | TRLBAR),
    c(
        "sa",
        "sargument",
        BANG | RANGE | COUNT | EXTRA | CMDARG | ARGOPT | TRLBAR,
    ),
    c(
        "sn",
        "snext",
        RANGE | BANG | XFILE | EXTRA | CMDARG | ARGOPT | TRLBAR,
    ),
    c(
        "sN",
        "sNext",
        EXTRA | RANGE | COUNT | BANG | CMDARG | ARGOPT | TRLBAR,
    ),
    c(
        "sp",
        "sprevious",
        EXTRA | RANGE | COUNT | BANG | CMDARG | ARGOPT | TRLBAR,
    ),
    c("sre", "srewind", EXTRA | BANG | CMDARG | ARGOPT | TRLBAR),
    c("sfir", "sfirst", EXTRA | BANG | CMDARG | ARGOPT | TRLBAR),
    c("sl", "slast", EXTRA | BANG | CMDARG | ARGOPT | TRLBAR),
    c("argded", "argdedupe", TRLBAR),
    c("al", "all", BANG | RANGE | COUNT | TRLBAR),
    c("bal", "ball", RANGE | COUNT | TRLBAR),
    c("sal", "sall", BANG | RANGE | COUNT | TRLBAR),
    c("sbal", "sball", RANGE | COUNT | CMDARG | TRLBAR),
    c(
        "argdo",
        "argdo",
        BANG | NEEDARG | EXTRA | NOTRLCOM | RANGE | DFLALL,
    ),
    c(
        "bufdo",
        "bufdo",
        BANG | NEEDARG | EXTRA | NOTRLCOM | RANGE | DFLALL,
    ),
    c(
        "windo",
        "windo",
        NEEDARG | EXTRA | NOTRLCOM | RANGE | DFLALL,
    ),
    c(
        "tabdo",
        "tabdo",
        NEEDARG | EXTRA | NOTRLCOM | RANGE | DFLALL,
    ),
    c(
        "tabc",
        "tabclose",
        BANG | RANGE | ZEROR | EXTRA | NOSPC | TRLBAR,
    ),
    c(
        "tabe",
        "tabedit",
        BANG | XFILE | NOSPC | RANGE | ZEROR | CMDARG | ARGOPT | TRLBAR,
    ),
    c(
        "tabf",
        "tabfind",
        BANG | XFILE | NOSPC | RANGE | ZEROR | CMDARG | ARGOPT | NEEDARG | TRLBAR,
    ),
    c("tabfir", "tabfirst", TRLBAR),
    c("tabm", "tabmove", RANGE | ZEROR | EXTRA | NOSPC | TRLBAR),
    c("tabl", "tablast", TRLBAR),
    c("tabn", "tabnext", RANGE | ZEROR | EXTRA | NOSPC | TRLBAR),
    c(
        "tabnew",
        "tabnew",
        BANG | XFILE | NOSPC | RANGE | ZEROR | CMDARG | ARGOPT | TRLBAR,
    ),
    c(
        "tabo",
        "tabonly",
        BANG | RANGE | ZEROR | EXTRA | NOSPC | TRLBAR,
    ),
    c(
        "tabp",
        "tabprevious",
        RANGE | ZEROR | EXTRA | NOSPC | TRLBAR,
    ),
    c("tabN", "tabNext", RANGE | ZEROR | EXTRA | NOSPC | TRLBAR),
    c("tabr", "tabrewind", TRLBAR),
    c("tabs", "tabs", TRLBAR),
    c("winc", "wincmd", NEEDARG | EXTRA | NOSPC | RANGE | COUNT),
    c("on", "only", BANG | RANGE | COUNT | TRLBAR),
    c("dig", "digraphs", BANG | EXTRA | TRLBAR),
    c("res", "resize", RANGE | EXTRA | TRLBAR),
    c("ve", "version", EXTRA | TRLBAR),
    c("vert", "vertical", NEEDARG | EXTRA | NOTRLCOM),
    c("ene", "enew", BANG | TRLBAR),
    c(
        "new",
        "new",
        BANG | XFILE | NOSPC | RANGE | CMDARG | ARGOPT | TRLBAR,
    ),
    c(
        "vne",
        "vnew",
        BANG | XFILE | NOSPC | RANGE | CMDARG | ARGOPT | TRLBAR,
    ),
    c(
        "sp",
        "split",
        BANG | XFILE | NOSPC | RANGE | CMDARG | ARGOPT | TRLBAR,
    ),
    c(
        "vs",
        "vsplit",
        BANG | XFILE | NOSPC | RANGE | CMDARG | ARGOPT | TRLBAR,
    ),
    c("e", "edit", BANG | XFILE | NOSPC | CMDARG | ARGOPT | TRLBAR),
    c(
        "vie",
        "view",
        BANG | XFILE | NOSPC | CMDARG | ARGOPT | TRLBAR,
    ),
    // `ex_edit` too: no `CMD_visual` case anywhere.
    c(
        "vi",
        "visual",
        BANG | XFILE | NOSPC | CMDARG | ARGOPT | TRLBAR,
    ),
    c(
        "sv",
        "sview",
        BANG | XFILE | NOSPC | RANGE | CMDARG | ARGOPT | TRLBAR,
    ),
    c(
        "fin",
        "find",
        RANGE | BANG | XFILE | EXTRA | NOSPC | CMDARG | ARGOPT | TRLBAR | NEEDARG,
    ),
    c(
        "sf",
        "sfind",
        BANG | XFILE | EXTRA | NOSPC | RANGE | CMDARG | ARGOPT | TRLBAR | NEEDARG,
    ),
    c("int", "intro", TRLBAR),
    c("upt", "uptime", 0),
    // Only the `:bcd` line of a session runs (`ex_lua_session`); no `TRLBAR`: a `|` is Lua's.
    c("lua", "lua", RANGE | EXTRA),
    c("exm", "exmode", TRLBAR),
    c("stopi", "stopinsert", BANG | TRLBAR),
    c("log", "log", EXTRA | TRLBAR),
    c("redr", "redraw", BANG | TRLBAR),
    c("redraws", "redrawstatus", BANG | TRLBAR),
    c("sl", "sleep", BANG | RANGE | COUNT | EXTRA | TRLBAR),
    c("f", "file", RANGE | ZEROR | BANG | XFILE | NOSPC | TRLBAR),
    c("bad", "badd", NEEDARG | XFILE | NOSPC | TRLBAR),
    c("balt", "balt", NEEDARG | XFILE | NOSPC | TRLBAR),
    c("bn", "bnext", BANG | RANGE | COUNT | CMDARG | TRLBAR),
    c("bp", "bprevious", BANG | RANGE | COUNT | CMDARG | TRLBAR),
    c("bN", "bNext", BANG | RANGE | COUNT | CMDARG | TRLBAR),
    c("br", "brewind", BANG | RANGE | CMDARG | TRLBAR),
    c("bf", "bfirst", BANG | RANGE | CMDARG | TRLBAR),
    c("bl", "blast", BANG | RANGE | CMDARG | TRLBAR),
    c("bm", "bmodified", BANG | RANGE | COUNT | CMDARG | TRLBAR),
    c(
        "b",
        "buffer",
        BANG | RANGE | BUFNAME | BUFUNL | COUNT | EXTRA | CMDARG | TRLBAR,
    ),
    c(
        "sb",
        "sbuffer",
        BANG | RANGE | BUFNAME | BUFUNL | COUNT | EXTRA | CMDARG | TRLBAR,
    ),
    c(
        "pb",
        "pbuffer",
        BANG | RANGE | BUFNAME | BUFUNL | COUNT | EXTRA | CMDARG | TRLBAR,
    ),
    c("pc", "pclose", BANG | TRLBAR),
    c(
        "ped",
        "pedit",
        BANG | XFILE | NOSPC | CMDARG | ARGOPT | TRLBAR,
    ),
    c("ta", "tag", RANGE | BANG | EXTRA | NOSPC | TRLBAR | ZEROR),
    c("tags", "tags", TRLBAR),
    c("po", "pop", RANGE | BANG | COUNT | TRLBAR | ZEROR),
    c("pp", "ppop", RANGE | BANG | COUNT | TRLBAR | ZEROR),
    c("tn", "tnext", RANGE | BANG | TRLBAR | ZEROR),
    c("tN", "tNext", RANGE | BANG | TRLBAR | ZEROR),
    c("tp", "tprevious", RANGE | BANG | TRLBAR | ZEROR),
    c("tr", "trewind", RANGE | BANG | TRLBAR | ZEROR),
    c("tf", "tfirst", RANGE | BANG | TRLBAR | ZEROR),
    c("tl", "tlast", BANG | TRLBAR),
    c("ts", "tselect", BANG | TRLBAR | EXTRA | NOSPC),
    c("tj", "tjump", BANG | TRLBAR | EXTRA | NOSPC),
    c("sts", "stselect", BANG | TRLBAR | EXTRA | NOSPC),
    c("stj", "stjump", BANG | TRLBAR | EXTRA | NOSPC),
    c("pts", "ptselect", BANG | TRLBAR | EXTRA | NOSPC),
    c("ptj", "ptjump", BANG | TRLBAR | EXTRA | NOSPC),
    c("lt", "ltag", BANG | TRLBAR | EXTRA | NOSPC),
    // quickfix.c
    c("cNext", "cNext", RANGE | COUNT | TRLBAR | BANG),
    c("cNfile", "cNfile", RANGE | COUNT | TRLBAR | BANG),
    c("cabove", "cabove", RANGE | COUNT | TRLBAR),
    c("caddbuffer", "caddbuffer", RANGE | EXTRA | NOSPC | TRLBAR),
    c("caddexpr", "caddexpr", NEEDARG | EXTRA | NOSPC | NOTRLCOM),
    c("caddfile", "caddfile", TRLBAR | XFILE | EXTRA | NOSPC),
    c("cafter", "cafter", RANGE | COUNT | TRLBAR),
    c("cbefore", "cbefore", RANGE | COUNT | TRLBAR),
    c("cbelow", "cbelow", RANGE | COUNT | TRLBAR),
    c("cbottom", "cbottom", TRLBAR),
    c("cbuffer", "cbuffer", BANG | RANGE | EXTRA | NOSPC | TRLBAR),
    c("cc", "cc", RANGE | COUNT | TRLBAR | BANG),
    c("cclose", "cclose", TRLBAR),
    c(
        "cdo",
        "cdo",
        BANG | NEEDARG | EXTRA | NOTRLCOM | RANGE | DFLALL,
    ),
    c("cexpr", "cexpr", NEEDARG | EXTRA | NOSPC | NOTRLCOM | BANG),
    c(
        "cfdo",
        "cfdo",
        BANG | NEEDARG | EXTRA | NOTRLCOM | RANGE | DFLALL,
    ),
    c("cfile", "cfile", TRLBAR | XFILE | EXTRA | NOSPC | BANG),
    c("cfirst", "cfirst", RANGE | COUNT | TRLBAR | BANG),
    c("cgetbuffer", "cgetbuffer", RANGE | EXTRA | NOSPC | TRLBAR),
    c("cgetexpr", "cgetexpr", NEEDARG | EXTRA | NOSPC | NOTRLCOM),
    c("cgetfile", "cgetfile", TRLBAR | XFILE | EXTRA | NOSPC),
    c("chistory", "chistory", RANGE | COUNT | TRLBAR),
    c("clast", "clast", RANGE | COUNT | TRLBAR | BANG),
    c("clist", "clist", BANG | EXTRA | TRLBAR),
    c("cnext", "cnext", RANGE | COUNT | TRLBAR | BANG),
    c("cnewer", "cnewer", RANGE | COUNT | TRLBAR),
    c("cnfile", "cnfile", RANGE | COUNT | TRLBAR | BANG),
    c("colder", "colder", RANGE | COUNT | TRLBAR),
    c("copen", "copen", RANGE | COUNT | TRLBAR),
    c("cpfile", "cpfile", RANGE | COUNT | TRLBAR | BANG),
    c("cprevious", "cprevious", RANGE | COUNT | TRLBAR | BANG),
    c("crewind", "crewind", RANGE | COUNT | TRLBAR | BANG),
    c("cwindow", "cwindow", RANGE | COUNT | TRLBAR),
    c(
        "grep",
        "grep",
        RANGE | BANG | NEEDARG | EXTRA | NOTRLCOM | TRLBAR | XFILE,
    ),
    c(
        "grepadd",
        "grepadd",
        RANGE | BANG | NEEDARG | EXTRA | NOTRLCOM | TRLBAR | XFILE,
    ),
    c("lNext", "lNext", RANGE | COUNT | TRLBAR | BANG),
    c("lNfile", "lNfile", RANGE | COUNT | TRLBAR | BANG),
    c("labove", "labove", RANGE | COUNT | TRLBAR),
    c("laddbuffer", "laddbuffer", RANGE | EXTRA | NOSPC | TRLBAR),
    c("laddexpr", "laddexpr", NEEDARG | EXTRA | NOSPC | NOTRLCOM),
    c("laddfile", "laddfile", TRLBAR | XFILE | EXTRA | NOSPC),
    c("lafter", "lafter", RANGE | COUNT | TRLBAR),
    c("lbefore", "lbefore", RANGE | COUNT | TRLBAR),
    c("lbelow", "lbelow", RANGE | COUNT | TRLBAR),
    c("lbottom", "lbottom", TRLBAR),
    c("lbuffer", "lbuffer", BANG | RANGE | EXTRA | NOSPC | TRLBAR),
    c("lclose", "lclose", RANGE | COUNT | TRLBAR),
    c(
        "ldo",
        "ldo",
        BANG | NEEDARG | EXTRA | NOTRLCOM | RANGE | DFLALL,
    ),
    c("lexpr", "lexpr", NEEDARG | EXTRA | NOSPC | NOTRLCOM | BANG),
    c(
        "lfdo",
        "lfdo",
        BANG | NEEDARG | EXTRA | NOTRLCOM | RANGE | DFLALL,
    ),
    c("lfile", "lfile", TRLBAR | XFILE | EXTRA | NOSPC | BANG),
    c("lfirst", "lfirst", RANGE | COUNT | TRLBAR | BANG),
    c("lgetbuffer", "lgetbuffer", RANGE | EXTRA | NOSPC | TRLBAR),
    c("lgetexpr", "lgetexpr", NEEDARG | EXTRA | NOSPC | NOTRLCOM),
    c("lgetfile", "lgetfile", TRLBAR | XFILE | EXTRA | NOSPC),
    c(
        "lgrep",
        "lgrep",
        RANGE | BANG | NEEDARG | EXTRA | NOTRLCOM | TRLBAR | XFILE,
    ),
    c(
        "lgrepadd",
        "lgrepadd",
        RANGE | BANG | NEEDARG | EXTRA | NOTRLCOM | TRLBAR | XFILE,
    ),
    c("lhistory", "lhistory", RANGE | COUNT | TRLBAR),
    c("ll", "ll", RANGE | COUNT | TRLBAR | BANG),
    c("llast", "llast", RANGE | COUNT | TRLBAR | BANG),
    c("llist", "llist", BANG | EXTRA | TRLBAR),
    c("lmake", "lmake", BANG | EXTRA | NOTRLCOM | TRLBAR | XFILE),
    c("lnewer", "lnewer", RANGE | COUNT | TRLBAR),
    c("lnext", "lnext", RANGE | COUNT | TRLBAR | BANG),
    c("lnfile", "lnfile", RANGE | COUNT | TRLBAR | BANG),
    c("lolder", "lolder", RANGE | COUNT | TRLBAR),
    c("lopen", "lopen", RANGE | COUNT | TRLBAR),
    c("lpfile", "lpfile", RANGE | COUNT | TRLBAR | BANG),
    c("lprevious", "lprevious", RANGE | COUNT | TRLBAR | BANG),
    c("lrewind", "lrewind", RANGE | COUNT | TRLBAR | BANG),
    c(
        "lvimgrep",
        "lvimgrep",
        RANGE | BANG | NEEDARG | EXTRA | NOTRLCOM | TRLBAR | XFILE,
    ),
    c(
        "lvimgrepadd",
        "lvimgrepadd",
        RANGE | BANG | NEEDARG | EXTRA | NOTRLCOM | TRLBAR | XFILE,
    ),
    c("lwindow", "lwindow", RANGE | COUNT | TRLBAR),
    c("make", "make", BANG | EXTRA | NOTRLCOM | TRLBAR | XFILE),
    c(
        "vimgrep",
        "vimgrep",
        RANGE | BANG | NEEDARG | EXTRA | NOTRLCOM | TRLBAR | XFILE,
    ),
    c(
        "vimgrepadd",
        "vimgrepadd",
        RANGE | BANG | NEEDARG | EXTRA | NOTRLCOM | TRLBAR | XFILE,
    ),
    c("sta", "stag", RANGE | BANG | EXTRA | NOSPC | TRLBAR | ZEROR),
    c("pt", "ptag", RANGE | BANG | EXTRA | NOSPC | TRLBAR | ZEROR),
    c("ptn", "ptnext", RANGE | BANG | TRLBAR | ZEROR),
    c("ptN", "ptNext", RANGE | BANG | TRLBAR | ZEROR),
    c("ptp", "ptprevious", RANGE | BANG | TRLBAR | ZEROR),
    c("ptr", "ptrewind", RANGE | BANG | TRLBAR | ZEROR),
    c("ptf", "ptfirst", RANGE | BANG | TRLBAR | ZEROR),
    c("ptl", "ptlast", BANG | TRLBAR),
    c("sbn", "sbnext", RANGE | COUNT | CMDARG | TRLBAR),
    c("sbp", "sbprevious", RANGE | COUNT | CMDARG | TRLBAR),
    c("sbN", "sbNext", RANGE | COUNT | CMDARG | TRLBAR),
    c("sbr", "sbrewind", CMDARG | TRLBAR),
    c("sbf", "sbfirst", CMDARG | TRLBAR),
    c("sbl", "sblast", CMDARG | TRLBAR),
    c("sbm", "sbmodified", RANGE | COUNT | CMDARG | TRLBAR),
    c("ls", "ls", BANG | EXTRA | TRLBAR),
    c("buffers", "buffers", BANG | EXTRA | TRLBAR),
    c("files", "files", BANG | EXTRA | TRLBAR),
    c(
        "bd",
        "bdelete",
        BANG | RANGE | BUFNAME | COUNT | EXTRA | TRLBAR,
    ),
    c(
        "checkt",
        "checktime",
        RANGE | BUFNAME | COUNT | EXTRA | TRLBAR,
    ),
    c(
        "bw",
        "bwipeout",
        BANG | RANGE | BUFNAME | BUFUNL | COUNT | EXTRA | TRLBAR,
    ),
    c(
        "bun",
        "bunload",
        BANG | RANGE | BUFNAME | COUNT | EXTRA | TRLBAR,
    ),
    c("syn", "syntax", EXTRA | NOTRLCOM),
    c("hi", "highlight", BANG | EXTRA | TRLBAR),
    c("colo", "colorscheme", EXTRA | TRLBAR),
    c("noh", "nohlsearch", TRLBAR),
    c("sync", "syncbind", TRLBAR),
    c("pres", "preserve", TRLBAR),
    c("rec", "recover", BANG | XFILE | NOSPC | TRLBAR),
    c("swapn", "swapname", TRLBAR),
    c("dif", "diffupdate", BANG | TRLBAR),
    c("diffg", "diffget", RANGE | ZEROR | EXTRA | TRLBAR),
    c("diffo", "diffoff", BANG | TRLBAR),
    c("diffp", "diffpatch", EXTRA | XFILE | TRLBAR),
    c("diffpu", "diffput", RANGE | ZEROR | EXTRA | TRLBAR),
    c("diffs", "diffsplit", EXTRA | XFILE | NOSPC | TRLBAR),
    c("difft", "diffthis", TRLBAR),
    c("sig", "sign", NEEDARG | RANGE | EXTRA),
    c("mk", "mkexrc", BANG | XFILE | NOSPC | TRLBAR),
    c("mks", "mksession", BANG | XFILE | NOSPC | TRLBAR),
    c("mkv", "mkvimrc", BANG | XFILE | NOSPC | TRLBAR),
    c("mkvie", "mkview", BANG | XFILE | NOSPC | TRLBAR),
    c("lo", "loadview", XFILE | NOSPC | TRLBAR),
    c("loadk", "loadkeymap", 0),
    c("scripte", "scriptencoding", EXTRA | TRLBAR),
    c("au", "autocmd", BANG | EXTRA | NOTRLCOM | CTRLV),
    c("aug", "augroup", BANG | EXTRA | NOSPC | TRLBAR),
    c("do", "doautocmd", EXTRA | TRLBAR),
    c("doautoa", "doautoall", EXTRA | TRLBAR),
    c("hist", "history", EXTRA | TRLBAR),
    c("mes", "messages", EXTRA | TRLBAR | RANGE),
    c("undol", "undolist", TRLBAR),
    c("di", "display", EXTRA | NOTRLCOM | TRLBAR),
    c("reg", "registers", EXTRA | NOTRLCOM | TRLBAR),
    c("undoj", "undojoin", TRLBAR),
    c("go", "goto", RANGE | COUNT | TRLBAR),
    c("ea", "earlier", TRLBAR | EXTRA),
    c("lat", "later", TRLBAR | EXTRA),
    c("u", "undo", BANG | RANGE | COUNT | ZEROR | TRLBAR),
    c("red", "redo", TRLBAR),
    c("se", "set", BANG | TRLBAR | EXTRA),
    c("setl", "setlocal", BANG | TRLBAR | EXTRA),
    c("setf", "setfiletype", TRLBAR | EXTRA | NEEDARG),
    c("setg", "setglobal", BANG | TRLBAR | EXTRA),
    c("d", "delete", RANGE | REGSTR | COUNT | TRLBAR | WHOLEFOLD),
    c("delm", "delmarks", BANG | EXTRA | TRLBAR),
    c("marks", "marks", EXTRA | TRLBAR),
    c("y", "yank", RANGE | REGSTR | COUNT | TRLBAR | WHOLEFOLD),
    c("m", "move", RANGE | EXTRA | TRLBAR | WHOLEFOLD),
    c("t", "t", RANGE | EXTRA | TRLBAR | WHOLEFOLD),
    c("co", "copy", RANGE | EXTRA | TRLBAR | WHOLEFOLD),
    c(">", ">", RANGE | COUNT | FLAGS | TRLBAR | WHOLEFOLD),
    c("<", "<", RANGE | COUNT | FLAGS | TRLBAR | WHOLEFOLD),
    c(
        "j",
        "join",
        BANG | RANGE | COUNT | FLAGS | TRLBAR | WHOLEFOLD,
    ),
    c("ju", "jumps", TRLBAR),
    c("oldf", "oldfiles", BANG | TRLBAR),
    c("rshad", "rshada", BANG | XFILE | NOSPC | TRLBAR),
    c("rvim", "rviminfo", BANG | XFILE | NOSPC | TRLBAR),
    c("wshad", "wshada", BANG | XFILE | NOSPC | TRLBAR),
    c("wvim", "wviminfo", BANG | XFILE | NOSPC | TRLBAR),
    c("fo", "fold", RANGE | WHOLEFOLD | TRLBAR),
    c("foldc", "foldclose", RANGE | BANG | WHOLEFOLD | TRLBAR),
    c("foldd", "folddoopen", RANGE | NEEDARG | EXTRA | NOTRLCOM),
    c(
        "folddoc",
        "folddoclosed",
        RANGE | NEEDARG | EXTRA | NOTRLCOM,
    ),
    c("foldo", "foldopen", RANGE | BANG | WHOLEFOLD | TRLBAR),
    c("a", "append", BANG | RANGE | ZEROR | TRLBAR),
    c("i", "insert", BANG | RANGE | TRLBAR),
    c("c", "change", BANG | RANGE | COUNT | TRLBAR | WHOLEFOLD),
    c("p", "print", RANGE | COUNT | FLAGS | TRLBAR | WHOLEFOLD),
    c(
        "pu",
        "put",
        BANG | RANGE | REGSTR | ZEROR | TRLBAR | WHOLEFOLD,
    ),
    c("nu", "number", RANGE | COUNT | FLAGS | TRLBAR | WHOLEFOLD),
    c("#", "#", RANGE | COUNT | FLAGS | TRLBAR | WHOLEFOLD),
    c("l", "list", RANGE | COUNT | FLAGS | TRLBAR | WHOLEFOLD),
    c("k", "k", RANGE | EXTRA | TRLBAR),
    c("ma", "mark", RANGE | EXTRA | TRLBAR),
    c("=", "=", RANGE | EXTRA),
    c(
        "norm",
        "normal",
        RANGE | BANG | EXTRA | NEEDARG | NOTRLCOM | CTRLV,
    ),
    // The mapping commands (`mapping.rs`): `:map` takes `Ctrl-V` in its argument, `:mapclear` does not.
    c("", "map", BANG | EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "nmap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "vmap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "xmap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "smap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "omap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "imap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "cmap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "lmap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "tmap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "noremap", BANG | EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "nnoremap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "vnoremap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "xnoremap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "snoremap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "onoremap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "inoremap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "cnoremap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "lnoremap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "tnoremap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "unmap", BANG | EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "nunmap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "vunmap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "xunmap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "sunmap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "ounmap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "iunmap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "cunmap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "lunmap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "tunmap", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("mat", "match", RANGE | EXTRA),
    c(
        "",
        "menu",
        RANGE | ZEROR | BANG | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c(
        "",
        "noremenu",
        RANGE | ZEROR | BANG | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c(
        "",
        "amenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c(
        "",
        "anoremenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c("", "aunmenu", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c(
        "",
        "nmenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c(
        "",
        "nnoremenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c("", "nunmenu", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c(
        "",
        "vmenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c(
        "",
        "vnoremenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c("", "vunmenu", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c(
        "",
        "xmenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c(
        "",
        "xnoremenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c("", "xunmenu", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c(
        "",
        "smenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c(
        "",
        "snoremenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c("", "sunmenu", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c(
        "",
        "omenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c(
        "",
        "onoremenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c("", "ounmenu", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c(
        "",
        "imenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c(
        "",
        "inoremenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c("", "iunmenu", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c(
        "",
        "cmenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c(
        "",
        "cnoremenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c("", "cunmenu", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c(
        "",
        "tlmenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c(
        "",
        "tlnoremenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c("", "tlunmenu", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c(
        "",
        "tmenu",
        RANGE | ZEROR | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c("", "tunmenu", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "unmenu", BANG | EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c(
        "",
        "emenu",
        NEEDARG | RANGE | EXTRA | TRLBAR | NOTRLCOM | CTRLV,
    ),
    c("", "menutranslate", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "popup", NEEDARG | EXTRA | BANG | TRLBAR | NOTRLCOM),
    c("", "mapclear", BANG | EXTRA | TRLBAR),
    c("", "nmapclear", EXTRA | TRLBAR),
    c("", "vmapclear", EXTRA | TRLBAR),
    c("", "xmapclear", EXTRA | TRLBAR),
    c("", "smapclear", EXTRA | TRLBAR),
    c("", "omapclear", EXTRA | TRLBAR),
    c("", "imapclear", EXTRA | TRLBAR),
    c("", "cmapclear", EXTRA | TRLBAR),
    c("", "lmapclear", EXTRA | TRLBAR),
    c("", "tmapclear", EXTRA | TRLBAR),
    c("", "abbreviate", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "iabbrev", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "cabbrev", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "noreabbrev", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "inoreabbrev", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "cnoreabbrev", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "unabbreviate", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "iunabbrev", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "cunabbrev", EXTRA | TRLBAR | NOTRLCOM | CTRLV),
    c("", "abclear", EXTRA | TRLBAR),
    c("", "iabclear", EXTRA | TRLBAR),
    c("", "cabclear", EXTRA | TRLBAR),
    c("sor", "sort", RANGE | BANG | EXTRA | NOTRLCOM | WHOLEFOLD),
    c("~", "~", RANGE | EXTRA | WHOLEFOLD),
    c("g", "global", RANGE | BANG | EXTRA | WHOLEFOLD),
    c("v", "vglobal", RANGE | EXTRA | WHOLEFOLD),
    c(
        "r",
        "read",
        BANG | RANGE | ZEROR | XFILE | NOSPC | ARGOPT | TRLBAR | WHOLEFOLD,
    ),
    c("sav", "saveas", BANG | XFILE | NOSPC | TRLBAR),
    c("ret", "retab", TRLBAR | RANGE | BANG | EXTRA | WHOLEFOLD),
    c("stats", "stats", TRLBAR),
    c("compact", "compact", TRLBAR),
    c("com", "command", EXTRA | BANG | NOTRLCOM | CTRLV),
    c("comc", "comclear", TRLBAR),
    c(
        "delc",
        "delcommand",
        BANG | NEEDARG | EXTRA | NOSPC | TRLBAR,
    ),
    c("let", "let", EXTRA | NOTRLCOM),
    c("cons", "const", EXTRA | NOTRLCOM),
    c("fc", "fclose", BANG | RANGE | TRLBAR),
    c("fu", "function", BANG | EXTRA),
    c("retu", "return", EXTRA | NOTRLCOM),
    c("try", "try", TRLBAR),
    c("cat", "catch", EXTRA),
    c("fina", "finally", TRLBAR),
    c("endt", "endtry", TRLBAR),
    c("th", "throw", EXTRA | NEEDARG),
    c("endf", "endfunction", TRLBAR),
    c("delf", "delfunction", BANG | NEEDARG | EXTRA),
    c("unl", "unlet", BANG | EXTRA | NEEDARG),
    c("lockv", "lockvar", BANG | EXTRA | NEEDARG),
    c("unlo", "unlockvar", BANG | EXTRA | NEEDARG),
    c("ec", "echo", EXTRA | NOTRLCOM),
    c("redi", "redir", BANG | XFILE | NOSPC | EXTRA | TRLBAR),
    c("echon", "echon", EXTRA | NOTRLCOM),
    c("echom", "echomsg", EXTRA | NOTRLCOM),
    c("echoe", "echoerr", EXTRA | NOTRLCOM),
    c("echoh", "echohl", EXTRA | TRLBAR),
    c("exe", "execute", EXTRA | NOTRLCOM),
    c("cal", "call", RANGE | NEEDARG | EXTRA | NOTRLCOM),
    c("defe", "defer", NEEDARG | EXTRA | NOTRLCOM),
    c("so", "source", RANGE | BANG | XFILE | NOSPC | TRLBAR),
    c("if", "if", EXTRA | NOTRLCOM),
    c("elsei", "elseif", EXTRA | NOTRLCOM),
    c("el", "else", TRLBAR),
    c("en", "endif", TRLBAR),
    c("wh", "while", EXTRA | NOTRLCOM),
    c("endw", "endwhile", TRLBAR),
    c("for", "for", EXTRA | NOTRLCOM),
    c("endfo", "endfor", TRLBAR),
    c("brea", "break", TRLBAR),
    c("con", "continue", TRLBAR),
    c("fini", "finish", TRLBAR),
    c("filt", "filter", BANG | NEEDARG | EXTRA | NOTRLCOM),
    // `:s`, `:&`, `:&&`, `:~` have no flag of the kind that matters: `do_sub` finds its own end.
    c("s", "substitute", RANGE | EXTRA | WHOLEFOLD),
    c("&", "&", RANGE | EXTRA | WHOLEFOLD),
    c("&&", "&&", RANGE | EXTRA | WHOLEFOLD),
    c("!", "!", RANGE | BANG | XFILE | EXTRA | WHOLEFOLD),
    c("st", "stop", TRLBAR | BANG),
    c("sus", "suspend", TRLBAR | BANG),
    c("~", "~", RANGE | EXTRA | WHOLEFOLD),
];

/// `find_ex_command`: the first command of Neovim's table the typed `name` is a prefix of.
pub(in crate::editor) fn find_command(name: &str) -> Option<&'static str> {
    if name.is_empty() || name == "def" {
        return None;
    }
    NVIM_COMMANDS.iter().find(|n| n.starts_with(name)).copied()
}

/// Whether `name` is (an abbreviation of) a command modifier, which Neovim also has as a command.
pub(super) fn is_modifier(name: &str) -> bool {
    matches!(
        find_command(name),
        Some(
            "aboveleft"
                | "belowright"
                | "botright"
                | "browse"
                | "confirm"
                | "filter"
                | "hide"
                | "horizontal"
                | "keepalt"
                | "keepjumps"
                | "keepmarks"
                | "keeppatterns"
                | "leftabove"
                | "lockmarks"
                | "noautocmd"
                | "noswapfile"
                | "rightbelow"
                | "sandbox"
                | "silent"
                | "tab"
                | "topleft"
                | "unsilent"
                | "verbose"
                | "vertical"
                | "vim9cmd"
                | "legacy"
        )
    )
}

/// `cmd_exists`: 2 for a command (or modifier) written in full, 1 for an abbreviation, 0 when there is none.
pub(super) fn cmd_exists(name: &str) -> i64 {
    // (name, shortest abbreviation) of `cmdmods`.
    const MODS: &[(&str, usize)] = &[
        ("aboveleft", 3),
        ("belowright", 3),
        ("botright", 2),
        ("browse", 3),
        ("confirm", 4),
        ("filter", 4),
        ("hide", 3),
        ("horizontal", 3),
        ("keepalt", 5),
        ("keepjumps", 5),
        ("keepmarks", 3),
        ("keeppatterns", 5),
        ("leftabove", 5),
        ("lockmarks", 3),
        ("noautocmd", 3),
        ("noswapfile", 3),
        ("rightbelow", 6),
        ("sandbox", 3),
        ("silent", 3),
        ("tab", 3),
        ("topleft", 2),
        ("unsilent", 3),
        ("verbose", 4),
        ("vertical", 4),
        ("vim9cmd", 4),
        ("legacy", 3),
    ];
    for &(m, minlen) in MODS {
        if !name.is_empty() && m.starts_with(name) && name.len() >= minlen {
            return if name.len() == m.len() { 2 } else { 1 };
        }
    }
    // ":2match" and ":3match": the number is skipped.
    let cmd = if name.starts_with(['2', '3']) {
        &name[1..]
    } else {
        name
    };
    let end = cmd
        .find(|c: char| !c.is_ascii_alphabetic())
        .unwrap_or(cmd.len());
    // A command that is not a name: `!`, `&&`, `<`...
    let end = if end == 0 && cmd.starts_with(['!', '#', '&', '*', '<', '=', '>', '@', '~']) {
        if cmd.starts_with("&&") { 2 } else { 1 }
    } else {
        end
    };
    let (word, rest) = cmd.split_at(end);
    if name.starts_with(|c: char| c.is_ascii_digit())
        && word != "match"
        && !"match".starts_with(word)
    {
        return 0;
    }
    if !rest.trim_start_matches([' ', '\t']).is_empty() {
        return 0;
    }
    match lookup(word) {
        Some(d) => {
            let full = find_command(word).unwrap_or(d.long);
            if full == word { 2 } else { 1 }
        }
        None => 0,
    }
}

/// `EX_SBOXOK`: the command is allowed in the sandbox (the commands of `ex_cmds.lua` with the flag).
pub(super) fn sboxok(long: &str) -> bool {
    const SBOXOK: &[&str] = &[
        "ascii",
        "break",
        "call",
        "catch",
        "continue",
        "const",
        "debug",
        "defer",
        "display",
        "echo",
        "echoerr",
        "echohl",
        "echomsg",
        "echon",
        "else",
        "elseif",
        "endif",
        "endfor",
        "endtry",
        "endwhile",
        "eval",
        "execute",
        "finally",
        "finish",
        "fold",
        "foldclose",
        "foldopen",
        "for",
        "function",
        "global",
        "goto",
        "highlight",
        "if",
        "k",
        "let",
        "lockvar",
        "mark",
        "mzscheme",
        "nohlsearch",
        "normal",
        "oldfiles",
        "ownsyntax",
        "print",
        "packadd",
        "packloadall",
        "perl",
        "registers",
        "return",
        "runtime",
        "set",
        "setglobal",
        "setlocal",
        "silent",
        "source",
        "throw",
        "try",
        "unlet",
        "unlockvar",
        "unsilent",
        "verbose",
        "while",
    ];
    SBOXOK.contains(&long)
}

/// `EX_DFLALL`: the default range is the whole file.
pub(super) fn dflall(long: &str) -> bool {
    matches!(
        long,
        "=" | "folddoclosed"
            | "folddoopen"
            | "global"
            | "retab"
            | "sort"
            | "source"
            | "update"
            | "vglobal"
            | "wq"
            | "write"
            | "xit"
    )
}

/// What the numbers before the command count (`addr_type` of `ex_cmds.lua`).
pub(super) fn addr_type(long: &str) -> super::range::AddrType {
    use super::range::AddrType::{Arguments, Buffers, Lines, LoadedBuffers, None, Other, Windows};
    match long {
        "quit" | "close" | "only" | "hide" => Windows,
        "argadd" | "argdelete" | "argedit" | "argument" | "sargument" | "argdo" => Arguments,
        "bufdo" => Buffers,
        "windo" => Windows,
        "tabdo" | "tab" | "tabclose" | "tabedit" | "tabfind" | "tabmove" | "tabnext" | "tabnew"
        | "tabonly" => super::range::AddrType::Tabs,
        "tabprevious" | "tabNext" => super::range::AddrType::TabsRelative,
        "checktime" | "fclose" => Other,
        "all" | "sall" | "ball" | "sball" | "snext" | "sNext" | "sprevious" | "wnext" | "wNext"
        | "wprevious" => Other,
        "tag" | "pop" | "ppop" | "tnext" | "tNext" | "tprevious" | "trewind" | "tfirst"
        | "stag" | "ptag" | "ptnext" | "ptNext" | "ptprevious" | "ptrewind" | "ptfirst"
        | "file" | "find" | "sfind" | "resize" | "wincmd" | "next" | "previous" | "Next"
        | "new" | "vnew" | "split" | "vsplit" | "sview" | "bnext" | "bprevious" | "bNext"
        | "bmodified" | "sbnext" | "sbprevious" | "sbNext" | "sbmodified" | "brewind"
        | "bfirst" | "blast" | "messages" | "goto" | "undo" | "sign" | "sleep" | "cquit"
        | "match" => Other,
        "buffer" | "sbuffer" | "pbuffer" | "bdelete" | "bwipeout" => Buffers,
        "bunload" => LoadedBuffers,
        n if n.ends_with("menu")
            && !n.contains("unmenu")
            && n != "menutranslate"
            && n != "emenu"
            || n.ends_with("noremenu") =>
        {
            Other
        }
        "emenu" => Other,
        "cNext" | "cNfile" | "cabove" | "cafter" | "cbefore" | "cbelow" | "cfirst" | "chistory"
        | "clast" | "cnext" | "cnewer" | "cnfile" | "colder" | "cprevious" | "crewind"
        | "lNext" | "lNfile" | "labove" | "lafter" | "lbefore" | "lbelow" | "lfirst"
        | "lhistory" | "llast" | "lnewer" | "lnext" | "lnfile" | "lolder" | "lprevious"
        | "lrewind" => super::range::AddrType::Unsigned,
        "caddbuffer" | "cbuffer" | "cgetbuffer" | "laddbuffer" | "lbuffer" | "lgetbuffer" => Lines,
        "cc" | "ll" => super::range::AddrType::Quickfix,
        "cdo" | "cfdo" | "ldo" | "lfdo" => super::range::AddrType::QuickfixValid,
        "copen" | "cpfile" | "cwindow" | "grep" | "grepadd" | "lclose" | "lgrep" | "lgrepadd"
        | "lopen" | "lpfile" | "lvimgrep" | "lvimgrepadd" | "lwindow" | "vimgrep"
        | "vimgrepadd" => Other,
        "fold" | "foldopen" | "foldclose" | "folddoopen" | "folddoclosed" | "write" | "wq"
        | "xit" | "append" | "insert" | "change" | "delete" | "yank" | "move" | "t" | "copy"
        | ">" | "<" | "join" | "print" | "put" | "number" | "#" | "list" | "k" | "mark" | "="
        | "normal" | "sort" | "global" | "vglobal" | "read" | "!" | "retab" | "call" | "source"
        | "substitute" | "&" | "&&" | "~" | "diffget" | "diffput" => Lines,
        _ => None,
    }
}

/// `get_wincmd_addr_type`: what the number before `:wincmd` counts depends on its argument.
pub(super) fn wincmd_addr_type(arg: &str) -> super::range::AddrType {
    use super::range::AddrType::{Buffers, None, Other, Windows};
    match arg.chars().next() {
        Some('\x1e' | '^') => Buffers,
        Some('\x11' | 'q' | '\x03' | 'c' | '\x0f' | 'o' | '\x17' | 'w' | 'W' | 'x' | '\x18') => {
            Windows
        }
        Some('\x1a' | 'z' | 'P' | 't' | '\x14' | 'b' | '\x02' | 'p' | '\x10' | '=' | '\r') => None,
        _ => Other,
    }
}

/// `getargcmd`: a `+cmd` at the start of `arg`, and what is left after it: the command (`$` for a bare `+`) with the
/// backslashes before a blank or a backslash taken out.
pub(in crate::editor) fn getargcmd(arg: &str) -> (Option<String>, &str) {
    let Some(r) = arg.strip_prefix('+') else {
        return (None, arg);
    };
    if r.is_empty() || r.starts_with([' ', '\t']) {
        return (Some("$".into()), skipwhite(r));
    }
    let b = r.as_bytes();
    let (mut out, mut i) = (String::new(), 0);
    while i < b.len() && !b[i].is_ascii_whitespace() {
        if b[i] == b'\\' && i + 1 < b.len() {
            i += 1;
        }
        let l = r[i..].chars().next().map_or(1, char::len_utf8);
        out.push_str(&r[i..i + l]);
        i += l;
    }
    (Some(out), skipwhite(&r[i..]))
}

/// `getargopt`: one `++opt` or `++opt=val` at the start of `arg` and what is left; none for one that is not valid. The forced
/// 'fileformat', 'fileencoding', 'binary', `++bad` and `++p` are checked and then not applied.
// shortcut: `++ff`, `++enc`, `++bin`, `++nobin`, `++bad` and `++p` are read and validated but do not change how a file is read or written
pub(super) fn getargopt(arg: &str) -> Result<&str, Option<usize>> {
    let a = &arg[2..];
    let alpha = |s: &str| s.as_bytes().first().is_some_and(u8::is_ascii_alphabetic);
    if a.starts_with("bin") || a.starts_with("nobin") {
        let r = a.strip_prefix("no").unwrap_or(a);
        // `checkforcmd(&arg, "binary", 3)`.
        let i = "binary"
            .bytes()
            .zip(r.bytes())
            .take_while(|(x, y)| x == y)
            .count();
        return if i >= 3 && !r.as_bytes().get(i).is_some_and(u8::is_ascii_alphabetic) {
            Ok(skipwhite(&r[i..]))
        } else {
            Err(None)
        };
    }
    if a.starts_with("edit") && !alpha(&a[4..]) {
        return Ok(skipwhite(&a[4..]));
    }
    if a.starts_with('p') && !alpha(&a[1..]) {
        return Ok(skipwhite(&a[1..]));
    }
    let (kind, r) = if let Some(r) = a.strip_prefix("fileformat") {
        ('f', r)
    } else if let Some(r) = a.strip_prefix("ff") {
        ('f', r)
    } else if let Some(r) = a.strip_prefix("encoding") {
        ('e', r)
    } else if let Some(r) = a.strip_prefix("enc") {
        ('e', r)
    } else if let Some(r) = a.strip_prefix("bad") {
        ('b', r)
    } else {
        return Err(None);
    };
    let v = r.strip_prefix('=').ok_or(None)?;
    let i = v.find(|c: char| c.is_ascii_whitespace()).unwrap_or(v.len());
    let val = &v[..i];
    let ok = match kind {
        'f' => matches!(val, "unix" | "dos" | "mac"),
        'b' => {
            val.eq_ignore_ascii_case("keep")
                || val.eq_ignore_ascii_case("drop")
                || val.chars().count() == 1
        }
        _ => true,
    };
    // The line is cut after the value for the message.
    if ok {
        Ok(skipwhite(&v[i..]))
    } else {
        Err(Some(arg.len() - v.len() + i))
    }
}

/// The commands of the buffer list (`ex_buffer` and its relatives): their `+cmd` runs also when going to the buffer failed.
pub(super) fn is_buffer_cmd(long: &str) -> bool {
    matches!(
        long,
        "buffer"
            | "sbuffer"
            | "bnext"
            | "bprevious"
            | "bNext"
            | "brewind"
            | "bfirst"
            | "blast"
            | "bmodified"
            | "sbnext"
            | "sbprevious"
            | "sbNext"
            | "sbrewind"
            | "sbfirst"
            | "sblast"
            | "sbmodified"
    )
}

/// The command `name` stands for when rim has it.
pub(super) fn lookup(name: &str) -> Option<&'static CmdDef> {
    match find_command(name) {
        Some(long) => CMDS.iter().find(|d| d.long == long),
        // The commands of rim that Neovim does not have (`:stats`, `:compact`).
        None => CMDS.iter().find(|d| {
            !name.is_empty() && !NVIM_COMMANDS.contains(&d.long) && d.long.starts_with(name)
        }),
    }
}

/// The command modifiers in front of a command (`parse_command_modifiers`).
#[derive(Default, Debug)]
pub(in crate::editor) struct Mods {
    pub silent: bool,
    /// `silent!`.
    pub errsilent: bool,
    pub unsilent: bool,
    pub vertical: bool,
    /// `cmod_verbose`: `'verbose'` plus one for this command (`:verbose`, `:3verbose`).
    pub verbose: Option<i64>,
    /// `:hide cmd` (`CMOD_HIDE`): a buffer the command leaves stays loaded.
    pub hide: bool,
    /// `cmod_split`: `WSP_TOP` (`:topleft`), `WSP_BOT` (`:botright`), `WSP_ABOVE` (`:aboveleft`, `:leftabove`), `WSP_BELOW` (`:belowright`, `:rightbelow`).
    pub split: u8,
    /// `cmod_split` as Neovim keeps it, every modifier ORed in (`split` takes the last of two that conflict), for `<mods>`.
    pub split_all: u8,
    /// `:horizontal` (`WSP_HOR`).
    pub horizontal: bool,
    /// `cmod_tab`: the number of `:{N}tab` plus one; `:tab` alone is the current tab page plus one. Set by `do_one_cmd`
    /// from `tab_at`, the text in front of the last `tab`, which `get_address` reads.
    pub tab: Option<i64>,
    pub tab_at: Option<(usize, usize)>,
    /// The modifiers rim parses and does nothing with, which a user command still gets in `<mods>` (`CMOD_*` of `uc_mods`).
    pub browse: bool,
    pub confirm: bool,
    pub keepalt: bool,
    pub keepjumps: bool,
    pub keepmarks: bool,
    pub keeppatterns: bool,
    pub lockmarks: bool,
    pub noswapfile: bool,
    pub noautocmd: bool,
    pub sandbox: bool,
    /// `:filter[!] {pat}`: `cmod_filter_regmatch` and `cmod_filter_force`.
    pub filter: Option<(regex::Regex, bool)>,
    /// `:filter` with a pattern `regex` refuses: the pattern, for the error of `vim_regcomp`.
    pub filter_err: Option<String>,
    /// `cmod_filter_pat` and `cmod_filter_force` as written, for `nvim_parse_cmd()`.
    pub filter_src: String,
    pub filter_force: bool,
}

pub(in crate::editor) const WSP_TOP: u8 = 1;
pub(in crate::editor) const WSP_BOT: u8 = 2;
pub(in crate::editor) const WSP_ABOVE: u8 = 4;
pub(in crate::editor) const WSP_BELOW: u8 = 8;
/// `:vertical`: the commands that split a window split it side by side.
pub(in crate::editor) const WSP_VERT: u8 = 16;
/// `WSP_ROOM`: the split needs room for 'winheight' rows ('winwidth' columns) in the new window, not 'winminheight'.
pub(in crate::editor) const WSP_ROOM: u8 = 32;
/// `WSP_NEWLOC`: the new window does not get the location list of the old one.
pub(in crate::editor) const WSP_NEWLOC: u8 = 64;
/// `WSP_QUICKFIX`: the window of the quickfix list (`make_snapshot(SNAP_QUICKFIX_IDX)`).
pub(in crate::editor) const WSP_QUICKFIX: u8 = 128;

/// `parse_command_modifiers`: what is left of `text` after the modifiers, or where the line goes on
/// when it has no command (`Err`: a comment, an empty command, a newline).
pub(in crate::editor) fn parse_modifiers<'a>(
    text: &'a str,
    o: &crate::editor::options::Options,
) -> Result<(&'a str, Mods), Option<&'a str>> {
    let mut mods = Mods::default();
    parse_modifiers_into(text, &mut mods, o).map(|r| (r, mods))
}

/// `parse_modifiers` that keeps the modifiers it read when no command follows them (`nvim_parse_cmd` of `:aboveleft`).
pub(in crate::editor) fn parse_modifiers_into<'a>(
    text: &'a str,
    mods: &mut Mods,
    o: &crate::editor::options::Options,
) -> Result<&'a str, Option<&'a str>> {
    let mut pos = 0;
    // `checkforcmd`: `cmd` at `at`, at least `len` chars of it, not followed by a letter.
    let check = |at: usize, cmd: &str, len: usize| -> Option<usize> {
        let s = &text[at..];
        let i = cmd
            .bytes()
            .zip(s.bytes())
            .take_while(|(a, b)| a == b)
            .count();
        (i >= len && !s.as_bytes().get(i).is_some_and(u8::is_ascii_alphabetic))
            .then(|| at + i + (s[i..].len() - skipwhite(&s[i..]).len()))
    };
    loop {
        pos += text[pos..].len() - text[pos..].trim_start_matches([' ', '\t', ':']).len();
        let cmd = &text[pos..];
        if cmd.starts_with('"') {
            return Err(cmd.find('\n').map(|i| &cmd[i + 1..]));
        }
        if let Some(rest) = cmd.strip_prefix('\n') {
            return Err(Some(rest));
        }
        if cmd.is_empty() {
            return Err(None);
        }
        let p = pos + (cmd.len() - skip_range(cmd).len());
        let start = pos;
        // Where the text goes on after a modifier (none: the next word is not one).
        let next: Option<usize> = match text[p..].bytes().next() {
            Some(b'a') => check(start, "aboveleft", 3).inspect(|_| {
                mods.split = (mods.split & !WSP_BELOW) | WSP_ABOVE;
                mods.split_all |= WSP_ABOVE;
            }),
            Some(b'b') => check(start, "belowright", 3)
                .inspect(|_| {
                    mods.split = (mods.split & !WSP_ABOVE) | WSP_BELOW;
                    mods.split_all |= WSP_BELOW;
                })
                .or_else(|| check(start, "browse", 3).inspect(|_| mods.browse = true))
                .or_else(|| {
                    check(start, "botright", 2).inspect(|_| {
                        mods.split = (mods.split & !WSP_TOP) | WSP_BOT;
                        mods.split_all |= WSP_BOT;
                    })
                }),
            Some(b'c') => check(start, "confirm", 4).inspect(|_| mods.confirm = true),
            Some(b'k') => check(start, "keepmarks", 3)
                .inspect(|_| mods.keepmarks = true)
                .or_else(|| check(start, "keepalt", 5).inspect(|_| mods.keepalt = true))
                .or_else(|| check(start, "keeppatterns", 5).inspect(|_| mods.keeppatterns = true))
                .or_else(|| check(start, "keepjumps", 5).inspect(|_| mods.keepjumps = true)),
            Some(b'f') => match check(p, "filter", 4) {
                Some(n) => match filter_pat(text, n) {
                    Ok((q, pat, force, cut)) => {
                        match regex::Regex::new(&crate::editor::search::vim_classes(
                            &pat, false, false, o,
                        )) {
                            Ok(re) => {
                                mods.filter_src = pat;
                                mods.filter_force = force;
                                mods.filter = Some((re, force));
                                Some(q)
                            }
                            Err(_) => {
                                mods.filter_src.clone_from(&pat);
                                mods.filter_force = force;
                                mods.filter_err = Some(pat);
                                return Ok(&text[pos..cut]);
                            }
                        }
                    }
                    // A pattern that was read is cut off where it ends: the command is the text up to there.
                    Err(Some(cut)) => return Ok(&text[pos..cut]),
                    Err(None) => None,
                },
                None => None,
            },
            Some(b'h') => check(start, "horizontal", 3)
                .inspect(|_| mods.horizontal = true)
                .or_else(|| {
                    if p == start {
                        let n = check(p, "hide", 3)
                            .filter(|&n| !ends_excmd(text.as_bytes().get(n).copied()))?;
                        mods.hide = true;
                        Some(n)
                    } else {
                        None
                    }
                }),
            Some(b'l') => check(start, "lockmarks", 3)
                .inspect(|_| mods.lockmarks = true)
                .or_else(|| {
                    check(start, "leftabove", 5).inspect(|_| {
                        mods.split = (mods.split & !WSP_BELOW) | WSP_ABOVE;
                        mods.split_all |= WSP_ABOVE;
                    })
                }),
            Some(b'n') => check(start, "noautocmd", 3)
                .inspect(|_| mods.noautocmd = true)
                .or_else(|| check(start, "noswapfile", 3).inspect(|_| mods.noswapfile = true)),
            Some(b'r') => check(start, "rightbelow", 6).inspect(|_| {
                mods.split = (mods.split & !WSP_ABOVE) | WSP_BELOW;
                mods.split_all |= WSP_BELOW;
            }),
            Some(b's') => check(start, "sandbox", 3)
                .inspect(|_| mods.sandbox = true)
                .or_else(|| {
                    let n = check(start, "silent", 3)?;
                    mods.silent = true;
                    // `silent!`: the `!` follows the word without a blank.
                    if text[n..].starts_with('!') && !text[..n].ends_with([' ', '\t']) {
                        mods.errsilent = true;
                        return Some(
                            n + 1 + (text[n + 1..].len() - skipwhite(&text[n + 1..]).len()),
                        );
                    }
                    Some(n)
                }),
            // `:{count}tab`: the count is where the modifier starts, in front of the word (`tab2argument` is `:2argument` in a new tab page).
            Some(b't') => check(p, "tab", 3)
                .inspect(|_| mods.tab_at = Some((start, p)))
                .or_else(|| {
                    check(start, "topleft", 2).inspect(|_| {
                        mods.split = (mods.split & !WSP_BOT) | WSP_TOP;
                        mods.split_all |= WSP_TOP;
                    })
                }),
            Some(b'u') => check(start, "unsilent", 3).inspect(|_| mods.unsilent = true),
            // The level of `:verbose` is `cmod_verbose`; rim has no 'verbose' messages.
            Some(b'v') => check(start, "vertical", 4)
                .inspect(|_| {
                    mods.vertical = true;
                    mods.split |= WSP_VERT;
                })
                .or_else(|| {
                    let n = check(p, "verbose", 4)?;
                    // `:{count}verbose`: the count is where the modifier starts, in front of the word.
                    let digits = text[start..].bytes().take_while(u8::is_ascii_digit).count();
                    mods.verbose = Some(if digits > 0 {
                        text[start..start + digits].parse::<i64>().unwrap_or(0) + 1
                    } else {
                        2
                    });
                    Some(n)
                }),
            _ => None,
        };
        match next {
            Some(n) => pos = n,
            None => return Ok(&text[pos..]),
        }
    }
}

/// The pattern of `:filter[!] {pat} cmd` from `n` (after `filter` and its blanks): where the command starts, the
/// pattern, the `!` and where the pattern ends. `Err`: no modifier, with the end of the text when `skip_vimgrep_pat` has put a NUL in it.
fn filter_pat(text: &str, n: usize) -> Result<(usize, String, bool, usize), Option<usize>> {
    let b = text.as_bytes();
    let mut p = n;
    if ends_excmd(b.get(p).copied()) {
        return Err(None);
    }
    let force = b[p] == b'!';
    if force {
        p += 1;
        p += text[p..].len() - skipwhite(&text[p..]).len();
        if ends_excmd(b.get(p).copied()) {
            return Err(None);
        }
    }
    // `skip_vimgrep_pat`: a word up to a blank (`vim_isIDc` with the default 'isident'), or a delimited pattern
    // and the flags `g`, `j`, `f`.
    let (pat, cut, q) = if b[p].is_ascii_alphanumeric() || b[p] == b'_' || b[p] >= 192 {
        let e = p + text[p..].find([' ', '\t']).unwrap_or(text.len() - p);
        (&text[p..e], e, (e + 1).min(text.len()))
    } else {
        let e = skip_regexp(text, p + 1, b[p]);
        if b.get(e) != Some(&b[p]) {
            return Err(None);
        }
        let q = e
            + 1
            + text[e + 1..]
                .bytes()
                .take_while(|c| matches!(c, b'g' | b'j' | b'f'))
                .count();
        (&text[p + 1..e], e, q)
    };
    if q >= text.len() {
        return Err((cut < text.len()).then_some(cut));
    }
    Ok((q, pat.to_string(), force, cut))
}

/// `skip_range`: the text after the range at the start of `cmd`.
pub(in crate::editor) fn skip_range(cmd: &str) -> &str {
    let b = cmd.as_bytes();
    let mut i = 0;
    while i < b.len() && b" \t0123456789.$%'/?-+,;\\".contains(&b[i]) {
        if b[i] == b'\\' {
            if matches!(b.get(i + 1), Some(b'?' | b'/' | b'&')) {
                i += 1;
            } else {
                break;
            }
        } else if b[i] == b'\'' {
            i += 1;
        } else if b[i] == b'/' || b[i] == b'?' {
            let delim = b[i];
            i += 1;
            while i < b.len() && b[i] != delim {
                if b[i] == b'\\' && i + 1 < b.len() {
                    i += 1;
                }
                i += 1;
            }
        }
        if i < b.len() {
            i += 1;
        }
    }
    let mut rest = &cmd[i.min(cmd.len())..];
    rest = rest.trim_start_matches([' ', '\t', ':']);
    if let Some(r) = rest.strip_prefix('*') {
        rest = skipwhite(r);
    }
    rest
}

// ---- characters and text ----------------------------------------------------------------------

fn is_white(b: u8) -> bool {
    b == b' ' || b == b'\t'
}

/// `skipwhite`.
pub(super) fn skipwhite(s: &str) -> &str {
    s.trim_start_matches([' ', '\t'])
}

/// `ends_excmd`: nothing, `|`, a comment or a newline.
pub(super) fn ends_excmd(c: Option<u8>) -> bool {
    matches!(c, None | Some(b'|' | b'"' | b'\n'))
}

/// `check_nextcmd`: what follows when `s` (after blanks) starts with `|` or a newline.
pub(in crate::editor) fn check_nextcmd(s: &str) -> Option<&str> {
    let t = skipwhite(s);
    t.strip_prefix(['|', '\n'])
}

/// `find_nextcmd`: what follows the first `|` or newline.
fn find_nextcmd(s: &str) -> Option<&str> {
    s.find(['|', '\n']).map(|i| &s[i + 1..])
}

/// The next char boundary after `i` (`MB_PTR_ADV`).
fn adv(s: &str, i: usize) -> usize {
    i + s[i..].chars().next().map_or(1, char::len_utf8)
}

/// `del_trailing_spaces`: blanks at the end go, unless escaped; the first char stays.
fn del_trailing_spaces(v: &mut Vec<u8>) {
    while v.len() > 1
        && is_white(v[v.len() - 1])
        && v[v.len() - 2] != b'\\'
        && v[v.len() - 2] != 0x16
    {
        v.pop();
    }
}

/// `separate_nextcmd`: for a `TRLBAR` command, the argument cut at the first `|`, comment or newline
/// not escaped by a backslash (which goes), `Ctrl-V` handled, trailing blanks removed; and what
/// follows the `|`.
pub(super) fn separate_nextcmd(arg: &str, argt: u32, long: &str) -> (String, Option<String>) {
    let mut v: Vec<u8> = arg.as_bytes().to_vec();
    let mut next = None;
    // `skip_grep_pat`: a `|` or `"` in the pattern of `:vimgrep` is part of it.
    let mut p = if matches!(long, "vimgrep" | "vimgrepadd" | "lvimgrep" | "lvimgrepadd") {
        crate::editor::quickfix::skip_grep_pat(arg)
    } else {
        0
    };
    while p < v.len() {
        let c = v[p];
        if c == 0x16 {
            if argt & (CTRLV | XFILE) != 0 {
                p += 1;
            } else {
                v.remove(p);
            }
            if p >= v.len() {
                break;
            }
        } else if (c == b'"'
            && argt & NOTRLCOM == 0
            && !(long == "@" && p == 0)
            && !(long == "redir" && p == 1 && v[0] == b'@'))
            || (c == b'|' && !matches!(long, "append" | "change" | "insert"))
            || c == b'\n'
        {
            // No `b` in 'cpoptions' (the default): a backslash in front takes the char literally.
            if p > 0 && v[p - 1] == b'\\' {
                v.remove(p - 1);
                p -= 1;
            } else {
                next = check_nextcmd(&String::from_utf8_lossy(&v[p..])).map(str::to_string);
                v.truncate(p);
                break;
            }
        }
        p += 1;
    }
    if argt & NOTRLCOM == 0 {
        del_trailing_spaces(&mut v);
    }
    (String::from_utf8_lossy(&v).into_owned(), next)
}

/// `one_letter_cmd` for `:k`: it can be followed directly by any character (`:ka`), but `:kee[pmarks]` is another command.
pub(in crate::editor) fn one_letter_k(t: &str) -> bool {
    let b = t.as_bytes();
    b.first() == Some(&b'k') && (b.get(1) != Some(&b'e') || b.get(2) != Some(&b'e'))
}

/// `find_ex_command`: `:dl`, `:dell`, `:delp`... are `:delete` with the `l` or `p` flag. The flag is the last letter of `name`.
pub(in crate::editor) fn delete_flag(name: &str) -> Option<u8> {
    let (head, last) = name.split_at(name.len().checked_sub(1)?);
    if head.is_empty()
        || !name.starts_with('d')
        || !"delete".starts_with(head)
        || !matches!(last, "l" | "p")
    {
        return None;
    }
    Some(if last == "l" {
        EXFLAG_LIST
    } else {
        EXFLAG_PRINT
    })
}

/// `one_letter_cmd` for `:s`: it can be followed directly by `c`, `g`, `i`, `I` or `r` (the flags), but `:sre[wind]`,
/// `:scr[iptnames]`, `:scs[cope]`, `:sim[alt]`, `:sig[ns]` and `:sil[ent]` are other commands.
pub(in crate::editor) fn one_letter_s(t: &str) -> bool {
    let b = t.as_bytes();
    let g = |i: usize| b.get(i).copied().unwrap_or(0);
    g(0) == b's'
        && ((g(1) == b'c'
            && (g(2) == 0
                || (g(2) != b's'
                    && g(2) != b'r'
                    && (g(3) == 0 || (g(3) != b'i' && g(4) != b'p')))))
            || g(1) == b'g'
            || (g(1) == b'i' && g(2) != b'm' && g(2) != b'l' && g(2) != b'g')
            || g(1) == b'I'
            || (g(1) == b'r' && g(2) != b'e'))
}

/// What `do_one_cmd` reads before the arguments of a command: `parse_register`, `parse_count`, `get_flags`.
#[derive(Clone, Debug, Default)]
pub(in crate::editor) struct Prefix {
    /// The expression after `:put =` (`set_expr_line`): the rest of the line.
    pub expr: Option<String>,
    /// `eap->regname`.
    pub reg: Option<char>,
    /// The count (`parse_count`), always positive here.
    pub count: Option<usize>,
    /// `eap->flags`: a bit of `EXFLAG_*`.
    pub flags: u8,
}

pub(in crate::editor) const EXFLAG_LIST: u8 = 1;
pub(in crate::editor) const EXFLAG_NR: u8 = 2;
pub(in crate::editor) const EXFLAG_PRINT: u8 = 4;

/// The register, the count and the `l`/`p`/`#` flags the command takes, and what is left of `arg`.
pub(in crate::editor) fn parse_prefix(
    argt: u32,
    arg: &str,
    reading: bool,
) -> Result<(Prefix, &str), &'static str> {
    let mut p = Prefix::default();
    let mut a = arg;
    let first = a.as_bytes().first().copied();
    if argt & REGSTR != 0
        && first.is_some()
        && !(argt & COUNT != 0 && first.is_some_and(|b| b.is_ascii_digit()))
    {
        // `valid_yank_reg(.., writing)`: the commands with a register write to it.
        let c = a.chars().next().unwrap_or('\0');
        // `:put` reads the register: `valid_yank_reg(.., false)` also takes `/`, `#`, `.`, `%`, `:` and `=` (`#` is read-only since 0.13).
        if c.is_ascii_alphanumeric() || "\"-_*+".contains(c) || (reading && "/#.%:=".contains(c)) {
            p.reg = Some(c);
            a = &a[c.len_utf8()..];
            // `=`: the rest of the line is the expression, as it is.
            if c == '=' && !a.is_empty() {
                p.expr = Some(a.to_string());
                a = "";
            }
            a = skipwhite(a);
        }
    }
    if argt & COUNT != 0 && a.as_bytes().first().is_some_and(u8::is_ascii_digit) {
        let digits = a.bytes().take_while(u8::is_ascii_digit).count();
        // A buffer command takes a number as its count only when nothing else follows it.
        let alone = a.as_bytes().get(digits).is_none_or(|&b| is_white(b));
        if argt & BUFNAME == 0 || alone {
            let n: i64 = a[..digits].parse().unwrap_or(i64::MAX);
            a = skipwhite(&a[digits..]);
            if n <= 0 && argt & ZEROR == 0 {
                return Err("E939: Positive count required");
            }
            p.count = Some(n as usize);
        }
    }
    if argt & FLAGS != 0 {
        while let Some(c) = a.chars().next().filter(|c| matches!(c, 'l' | 'p' | '#')) {
            p.flags |= match c {
                'l' => EXFLAG_LIST,
                'p' => EXFLAG_PRINT,
                _ => EXFLAG_NR,
            };
            a = skipwhite(&a[1..]);
        }
    }
    Ok((p, a))
}

// ---- names of variables: eval.c `find_name_end`, eval/vars.c `skip_var_list` -------------------

fn isnamec(b: u8) -> bool {
    b.is_ascii_alphanumeric() || b == b'_' || b == b':' || b == b'#'
}

fn isnamec1(b: u8) -> bool {
    b.is_ascii_alphabetic() || b == b'_'
}

fn isdictc(b: Option<u8>) -> bool {
    b.is_some_and(|b| b.is_ascii_alphanumeric() || b == b'_')
}

pub(super) const FNE_INCL_BR: u32 = 1;
pub(super) const FNE_CHECK_START: u32 = 2;

/// `find_name_end`: the end of the variable name at the start of `arg`, `[...]` and `.key`
/// included with `FNE_INCL_BR`.
pub(super) fn find_name_end(arg: &str, flags: u32) -> usize {
    let b = arg.as_bytes();
    if flags & FNE_CHECK_START != 0 && b.first().is_none_or(|&c| !isnamec1(c) && c != b'{') {
        return 0;
    }
    let (mut mb_nest, mut br_nest) = (0i32, 0i32);
    let mut p = 0;
    while p < b.len()
        && (isnamec(b[p])
            || b[p] == b'{'
            || (flags & FNE_INCL_BR != 0
                && (b[p] == b'[' || (b[p] == b'.' && isdictc(b.get(p + 1).copied()))))
            || mb_nest != 0
            || br_nest != 0)
    {
        if b[p] == b'\'' {
            p += 1;
            while p < b.len() && b[p] != b'\'' {
                p = adv(arg, p);
            }
            if p >= b.len() {
                break;
            }
        } else if b[p] == b'"' {
            p += 1;
            while p < b.len() && b[p] != b'"' {
                if b[p] == b'\\' && p + 1 < b.len() {
                    p += 1;
                }
                p = adv(arg, p);
            }
            if p >= b.len() {
                break;
            }
        } else if br_nest == 0 && mb_nest == 0 && b[p] == b':' {
            let len = p;
            if (len > 1 && b[p - 1] != b'}') || (len == 1 && !b"abglstvw".contains(&b[0])) {
                break;
            }
        }
        if mb_nest == 0 {
            if b[p] == b'[' {
                br_nest += 1;
            } else if b[p] == b']' {
                br_nest -= 1;
            }
        }
        if br_nest == 0 {
            if b[p] == b'{' {
                mb_nest += 1;
            } else if b[p] == b'}' {
                mb_nest -= 1;
            }
        }
        p = adv(arg, p);
    }
    p
}

/// `skip_var_one`.
fn skip_var_one(arg: &str) -> usize {
    let b = arg.as_bytes();
    if b.first() == Some(&b'@') && b.len() > 1 {
        return 2.min(arg.len());
    }
    let skip = usize::from(matches!(b.first(), Some(b'$' | b'&')));
    skip + find_name_end(&arg[skip..], FNE_INCL_BR | FNE_CHECK_START)
}

/// `skip_var_list`: the end of `name` or `[a, b; rest]`; none for an invalid list.
pub(super) fn skip_var_list(arg: &str) -> Result<usize, String> {
    skip_var_list_n(arg).map(|(end, ..)| end)
}

/// `skip_var_list` with what it counts: the end, the number of variables of a list and whether a `;` was in it.
pub(super) fn skip_var_list_n(arg: &str) -> Result<(usize, usize, bool), String> {
    if !arg.starts_with('[') {
        return Ok((skip_var_one(arg), 0, false));
    }
    let bad = |p: usize| format!("E475: Invalid argument: {}", &arg[p..]);
    let mut p = 0;
    let mut semicolon = false;
    let mut count = 0;
    loop {
        p += 1;
        p += arg[p..].len() - skipwhite(&arg[p..]).len();
        let s = p + skip_var_one(&arg[p..]);
        if s == p {
            return Err(bad(p));
        }
        count += 1;
        p = s + (arg[s..].len() - skipwhite(&arg[s..]).len());
        match arg.as_bytes().get(p) {
            Some(b']') => return Ok((p + 1, count, semicolon)),
            Some(b';') => {
                if semicolon {
                    return Err("E452: Double ; in list of variables".into());
                }
                semicolon = true;
            }
            Some(b',') => {}
            _ => return Err(bad(p)),
        }
    }
}

// ---- regexps: regexp.c `skip_regexp_ex`, `skip_anyof` -----------------------------------------

/// `get_char_class` and friends: after the `[` at `p`, a `[:name:]`, `[=x=]` or `[.x.]` is
/// skipped whole.
fn skip_class(s: &str, p: usize) -> usize {
    const NAMES: &[&str] = &[
        "alnum",
        "alpha",
        "backspace",
        "blank",
        "cntrl",
        "digit",
        "escape",
        "fname",
        "graph",
        "ident",
        "keyword",
        "lower",
        "print",
        "punct",
        "return",
        "space",
        "tab",
        "upper",
        "xdigit",
    ];
    let b = s.as_bytes();
    if b.get(p + 1) == Some(&b':')
        && b.get(p + 2..p + 5)
            .is_some_and(|x| x.iter().all(u8::is_ascii_lowercase))
    {
        for n in NAMES {
            if s[p + 2..].starts_with(n) && s[p + 2 + n.len()..].starts_with(":]") {
                return p + n.len() + 4;
            }
        }
    }
    for d in *b"=." {
        if b.get(p + 1) == Some(&d) && p + 2 < b.len() {
            let l = s[p + 2..].chars().next().map_or(1, char::len_utf8);
            if b.get(p + l + 2) == Some(&d) && b.get(p + l + 3) == Some(&b']') {
                return p + l + 4;
            }
        }
    }
    p
}

/// `skip_anyof`: the `]` closing the collection that starts after the `[` (`p` is after it).
fn skip_anyof(s: &str, mut p: usize) -> usize {
    let b = s.as_bytes();
    if b.get(p) == Some(&b'^') {
        p += 1;
    }
    if matches!(b.get(p), Some(b']' | b'-')) {
        p += 1;
    }
    while p < b.len() && b[p] != b']' {
        let l = s[p..].chars().next().map_or(1, char::len_utf8);
        if l > 1 {
            p += l;
        } else if b[p] == b'-' {
            p += 1;
            if p < b.len() && b[p] != b']' {
                p = adv(s, p);
            }
        } else if b[p] == b'\\'
            && b.get(p + 1)
                .is_some_and(|c| b"]^-n\\".contains(c) || b"nrtebdoxuU".contains(c))
        {
            p += 2;
        } else if b[p] == b'[' {
            let q = skip_class(s, p);
            // Not a class name: the `[` is a char like another.
            p = if q == p { p + 1 } else { q };
        } else {
            p += 1;
        }
    }
    p
}

/// `skip_regexp_ex` with 'magic': the end of the pattern in `s` from `start`, at the delimiter
/// `dirc` (or the end of `s`).
pub(in crate::editor) fn skip_regexp(s: &str, start: usize, dirc: u8) -> usize {
    skip_regexp_magic(s, start, dirc, true)
}

/// `skip_regexp_ex` with the 'magic' the pattern starts with (tags files: without).
pub(in crate::editor) fn skip_regexp_magic(
    s: &str,
    start: usize,
    dirc: u8,
    magic_on: bool,
) -> usize {
    #[derive(PartialEq, PartialOrd)]
    enum Magic {
        None,
        Off,
        On,
        All,
    }
    let mut magic = if magic_on { Magic::On } else { Magic::Off };
    let b = s.as_bytes();
    let mut p = start;
    while p < b.len() {
        if b[p] == dirc {
            break;
        }
        if (b[p] == b'[' && magic >= Magic::On)
            || (b[p] == b'\\' && b.get(p + 1) == Some(&b'[') && magic <= Magic::Off)
        {
            let q = p + if b[p] == b'[' { 1 } else { 2 };
            p = skip_anyof(s, q);
            if p >= b.len() {
                break;
            }
        } else if b[p] == b'\\' && p + 1 < b.len() {
            p += 1;
            if b[p] == b'v' {
                magic = Magic::All;
            } else if b[p] == b'V' {
                magic = Magic::None;
            }
        }
        p = adv(s, p);
    }
    p
}

/// `skip_substitute`: the end of the replacement, after its delimiter (if there is one).
fn skip_substitute(s: &str, start: usize, delim: u8) -> usize {
    let b = s.as_bytes();
    let mut p = start;
    while p < b.len() {
        if b[p] == delim {
            return p + 1;
        }
        if b[p] == b'\\' && p + 1 < b.len() {
            p += 1;
        }
        p = adv(s, p);
    }
    p
}

// ---- commands that find their own end ---------------------------------------------------------

/// What a command takes of its argument and what follows. `None` as the rest: the line goes on
/// no further (a comment, or no `|`).
pub(super) type End = (String, Option<String>);

/// An argument taken whole, without a next command.
fn whole(arg: &str) -> End {
    (arg.to_string(), None)
}

/// An argument cut at byte `end`, `next` being what check_nextcmd finds from `end`.
fn cut(arg: &str, end: usize) -> End {
    (
        arg[..end].to_string(),
        check_nextcmd(&arg[end..]).map(str::to_string),
    )
}

/// `eval0` as `ex_call`, `ex_if`, `ex_let`… use it: where the expression at the start of `s`
/// stops. On a failure the command reports the error when it runs; `eval0` still leaves
/// `eap->nextcmd`: what `check_nextcmd` finds where it stopped, unless that starts with `|`.
fn expr_end(e: &mut Editor, s: &str) -> Result<usize, Option<String>> {
    let (res, p) = e.eval0_ev(s, false);
    match res {
        Ok(_) => Ok(p),
        Err(_) => Err(check_nextcmd(&s[p..])
            .filter(|n| !n.starts_with('|'))
            .map(str::to_string)),
    }
}

/// What follows `=<<` of a `:let` that starts a here document.
pub(super) fn heredoc_arg(arg: &str) -> Option<&str> {
    let argend = skip_var_list(arg).ok()?;
    skipwhite(&arg[argend..]).strip_prefix("=<<")
}

/// `ex_let`: a variable list and `=`, or the names to show.
fn let_end(e: &mut Editor, arg: &str) -> End {
    let Ok(argend) = skip_var_list(arg) else {
        return whole(arg);
    };
    let expr = skipwhite(&arg[argend..]);
    let off = arg.len() - expr.len();
    let concat = expr.starts_with("..=");
    let has_assign = expr.starts_with('=')
        || (expr.len() > 1
            && b"+-*/%.".contains(&expr.as_bytes()[0])
            && expr.as_bytes()[1] == b'=');
    if !has_assign && !concat {
        if arg.starts_with('[') {
            return whole(arg);
        }
        // `list_arg_vars`: names to show, until the command ends.
        let mut p = 0;
        while !ends_excmd(arg.as_bytes().get(p).copied()) {
            let e = p + find_name_end(&arg[p..], FNE_INCL_BR | FNE_CHECK_START);
            let after = e + (arg[e..].len() - skipwhite(&arg[e..]).len());
            if !arg.as_bytes().get(e).copied().is_some_and(is_white)
                && !ends_excmd(arg.as_bytes().get(e).copied())
            {
                return whole(arg);
            }
            p = after;
        }
        return cut(arg, p);
    }
    if expr.starts_with("=<<") {
        // The text lines of a heredoc come with the line-reading commands (`:function`, `:append`).
        return whole(arg);
    }
    let op = if expr.starts_with('=') {
        1
    } else if expr.starts_with("..") {
        3
    } else {
        2
    };
    let rhs_start = off + op;
    let rhs = skipwhite(&arg[rhs_start..]);
    let rhs_off = arg.len() - rhs.len();
    match expr_end(e, rhs) {
        Ok(end) => cut(arg, rhs_off + end),
        Err(next) => (arg.to_string(), next),
    }
}

/// `ex_unletlock`: names separated by blanks.
fn unlet_end(arg: &str) -> End {
    let mut p = 0;
    loop {
        let b = arg.as_bytes();
        let name_end = if b.get(p) == Some(&b'$') {
            let e = p
                + 1
                + arg[p + 1..]
                    .find(|c: char| !(c.is_ascii_alphanumeric() || c == '_'))
                    .unwrap_or(arg.len() - p - 1);
            if e == p + 1 {
                return whole(arg);
            }
            e
        } else {
            let e = p + find_name_end(&arg[p..], FNE_INCL_BR | FNE_CHECK_START);
            if e == p {
                return whole(arg);
            }
            e
        };
        if !b.get(name_end).copied().is_some_and(is_white) && !ends_excmd(b.get(name_end).copied())
        {
            return whole(arg);
        }
        p = name_end + (arg[name_end..].len() - skipwhite(&arg[name_end..]).len());
        if ends_excmd(b.get(p).copied()) {
            return cut(arg, p);
        }
    }
}

/// `ex_echo` and `ex_execute`: expressions up to a `|`; a `"` starts the next string. It stops
/// where an expression fails, and `check_nextcmd` looks for the next command from there.
fn echo_end(e: &mut Editor, arg: &str) -> End {
    let mut p = 0;
    while !matches!(arg.as_bytes().get(p), None | Some(b'|' | b'\n')) {
        if e.skip_expr(arg, &mut p).is_err() {
            return (
                arg.to_string(),
                check_nextcmd(&arg[p..]).map(str::to_string),
            );
        }
        p = skipwhite_at(arg, p);
    }
    cut(arg, p)
}

fn skipwhite_at(s: &str, p: usize) -> usize {
    p + (s[p..].len() - skipwhite(&s[p..]).len())
}

/// `ex_for`: `{var} in {expr}`.
fn for_end(e: &mut Editor, arg: &str) -> End {
    let Ok(varend) = skip_var_list(arg) else {
        return whole(arg);
    };
    let rest = skipwhite(&arg[varend..]);
    let b = rest.as_bytes();
    if b.first() != Some(&b'i') || b.get(1) != Some(&b'n') || !(b.len() == 2 || is_white(b[2])) {
        return whole(arg);
    }
    let expr = skipwhite(&rest[2..]);
    let off = arg.len() - expr.len();
    match expr_end(e, expr) {
        Ok(end) => cut(arg, off + end),
        Err(next) => (arg.to_string(), next),
    }
}

/// `do_sub`: `/pat/rep/flags count` and what follows; with no pattern, the flags and count of the
/// previous substitute.
fn sub_end(long: &str, arg: &str, magic: bool) -> End {
    let b = arg.as_bytes();
    let mut p = 0;
    // `:s` takes a pattern unless the arg starts with a flag, a digit, `|` or `"`.
    let pattern = long == "substitute"
        && !b.is_empty()
        && !is_white(b[0])
        && !b"0123456789cegriIp|\"".contains(&b[0]);
    if pattern {
        let delim = b[0];
        if delim.is_ascii_alphanumeric() || delim == b'"' || delim == b'|' {
            return whole(arg);
        }
        if delim == b'\\' {
            // `\/`, `\?`, `\&`: an empty pattern, the delimiter is the next char.
            if !b.get(1).is_some_and(|c| b"/?&".contains(c)) {
                return whole(arg);
            }
            p = 2;
        } else {
            p = skip_regexp_magic(arg, 1, delim, magic);
            if b.get(p) == Some(&delim) {
                p += 1;
            }
        }
        p = skip_substitute(arg, p, delim);
    }
    // `sub_parse_flags`: `&` keeps the flags, then any of `gcnerp#liI`.
    if b.get(p) == Some(&b'&') {
        p += 1;
    }
    while b.get(p).is_some_and(|c| b"gcnerp#liI".contains(c)) {
        p += 1;
    }
    p += arg[p..].len() - skipwhite(&arg[p..]).len();
    while b.get(p).is_some_and(u8::is_ascii_digit) {
        p += 1;
    }
    p += arg[p..].len() - skipwhite(&arg[p..]).len();
    if p < b.len() && b[p] != b'"' {
        return match check_nextcmd(&arg[p..]) {
            Some(n) => (arg[..p].to_string(), Some(n.to_string())),
            None => whole(arg),
        };
    }
    (arg[..p].to_string(), None)
}

/// `ex_sort`: flags and a pattern, up to the command's end.
fn sort_end(arg: &str) -> End {
    let b = arg.as_bytes();
    let mut p = 0;
    let mut have_pattern = false;
    while p < b.len() {
        let c = b[p];
        if !(is_white(c) || b"ilrnfboxu".contains(&c)) {
            if c == b'"' {
                return (arg[..p].to_string(), None);
            }
            if let Some(n) = check_nextcmd(&arg[p..]) {
                return (arg[..p].to_string(), Some(n.to_string()));
            }
            if c.is_ascii_alphabetic() || have_pattern {
                return whole(arg);
            }
            let s = skip_regexp(arg, p + 1, c);
            if s >= b.len() {
                return whole(arg);
            }
            have_pattern = true;
            p = s;
        }
        p += 1;
    }
    whole(arg)
}

/// What the commands that find their own end take of `arg` (after the name and the blanks), and
/// what follows them. `None` when `long` is not one of them.
pub(super) fn own_end(e: &mut Editor, long: &str, arg: &str) -> Option<End> {
    Some(match long {
        "let" | "const" => let_end(e, arg),
        "function" | "delfunction" | "catch" => whole(arg),
        "return" => match arg.as_bytes().first() {
            None | Some(b'|' | b'\n') => cut(arg, 0),
            _ => match expr_end(e, arg) {
                Ok(end) => cut(arg, end),
                Err(next) => (arg.to_string(), next),
            },
        },
        "unlet" | "lockvar" | "unlockvar" => unlet_end(arg),
        "echo" | "echon" | "echomsg" | "echoerr" | "execute" => echo_end(e, arg),
        "call" | "if" | "elseif" | "while" | "throw" | "cexpr" | "cgetexpr" | "caddexpr"
        | "lexpr" | "lgetexpr" | "laddexpr" => match expr_end(e, arg) {
            Ok(end) => cut(arg, end),
            Err(next) => (arg.to_string(), next),
        },
        "for" => for_end(e, arg),
        "substitute" | "&" | "&&" | "~" => sub_end(long, arg, e.buf.opts.magic),
        "sort" => sort_end(arg),
        // `ex_match`: the pattern may hold a `|`; `find_nextcmd` after it.
        "match" => {
            let end = super::hlfuncs::match_arg_end(arg);
            match find_nextcmd(&arg[end..]) {
                Some(n) => (
                    arg[..arg.len() - n.len() - 1].to_string(),
                    Some(n.to_string()),
                ),
                None => whole(arg),
            }
        }
        // `ex_syntax` hands its argument to a subcommand; the ones rim has end at a `|`.
        "syntax" => match find_nextcmd(arg) {
            Some(n) => (
                arg[..arg.len() - n.len() - 1].to_string(),
                Some(n.to_string()),
            ),
            None => whole(arg),
        },
        "=" => match check_nextcmd(arg) {
            Some(n) => (String::new(), Some(n.to_string())),
            None => whole(arg),
        },
        "normal" | "vertical" => whole(arg),
        // `ex_wincmd`: one character (two after `g`), then a `|` may follow; anything else is an error of the command.
        "wincmd" => {
            let n = if arg.starts_with(['g', '\x07']) { 2 } else { 1 };
            let end = arg.char_indices().nth(n).map_or(arg.len(), |(i, _)| i);
            match check_nextcmd(&arg[end..]) {
                Some(next) => (arg[..end].to_string(), Some(next.to_string())),
                None => whole(arg),
            }
        }
        "global" | "vglobal" => {
            // Only a newline ends them (and a backslash in front of it does not).
            let mut v: Vec<u8> = arg.as_bytes().to_vec();
            let mut i = 0;
            while i < v.len() {
                if v[i] == b'\\' && v.get(i + 1) == Some(&b'\n') {
                    v.remove(i);
                } else if v[i] == b'\n' {
                    let next = String::from_utf8_lossy(&v[i + 1..]).into_owned();
                    v.truncate(i);
                    return Some((String::from_utf8_lossy(&v).into_owned(), Some(next)));
                }
                i += 1;
            }
            (String::from_utf8_lossy(&v).into_owned(), None)
        }
        _ => return None,
    })
}

/// `skip_cmd`: commands that do nothing inside an inactive `:if`/`:while`. The others (the block
/// commands, and the ones that handle `|` themselves) still run to find their end and keep the
/// nesting right.
pub(super) fn skipped_when_inactive(long: &str) -> bool {
    !matches!(
        long,
        "while" | "endwhile" | "for" | "endfor" | "if" | "elseif" | "else" | "endif" | "call" | "defer" | "echo" | "echoerr" | "echomsg" | "echon" | "execute" | "let" | "const" | "unlet" | "lockvar" | "unlockvar" | "function" | "delfunction" | "return" | "try" | "catch" | "finally" | "endtry" | "throw" | "substitute" | "&" | "&&" | "~" | "syntax" | "match" | "vertical"
            // They read a block of lines (9.2.1159).
            | "append" | "change" | "insert"
    )
}
