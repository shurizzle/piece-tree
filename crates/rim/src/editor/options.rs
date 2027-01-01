//! `:set` options.

use std::borrow::Cow;

use super::fold::FoldOpts;
use super::highlight::Env;

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Background {
    Dark,
    Light,
}

/// The Funcref of an option that names a function: the value is what is compared and shown, not this.
#[derive(Clone, Default)]
pub(super) struct OptCb(pub Option<super::script::Value>);

/// The string options that are global-local as 'path': the buffer's own value is in a `local_*` field, empty when it has none.
pub(super) const GLOBAL_LOCAL: [&str; 16] = [
    "diffanchors",
    "path",
    "completeopt",
    "dictionary",
    "thesaurus",
    "thesaurusfunc",
    "findfunc",
    "tags",
    "tagcase",
    "errorformat",
    "grepformat",
    "grepprg",
    "makeprg",
    "makeencoding",
    "equalprg",
    "keywordprg",
];

impl Options {
    /// `bt_quickfix`: the buffer shows a quickfix or location list.
    pub(super) fn bt_quickfix(&self) -> bool {
        self.buftype == "quickfix"
    }

    /// The value and the buffer's own value (`local_*`) of the global-local option `name` (of `GLOBAL_LOCAL`).
    pub(super) fn gl_pair(&mut self, name: &str) -> Option<(&mut String, &mut String)> {
        Some(match name {
            "diffanchors" => (&mut self.diffanchors, &mut self.local_diffanchors),
            "path" => (&mut self.path, &mut self.local_path),
            "completeopt" => (&mut self.completeopt, &mut self.local_completeopt),
            "dictionary" => (&mut self.dictionary, &mut self.local_dictionary),
            "thesaurus" => (&mut self.thesaurus, &mut self.local_thesaurus),
            "thesaurusfunc" => (&mut self.thesaurusfunc, &mut self.local_thesaurusfunc),
            "findfunc" => (&mut self.findfunc, &mut self.local_findfunc),
            "tags" => (&mut self.tags, &mut self.local_tags),
            "tagcase" => (&mut self.tagcase, &mut self.local_tagcase),
            "errorformat" => (&mut self.errorformat, &mut self.local_errorformat),
            "grepformat" => (&mut self.grepformat, &mut self.local_grepformat),
            "grepprg" => (&mut self.grepprg, &mut self.local_grepprg),
            "makeprg" => (&mut self.makeprg, &mut self.local_makeprg),
            "makeencoding" => (&mut self.makeencoding, &mut self.local_makeencoding),
            "equalprg" => (&mut self.equalprg, &mut self.local_equalprg),
            "keywordprg" => (&mut self.keywordprg, &mut self.local_keywordprg),
            _ => return None,
        })
    }

    /// The buffer's own value of the global-local option `name`.
    pub(super) fn gl_local(&self, name: &str) -> Option<&str> {
        Some(match name {
            "diffanchors" => &self.local_diffanchors,
            "path" => &self.local_path,
            "completeopt" => &self.local_completeopt,
            "dictionary" => &self.local_dictionary,
            "thesaurus" => &self.local_thesaurus,
            "thesaurusfunc" => &self.local_thesaurusfunc,
            "findfunc" => &self.local_findfunc,
            "tags" => &self.local_tags,
            "tagcase" => &self.local_tagcase,
            "errorformat" => &self.local_errorformat,
            "grepformat" => &self.local_grepformat,
            "grepprg" => &self.local_grepprg,
            "makeprg" => &self.local_makeprg,
            "makeencoding" => &self.local_makeencoding,
            "equalprg" => &self.local_equalprg,
            "keywordprg" => &self.local_keywordprg,
            _ => return None,
        })
    }

    /// The local values of the global-local options in place of their values (what `:setlocal` lists).
    pub(super) fn gl_show_local(&mut self) {
        for n in GLOBAL_LOCAL {
            if let Some((v, l)) = self.gl_pair(n) {
                *v = l.clone();
            }
        }
    }
}

impl PartialEq for OptCb {
    fn eq(&self, _: &Self) -> bool {
        true
    }
}

impl Eq for OptCb {}

impl std::fmt::Debug for OptCb {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str(if self.0.is_some() {
            "OptCb(Some)"
        } else {
            "OptCb(None)"
        })
    }
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub(super) struct Options {
    pub number: bool,
    pub relativenumber: bool,
    pub numberwidth: usize,
    pub cursorline: bool,
    /// `'cursorcolumn'`: the screen column of the cursor is `CursorColumn`; `'colorcolumn'`: the columns of the list are `ColorColumn`
    /// (numbers, or `+N`/`-N` from 'textwidth': `check_colorcolumn`).
    pub cursorcolumn: bool,
    pub colorcolumn: String,
    /// `'winfixheight'` and `'winfixwidth'`: the window keeps its height or width when the others are laid out.
    pub winfixheight: bool,
    /// `'winfixbuf'`: the window keeps its buffer (`E1513`, `check_can_set_curbuf_forceit`).
    pub winfixbuf: bool,
    /// `'winpinned'`: `:only` and `:fclose` leave the window open (`close_others`, `win_float_remove`).
    pub winpinned: bool,
    pub winfixwidth: bool,
    /// `'previewwindow'`: the preview window (one at most, `E590`); it stays with the window, as 'winfixheight' does.
    pub previewwindow: bool,
    /// Another window is the preview window: setting 'previewwindow' here fails (`did_set_previewwindow`). Filled by `opts_in`.
    pub pvw_elsewhere: bool,
    /// The global 'listchars' and 'fillchars', then the local ones of the other windows of every tab page in
    /// `FOR_ALL_TAB_WINDOWS` order, those with neither set left out (`check_chars_options`). Filled by `opts_in`.
    pub other_chars: Vec<(String, String)>,
    /// `'rightleft'`: the window is drawn from its right edge; `'rightleftcmd'` (`search`) does that to the command line of `/` and `?`.
    pub rightleft: bool,
    pub rightleftcmd: String,
    /// `'linebreak'`: a long line wraps at a char of 'breakat'; `'breakindent'`: the rows after the first are indented as the line is,
    /// `'breakindentopt'` says how (`shift:`, `min:`, `sbr`, `list:`, `column:`).
    pub linebreak: bool,
    pub breakindent: bool,
    pub breakindentopt: String,
    /// `'conceallevel'` (0 to 3) and `'concealcursor'` (`n`, `v`, `i`, `c`): how concealed text is shown and in which modes the cursor line is concealed too.
    pub conceallevel: usize,
    pub concealcursor: String,
    /// `'cursorlineopt'`: what 'cursorline' highlights (`line`, `screenline`, `number`, `both`; `culopt_flags` reads it).
    pub cursorlineopt: String,
    /// `'winhighlight'`: `{hl-from}:{hl-to}` pairs, the groups the window draws with another group (an empty `{hl-to}` clears it).
    pub winhighlight: String,
    /// `parse_winhl_opt` invalidated the items of the window's namespace (`hl_valid++`) and then refused the value: the value stays and
    /// changes nothing until one is taken.
    pub winhl_dead: bool,
    /// `'arabic'`: Arabic as a second language (right to left, shaping, the keymap `arabic`).
    pub arabic: bool,
    /// 'arabicshape', 'termbidi' and 'delcombine' (global).
    pub arabicshape: bool,
    pub termbidi: bool,
    pub delcombine: bool,
    /// 'breakat' (global): the ASCII chars 'linebreak' may wrap at.
    pub breakat: String,
    /// Long lines continue on the next screen rows instead of scrolling sideways.
    pub wrap: bool,
    /// Tab display width, and the width Tab inserts.
    pub tabstop: usize,
    /// `'vartabstop'` as it was set (`b_p_vts`: `0` stays `0`), and the stops it holds (`b_p_vts_array`: its last value
    /// repeats; empty: every `tabstop`).
    pub vartabstop: String,
    pub vts_array: Vec<usize>,
    /// `'isfname'` (global): the chars a file name is made of.
    pub isfname: String,
    /// `'isident'` (global): the chars of an identifier (`\i` of a pattern).
    pub isident: String,
    /// `'shell'` and `'suffixes'` (global).
    pub shell: String,
    /// `'runtimepath'`: the directories `:colorscheme` looks in, before the runtime directory of rim.
    pub runtimepath: String,
    /// `'verbosefile'`: where the messages are written too.
    pub verbosefile: String,
    pub suffixes: String,
    /// `'path'`: the directories `findfile()` and `finddir()` search. Global-local as 'statusline': the global value in
    /// `Editor.global_opts`, in `buf.opts` the one the buffer sees (`opts_in`); `local_path` is the buffer's own, empty when
    /// it has none.
    pub path: String,
    pub local_path: String,
    /// `'completeopt'` (global-local as 'path'): the global value in `Editor.global_opts`, in `buf.opts` the one the buffer sees
    /// (`opts_in`); `local_completeopt` is the buffer's own, empty when it has none.
    pub completeopt: String,
    pub local_completeopt: String,
    /// `'dictionary'`, `'thesaurus'` and `'thesaurusfunc'` (global-local as 'path'): the files of Ctrl+X Ctrl+K and Ctrl+X Ctrl+T and the
    /// function of Ctrl+X Ctrl+T; `local_*` the buffer's own. `tsrfu_cb`: the Funcref of the value (`tsrfu_cb` of `global_opts`, the
    /// buffer's `b_tsrfu_cb` here).
    pub dictionary: String,
    pub local_dictionary: String,
    pub thesaurus: String,
    pub local_thesaurus: String,
    pub thesaurusfunc: String,
    pub local_thesaurusfunc: String,
    pub tsrfu_cb: OptCb,
    /// `'findfunc'` (global-local as 'path'): the function `:find` asks for the files; `ffu_cb` its Funcref as `tsrfu_cb`.
    pub findfunc: String,
    pub local_findfunc: String,
    pub ffu_cb: OptCb,
    /// `'tags'` and `'tagcase'` (global-local as 'path'): the tags files and how a tag name matches its case.
    pub tags: String,
    pub local_tags: String,
    pub tagcase: String,
    pub local_tagcase: String,
    /// The options of the quickfix commands: 'errorformat', 'grepformat', 'grepprg', 'makeprg', 'makeencoding' are global-local as
    /// 'path'; 'makeef', 'errorfile', 'shellpipe', 'shellredir', 'shellquote', 'quickfixtextfunc' and 'chistory' global.
    pub errorformat: String,
    pub local_errorformat: String,
    pub grepformat: String,
    pub local_grepformat: String,
    pub grepprg: String,
    pub local_grepprg: String,
    pub makeprg: String,
    pub local_makeprg: String,
    pub makeencoding: String,
    pub local_makeencoding: String,
    pub makeef: String,
    pub errorfile: String,
    pub shellpipe: String,
    pub shellredir: String,
    pub shellquote: String,
    pub quickfixtextfunc: String,
    /// 'operatorfunc' (global): the function `g@` calls; its Funcref is `Editor::opfunc_cb`.
    pub operatorfunc: String,
    pub chistory: i64,
    /// `'tagbsearch'`, `'taglength'`, `'tagrelative'`, `'tagstack'`, `'showfulltag'` (global).
    pub tagbsearch: bool,
    pub taglength: i64,
    pub tagrelative: bool,
    pub tagstack: bool,
    pub showfulltag: bool,
    /// `'fileignorecase'`, `'cdhome'`, `'casemap'`, `'maxfuncdepth'`, `'maxcombine'`, `'regexpengine'`, `'helpheight'` (global).
    pub fileignorecase: bool,
    pub cdhome: bool,
    pub casemap: String,
    /// 'splitkeep': `cursor`, `screen` or `topline` (global; `win_fix_scroll` in `windows.rs`).
    pub splitkeep: String,
    pub maxfuncdepth: i64,
    pub maxcombine: i64,
    pub regexpengine: i64,
    // shortcut: 'helpheight' is only checked and stored (rim has no help windows, so no `did_set_helpheight` and no height for
    // `:help`), give it its behavior when rim has `:help`.
    pub helpheight: i64,
    /// `'errorbells'` (global): an error message beeps too (`emsg_multiline`: `beep_flush`).
    pub errorbells: bool,
    /// `'mousetime'` (global): the most milliseconds between the clicks of a double click.
    pub mousetime: i64,
    // `'writedelay'` only delays the drawing of 'redrawdebug', which rim does not have; `'maxmempattern'` limits the memory of the
    // backtracking engine of Vim regexps, and rim's patterns are Rust regexes (no `E363`). Both are checked and kept.
    pub writedelay: i64,
    pub maxmempattern: i64,
    /// `'emoji'`, `'ambiwidth'` (global): the cells of emoji and of the chars of ambiguous width (`utf_char2cells`, `graphemes.rs`).
    pub emoji: bool,
    pub ambiwidth: String,
    /// `'paste'` (global); `paste_set`: it was set, `did_set_paste` runs in `Editor::share_global`.
    pub paste: bool,
    pub paste_set: bool,
    /// What 'paste' saved of this buffer (`b_p_*_nopaste`; of the global values in the global options: `p_*_nopaste`).
    pub nopaste: Nopaste,
    /// `'synmaxcol'` (buffer): only `:syntax` reads it, which rim does not have (highlighting is tree-sitter).
    pub synmaxcol: i64,
    /// Where `flag` puts the value of a hidden flag (`HIDDEN`), its default each time it is asked for.
    hidden_flag: bool,
    /// `'tagfunc'` (buffer): the function that finds the tags; `tfu_cb` its Funcref (`b_tfu_cb`) as `cfu_cb`.
    pub tagfunc: String,
    pub tfu_cb: OptCb,
    /// `'complete'` (buffer, with a global value as 'tabstop'): where Ctrl-N and Ctrl-P look for matches.
    pub complete: String,
    /// `'infercase'` (buffer): a match takes the case of what was typed.
    pub infercase: bool,
    /// `'follow'` (buffer): multicursor follow-mode; rim has no multicursor, the value is only kept.
    // shortcut: 'follow' is stored but does nothing, give it its behavior (`did_set_follow`, mcursor.c) when rim has multicursor
    pub follow: bool,
    /// `'suffixesadd'` (buffer): the suffixes tried on a name `findfile()` does not find.
    pub suffixesadd: String,
    /// `'iskeyword'` (buffer, with a global value as 'tabstop'): the chars a word is made of, and its table (`b_chartab`).
    pub iskeyword: String,
    pub kw: super::wordclass::Chartab,
    /// `'splitbelow'` and `'splitright'` (global): where a new window goes, and which neighbour a closed one gives its room to.
    pub splitbelow: bool,
    pub splitright: bool,
    /// `'hidden'` (global): a buffer that leaves its last window stays loaded.
    pub hidden: bool,
    /// `'autowrite'`, `'autowriteall'` (global): a changed buffer is written before the commands that leave it (`autowrite`).
    pub autowrite: bool,
    pub autowriteall: bool,
    /// `'write'` (global): writing a file is allowed (`E142`).
    pub write: bool,
    /// `'confirm'` (global): a changed buffer that would be abandoned asks what to do (`dialog_changed`).
    pub confirm: bool,
    /// `'writeany'` (global): a file is written over without `!` (`check_overwrite`, `E140`).
    pub writeany: bool,
    /// `'modelineexpr'` (global): a modeline may set the options that are expressions (`kOptFlagMLE`).
    pub modelineexpr: bool,
    /// `'includeexpr'` (buffer): the expression that turns the name `gf` takes (`v:fname`) into a file name.
    pub includeexpr: String,
    /// `kOptFlagInsecure` of 'includeexpr': it was set from a modeline or in the sandbox, so it is evaluated in the sandbox.
    pub includeexpr_insecure: bool,
    /// `'formatexpr'` (buffer): the expression `gq` uses, or empty for internal formatting.
    pub formatexpr: String,
    pub formatexpr_insecure: bool,
    /// `'formatprg'` (buffer/global): the external filter of `gq`.
    pub formatprg: String,
    /// `'equalprg'` (global-local as 'path'): the external filter of `=`.
    pub equalprg: String,
    pub local_equalprg: String,
    /// `'keywordprg'` (global-local as 'path'): what `K` runs (`nv_ident`).
    pub keywordprg: String,
    pub local_keywordprg: String,
    /// `'autochdir'` (global): the directory follows the current buffer's file (`do_autochdir` in `ex.rs`).
    pub autochdir: bool,
    /// `'lazyredraw'` (global): no redraw while keys that were not typed are executed (`redrawing`).
    // shortcut: kept only, rim never draws in the middle of a macro or a mapping, upgrade by drawing from `redrawing()` points
    pub lazyredraw: bool,
    /// `'ttyfast'` (global): the terminal is asked for its colors at startup (`_core/defaults.lua`; off with `NVIM_NOTTYFAST`).
    pub ttyfast: bool,
    /// `'debug'` (global): `msg`, `throw`, `beep` (`emsg_not_now`, `emsg_multiline`, `vim_beep`).
    pub debug: String,
    /// `'mousemoveevent'` (global): the terminal reports the pointer without a button, `<MouseMove>`.
    pub mousemoveevent: bool,
    /// `'indentexpr'` (buffer): the expression `=` and `cindent`-less indenting use; `v:lnum` is the line.
    pub indentexpr: String,
    /// `kOptFlagInsecure` of 'indentexpr'.
    pub indentexpr_insecure: bool,
    /// `'indentkeys'` (buffer): the keys that reindent a line in Insert mode.
    pub indentkeys: String,
    /// `'autoindent'` (buffer): a new line starts with the indent of the line it comes from.
    pub autoindent: bool,
    /// `'smartindent'`, `'copyindent'`, `'preserveindent'` (buffer): `do_si`, the indent of `open_line` copied from the line
    /// above, `set_indent` keeping the existing indent.
    pub smartindent: bool,
    pub copyindent: bool,
    pub preserveindent: bool,
    /// `'cindent'`, `'cinkeys'`, `'cinoptions'`, `'cinwords'`, `'cinscopedecls'` (buffer): the C indenting options.
    pub cindent: bool,
    pub cinkeys: String,
    pub cinoptions: String,
    pub cinwords: String,
    pub cinscopedecls: String,
    /// `'smarttab'` (global): Tab and Backspace in an indent work by `shiftwidth`.
    pub smarttab: bool,
    /// 'startofline' (global): `G`, `gg`, `dd` and the like go to the first non-blank, not the column the cursor wanted.
    pub startofline: bool,
    /// `'softtabstop'`: Tab and Backspace in Insert mode move by this many columns (0: off, negative: `shiftwidth`).
    pub softtabstop: i64,
    /// `'textwidth'`: the width the text is formatted to, 0 for none (rim reads it for 'colorcolumn'; it formats nothing yet).
    pub textwidth: i64,
    /// `'wrapmargin'`: the columns from the right edge where typing wraps when 'textwidth' is 0.
    pub wrapmargin: i64,
    /// `'undolevels'`: how many undo steps are kept (-1: none).
    pub undolevels: i64,
    /// `'undoreload'` (global): a reload of a buffer with up to this many lines is saved for undo (-1: always).
    pub undoreload: i64,
    /// `'modified'`: scratch fields between `Editor::ff_in` and `Editor::ff_out`: `Buffer::modified` (`b_changed`, which `:set`
    /// and `!` work on), whether `'fileformat'` differs from when the file was read (shown as modified too), and whether
    /// the option was set.
    pub modified: bool,
    /// `'buflisted'` (buffer): the buffer is in the list (`Buffer::listed`: set by `opts_in`, read back by `ff_out`).
    pub buflisted: bool,
    pub ff_changed: bool,
    pub modified_set: bool,
    /// What `&modified` reads (`bufIsChanged`: a `nofile` buffer is never changed), the raw flag being `modified`.
    pub dirty: bool,
    /// `'varsofttabstop'` as it was set, and its stops (as `vartabstop`).
    pub varsofttabstop: String,
    pub vsts_array: Vec<usize>,
    /// The options an assignment named since `Editor::opts_in` (long names): `Editor::win_out` writes the global value of the
    /// window options among them only.
    pub touched: Vec<&'static str>,
    /// The first of the two messages a bad value of an option gives (`tabstop_set` says what is wrong, then `:set` names the
    /// argument): the caller shows it before the error that is returned.
    pub first_error: Option<String>,
    /// The highlight groups a value names, in the order `syn_check_group` makes them while the value is checked ('winhighlight',
    /// 'guicursor'): the editor makes them when the option is set (`Editor::share_global`).
    pub new_groups: Vec<String>,
    /// The cursor line and the line count of the current window and buffer while an option is set (`.` and `$` of the addresses of
    /// 'diffanchors'); 1 and 1 when nothing filled them.
    pub addr_lines: (i64, i64),
    /// Tab and `>`/`<` insert spaces rather than tabs; `:retab` writes spaces.
    pub expandtab: bool,
    /// Width of one `>`/`<` shift; 0 means `tabstop`.
    pub shiftwidth: usize,
    /// Tabs show as `>` and spaces, line ends as `$`.
    pub list: bool,
    /// 'smoothscroll': scroll by screen lines in a window that wraps.
    pub smoothscroll: bool,
    /// 'scrollbind', 'cursorbind': the window scrolls and moves its cursor with the others that have them (`check_scrollbind`,
    /// `do_check_cursorbind`).
    pub scrollbind: bool,
    pub cursorbind: bool,
    /// 'diff' (window): the window takes part in diff mode (`w_p_diff`).
    pub diff: bool,
    /// Searches ignore case; with `smartcase`, only while the pattern has no uppercase letter.
    pub ignorecase: bool,
    pub smartcase: bool,
    /// Matches of the last search are highlighted; incsearch: the pattern being typed is.
    pub hlsearch: bool,
    pub incsearch: bool,
    /// 'wrapscan': a search goes on at the other end of the text.
    pub wrapscan: bool,
    /// `'gdefault'`, `'joinspaces'`, `'tildeop'`, `'shiftround'`, `'magic'` (global).
    pub gdefault: bool,
    pub joinspaces: bool,
    pub tildeop: bool,
    pub shiftround: bool,
    pub magic: bool,
    /// Lines kept above and below the cursor when scrolling.
    pub scrolloff: usize,
    /// `'scrolloffpad'`: with 'scrolloff', the cursor can stay in the middle at the end of the file (`use_scrolloffpad`).
    pub scrolloffpad: usize,
    /// `'sidescrolloff'`, `'sidescroll'`, `'scrolljump'`, `'window'`; `scroll` and `win_height` are the scratch of the window's `'scroll'` and height.
    pub sidescrolloff: usize,
    pub sidescroll: usize,
    pub scrolljump: isize,
    pub window: usize,
    pub window_set: bool,
    pub scroll: usize,
    pub win_height: usize,
    pub term_rows: usize,
    /// `'lines'` and `'columns'`: the size of the screen (what was set, then what `screen_resize` made of it); `min_rows` is the fewest
    /// rows the windows and the command line need (`min_rows_for_all_tabpages`), looked up before each `:set`.
    pub lines: usize,
    pub columns: usize,
    pub min_rows: usize,
    /// Changes of more lines than this are reported (`'report'`).
    pub report: usize,
    /// The most matches `searchcount()` counts (`'maxsearchcount'`, 1 to 9999).
    pub maxsearchcount: usize,
    /// The entries each command-line history keeps (`'history'`, 0 to 10000).
    pub history: usize,
    /// `'verbose'`: more messages (`:verbose` sets it for one command).
    pub verbose: i64,
    /// Selects the built-in highlight groups (`:highlight`).
    pub background: Background,
    /// Colors come from the `gui*` keys of `:highlight` (truecolor), falling back to the `cterm*` ones.
    pub termguicolors: bool,
    /// Pieces above which the idle compaction runs (`Editor::idle`); 0 disables it.
    pub compactat: usize,
    /// Kind of file, detected from the name when the buffer opens; empty when unknown.
    /// Kind of file, detected from the name when the buffer opens; empty when unknown.
    pub filetype: String,
    /// 'commentstring': the comment marks `foldtext()` removes (`%s` stands for the text).
    pub commentstring: String,
    /// 'completefunc' and 'omnifunc': the functions of Ctrl+X Ctrl+U and Ctrl+X Ctrl+O, and what their value is as a Funcref (`b_cfu_cb`,
    /// `b_ofu_cb`: `option_set_callback_func` of the value, by `Editor::did_set_compl_funcs`).
    pub completefunc: String,
    pub omnifunc: String,
    pub cfu_cb: OptCb,
    pub ofu_cb: OptCb,
    /// The Funcrefs of the items `F{func}` of 'complete', one for each item (`b_p_cpt_cb`, made by `Editor::set_cpt_callbacks`).
    pub cpt_cbs: Vec<OptCb>,
    /// 'comments': the strings that start a comment line (`get_leader_len`).
    pub comments: String,
    /// 'formatoptions': how `J`, `gq` and typing treat comments (`has_format_option`).
    pub formatoptions: String,
    /// 'quoteescape': the chars that escape a quote for `i"`, `a'` (`find_next_quote`).
    pub quoteescape: String,
    /// 'formatlistpat': the pattern of the header of a list item (`flp.rs`), which `breakindentopt=list:N` looks at.
    pub formatlistpat: String,
    /// Windows get a status row: never (0), only with several windows (1), always (2).
    pub laststatus: i64,
    /// 'showtabline', 'tabpagemax', 'tabline', 'tabclose' (global; `tabpage.rs`).
    pub showtabline: i64,
    pub tabpagemax: i64,
    pub tabline: String,
    pub tabclose: String,
    /// The message row shows the mode (`-- INSERT --`) and the pending keys.
    pub showmode: bool,
    /// 'showmatch' and 'matchtime' (tenths of a second): a typed closing bracket briefly shows its match (`showmatch()`).
    pub showmatch: bool,
    /// 'autocomplete' (global-local: `local_autocomplete` is the buffer's own, none when it has none): a menu of matches as one
    /// types; 'autocompletedelay' and 'autocompletetimeout' (ms), 'completetimeout' (ms, 0: none) for the sources of 'complete'.
    pub autocomplete: bool,
    pub local_autocomplete: Option<bool>,
    /// 'autoread' (global-local as 'autocomplete'): a file changed outside the editor is read again when the buffer has no changes
    /// (`timestamp.rs`).
    pub autoread: bool,
    pub local_autoread: Option<bool>,
    pub autocompletedelay: i64,
    pub autocompletetimeout: i64,
    pub completetimeout: i64,
    /// 'belloff' (which beeps stay quiet) and 'visualbell'.
    pub belloff: String,
    /// 'backspace': what Backspace may delete in Insert mode (`indent`, `eol`, `start`, `nostop`).
    pub backspace: String,
    /// 'mousemodel': what the right button does (`extend`, `popup`, `popup_setpos`).
    pub mousemodel: String,
    /// 'selectmode' (global): what starts Select mode instead of Visual (`mouse`, `key`, `cmd`).
    pub selectmode: String,
    /// 'keymodel' (global): `startsel` and `stopsel` (shortcut: kept and listed, the shifted cursor keys do not start a selection).
    pub keymodel: String,
    pub visualbell: bool,
    /// 'selection' (global): how far a Visual selection reaches.
    pub selection: Selection,
    pub matchtime: i64,
    /// 'matchpairs' (local to the buffer): `x:y` pairs, comma separated.
    pub matchpairs: String,
    /// 'nrformats' (local to the buffer): the number formats `Ctrl+A` and `Ctrl+X` know.
    pub nrformats: String,
    /// 'keymap' (local to the buffer): the keymap whose `:lmap`s the buffer has.
    pub keymap: String,
    pub showcmd: bool,
    /// 'ruler' and 'rulerformat' (`ru_wid` is the width a leading `%99(` of the format gives, 0 without), 'showcmdloc': where the
    /// pending keys are shown (`last`, `statusline`, `tabline`).
    pub ruler: bool,
    pub rulerformat: String,
    pub ru_wid: usize,
    pub showcmdloc: String,
    /// 'busy' (buffer-local): above 0 the default 'statusline' shows a busy mark.
    pub busy: i64,
    /// 'statusline': the global value in `Editor.global_opts`; in the scratch of `buf.opts` the one the window sees, as 'fillchars'.
    pub statusline: String,
    pub local_statusline: String,
    /// 'winbar' (global-local as 'statusline'): the global value here, the window's own in `WinOpts::winbar`.
    pub winbar: String,
    pub local_winbar: String,
    /// `messagesopt`: a message of several rows waits for a key (`hit-enter`) or is dropped at the
    /// next one (`wait:N`, whose delay is not honored); lines of `:messages` history kept.
    pub msg_hit_enter: bool,
    pub msg_wait: Option<usize>,
    pub msg_history: usize,
    /// `shortmess`: flags that shorten messages (`T`: cut the middle of a long one, `t`: the start of a file message).
    pub shortmess: String,
    /// 'cpoptions' (`CPO_VIM` by default).
    pub cpoptions: String,
    /// `'modifiable'`: the text can be changed (`E21` otherwise).
    pub modifiable: bool,
    /// `'readonly'`: writing the file needs `!` (`E45`); a change warns once (`W10`).
    pub readonly: bool,
    /// `'bufhidden'`: what happens when the buffer is no longer in a window: `hide`, `unload`, `delete`, `wipe`, or the default.
    pub bufhidden: String,
    /// 'buftype': `nofile`, `nowrite`, `acwrite`, `prompt`, `help`, `quickfix` or empty (`terminal` is refused: rim has none).
    pub buftype: String,
    /// 'messagesopt' as it was set; `msg_hit_enter`, `msg_wait` and `msg_history` are what it says.
    pub mopt: String,
    /// 'guicursor' (global) as it was set, and the cursor shape it gives each mode (`cursor.rs`).
    pub guicursor: String,
    pub cursor_shapes: super::cursor::Shapes,
    /// Output taller than the screen waits in a pager (`-- More --`) instead of showing its last rows.
    pub more: bool,
    /// Rows of the command-line window (`cmdwinheight`), and of the preview window of 'inccommand' `split`.
    pub cmdwinheight: usize,
    /// `'previewheight'`: the rows of a preview window (`:pedit`), at most those of the info of a completion match (`p_pvh`).
    pub previewheight: i64,
    /// `inccommand`: the live preview of `:s` (`nosplit`, `split`, or none).
    pub inccommand: String,
    /// `redrawtime`: milliseconds the 'inccommand' preview may take (past it 'inccommand' is emptied), and the searches of 'hlsearch'
    /// and of the window matches in one redraw (past it they stop; a search of 'hlsearch' that ran past it turns it off).
    pub redrawtime: usize,
    /// Rows of the command line (`cmdheight`); a window layout that does not fill the screen makes it taller.
    pub cmdheight: usize,
    /// Command-line completion: show a menu, what each press of `wildchar` does, the menu style and
    /// matching (`pum`, `fuzzy`), file names that never match, the key that completes.
    pub wildmenu: bool,
    pub wildmode: String,
    pub wildoptions: String,
    /// `'jumpoptions'` (global): `clean` is the one that is read (`:bdelete`); `stack` and `view` are kept as set.
    pub jumpoptions: String,
    /// `'switchbuf'` (global): `useopen` and `usetab` make `:sbuffer` and `Ctrl+W f` go to a window that has the buffer.
    pub switchbuf: String,
    /// `'scrollopt'` (global): how 'scrollbind' windows follow: `ver`, `hor`, `jump`.
    pub scrollopt: String,
    /// 'diffopt' (global): what diff mode shows and how it compares (`diffopt_changed`), and 'diffexpr' (global): the expression
    /// that makes the diff file instead of the internal diff.
    pub diffopt: String,
    pub diffexpr: String,
    /// 'patchexpr' (global): the expression `:diffpatch` makes the patched file with (`eval_patch`).
    pub patchexpr: String,
    /// 'diffanchors' (global-local as 'path'): the addresses of the lines a diff is cut at with `anchor` in 'diffopt'
    /// (`parse_diffanchors`).
    pub diffanchors: String,
    pub local_diffanchors: String,
    /// `'viewdir'` and `'viewoptions'` (global): where `:mkview` writes and what it saves.
    pub viewdir: String,
    /// `'undodir'` (global): where the undo files are (`undofile()`; rim writes none).
    pub undodir: String,
    /// `'directory'` (global): where the swap files are (`swapfilelist()`; rim writes none).
    pub directory: String,
    /// `'shada'` (global): what ShaDa keeps.
    pub shada: String,
    /// `'shadafile'` (global): overrides the ShaDa file name; empty uses 'shada', `NONE` disables it.
    pub shadafile: String,
    pub viewoptions: String,
    /// 'sessionoptions' (global): what `:mksession` saves.
    pub sessionoptions: String,
    pub wildignore: String,
    pub wildignorecase: bool,
    /// 'cdpath': the directories `:cd` looks for a relative name in (global).
    pub cdpath: String,
    /// `'eventignore'`: the events whose autocommands do not run (`check_ei`).
    pub eventignore: String,
    /// `'timeout'`, `'ttimeout'`: a mapping that is only started waits for the rest of its keys for `timeoutlen` ms (`ttimeoutlen` is how long a lone `ESC` waits to be the start of a key).
    pub timeout: bool,
    pub ttimeout: bool,
    pub timeoutlen: i64,
    pub ttimeoutlen: i64,
    /// `'maxmapdepth'`: how many mappings a key makes before `E223`.
    pub maxmapdepth: i64,
    /// `'updatetime'`: how many ms without a key before `CursorHold` and `CursorHoldI`.
    pub updatetime: i64,
    /// `'updatecount'`: characters typed before the swap files are written (0: no swap file is created).
    pub updatecount: i64,
    /// `'swapfile'`: writes a swap file for the buffer.
    pub swapfile: bool,
    /// `'iminsert'`, `'imsearch'`: whether `:lmap` mappings are used in Insert mode and on the command line (1; 0 not; -1 for search: as 'iminsert').
    pub iminsert: i64,
    pub imsearch: i64,
    pub wildchar: i64,
    pub wildcharm: i64,
    /// Rows of the popup menu at most (0: as many as fit) and its least width.
    pub pumheight: i64,
    pub pumwidth: i64,
    /// `'pummaxwidth'`, `'pumblend'`, `'pumborder'` and `'completeitemalign'` (the order of the parts of an item, as `cia_flags`: 0 is
    /// the default one).
    pub pummaxwidth: i64,
    pub pumblend: i64,
    pub pumborder: String,
    pub completeitemalign: String,
    pub cia_flags: u32,
    /// Key on the command line that opens the command-line window (empty: none).
    pub cedit: String,
    /// Windows: every split or close evens the sizes out (`equalalways`); the least rows and columns
    /// the current window gets (`winheight`, `winwidth`) and the other ones keep (`winminheight`, `winminwidth`).
    /// Mouse: the modes it works in (`n`ormal, `v`isual, `i`nsert, `c`ommand line, hit-`r`eturn, `a`ll)
    /// and the lines and columns the wheel scrolls (`ver:N,hor:N`).
    pub mouse: String,
    pub mousescroll: String,
    /// 'eadirection': `both`, `ver` or `hor`.
    pub eadirection: String,
    /// 'whichwrap': the keys that cross a line boundary (`b`, `s`, `h`, `l`, `<`, `>`, `[`, `]`, `~`).
    pub whichwrap: String,
    pub equalalways: bool,
    pub winheight: usize,
    pub winminheight: usize,
    pub winwidth: usize,
    pub winminwidth: usize,
    /// Modelines (`vim: set ts=2:`) of a file are obeyed, in its first and last `modelines` lines.
    pub modeline: bool,
    pub modelines: i64,
    /// `fileformat`: `unix`, `dos` or `mac`. The line ending itself lives in the `Document`; this holds the
    /// value between `Editor::ff_in` and `Editor::ff_out`, which keep the two the same around every use of an option.
    pub fileformat: String,
    /// `'endofline'`: the file read ended with a line break, and a write gives one back.
    pub endofline: bool,
    /// `'fixendofline'`: a write adds the last line break even when `'endofline'` is off.
    pub fixendofline: bool,
    /// `'binary'`: no last line break unless `'endofline'` is on; `'expandtab'` and `'modeline'` off.
    pub binary: bool,
    /// The `'nobin'` copies of `'expandtab'` and `'modeline'` (`set_options_bin`).
    nobin_expandtab: bool,
    nobin_textwidth: i64,
    /// The window-local fold options (`w_p_fen`...), scratch fields like the other window options.
    pub fold: FoldOpts,
    /// 'encoding': always `utf-8`.
    pub encoding: String,
    /// 'display' (`lastline`, `truncate`, `uhex`, `msgsep`; global).
    pub display: String,
    /// `'foldopen'`, `'foldclose'` and `'foldlevelstart'` (global).
    pub foldopen: String,
    pub foldclose: String,
    pub foldlevelstart: i64,
    /// 'fillchars': the items that differ from the defaults. The global value in `Editor.global_opts`; in the scratch of
    /// `buf.opts` the one the window sees (`WinOpts::store`), which `copy_global` must not take for the global one.
    pub fillchars: String,
    /// The window's own 'fillchars' (scratch, for the `:setlocal` listing).
    pub local_fillchars: String,
    /// The window-local values of 'scrolloff', 'sidescrolloff' and 'scrolloffpad' (scratch, for `:setlocal so?`): none is unset (-1).
    pub local_win_nums: [Option<usize>; 3],
    /// 'listchars', global-local as 'fillchars' (its own default is `tab:> ,trail:-,nbsp:+`).
    pub listchars: String,
    pub local_listchars: String,
    /// 'showbreak', global-local as 'fillchars': the one the window sees in `buf.opts`, its own in `local_showbreak`.
    pub showbreak: String,
    pub local_showbreak: String,
    /// 'virtualedit', global-local to the window: the one the window sees in `buf.opts`, the global value here, its own in `local_ve`.
    pub ve: String,
    pub local_ve: String,
    nobin_modeline: bool,
}

impl Default for Options {
    fn default() -> Self {
        Self {
            number: false,
            relativenumber: false,
            numberwidth: 4,
            cursorline: false,
            cursorcolumn: false,
            colorcolumn: String::new(),
            winfixheight: false,
            winfixwidth: false,
            winfixbuf: false,
            winpinned: false,
            previewwindow: false,
            pvw_elsewhere: false,
            other_chars: Vec::new(),
            rightleft: false,
            rightleftcmd: "search".into(),
            linebreak: false,
            arabic: false,
            arabicshape: true,
            termbidi: false,
            delcombine: false,
            breakindent: false,
            breakindentopt: String::new(),
            conceallevel: 0,
            concealcursor: String::new(),
            cursorlineopt: "both".into(),
            winhighlight: String::new(),
            winhl_dead: false,
            breakat: " \t!@*-+;:,./?".into(),
            wrap: true,
            tabstop: 8,
            vartabstop: String::new(),
            vts_array: Vec::new(),
            first_error: None,
            new_groups: Vec::new(),
            addr_lines: (1, 1),
            touched: Vec::new(),
            smarttab: true,
            startofline: false,
            hidden: true,
            autowrite: false,
            autowriteall: false,
            write: true,
            confirm: false,
            writeany: false,
            modelineexpr: false,
            includeexpr: String::new(),
            includeexpr_insecure: false,
            formatexpr: String::new(),
            formatexpr_insecure: false,
            formatprg: String::new(),
            equalprg: String::new(),
            local_equalprg: String::new(),
            keywordprg: ":Man".into(),
            local_keywordprg: String::new(),
            autochdir: false,
            lazyredraw: false,
            ttyfast: true,
            debug: String::new(),
            mousemoveevent: false,
            indentexpr: String::new(),
            indentexpr_insecure: false,
            indentkeys: "0{,0},0),0],:,0#,!^F,o,O,e".into(),
            autoindent: true,
            smartindent: false,
            copyindent: false,
            preserveindent: false,
            cindent: false,
            cinkeys: "0{,0},0),0],:,0#,!^F,o,O,e".into(),
            cinoptions: String::new(),
            cinwords: "if,else,while,do,for,switch".into(),
            cinscopedecls: "public,protected,private".into(),
            isfname: "@,48-57,/,.,-,_,+,,,#,$,%,~,=".into(),
            isident: "@,48-57,_,192-255".into(),
            runtimepath: String::new(),
            verbosefile: String::new(),
            shell: std::env::var("SHELL")
                .ok()
                .filter(|s| !s.is_empty())
                .unwrap_or_else(|| "sh".into()),
            suffixes: ".bak,~,.o,.h,.info,.swp,.obj".into(),
            path: ".,,".into(),
            local_path: String::new(),
            completeopt: "menu,popup".into(),
            local_completeopt: String::new(),
            dictionary: String::new(),
            local_dictionary: String::new(),
            thesaurus: String::new(),
            local_thesaurus: String::new(),
            thesaurusfunc: String::new(),
            local_thesaurusfunc: String::new(),
            tsrfu_cb: OptCb::default(),
            findfunc: String::new(),
            local_findfunc: String::new(),
            ffu_cb: OptCb::default(),
            tags: "./tags;,tags".into(),
            local_tags: String::new(),
            tagcase: "followic".into(),
            local_tagcase: String::new(),
            errorformat: DFLT_EFM.into(),
            local_errorformat: String::new(),
            grepformat: grep_defaults().1.into(),
            local_grepformat: String::new(),
            grepprg: grep_defaults().0.into(),
            local_grepprg: String::new(),
            makeprg: "make".into(),
            local_makeprg: String::new(),
            makeencoding: String::new(),
            local_makeencoding: String::new(),
            makeef: String::new(),
            errorfile: "errors.err".into(),
            shellpipe: "2>&1| tee".into(),
            // `set_init_2` for a known shell (`sh`, `bash`, `zsh`...).
            shellredir: ">%s 2>&1".into(),
            shellquote: String::new(),
            quickfixtextfunc: String::new(),
            operatorfunc: String::new(),
            chistory: 10,
            tagbsearch: true,
            taglength: 0,
            tagrelative: true,
            tagstack: true,
            showfulltag: false,
            fileignorecase: cfg!(any(target_os = "macos", windows)),
            cdhome: !cfg!(windows),
            casemap: "internal,keepascii".into(),
            splitkeep: "cursor".into(),
            maxfuncdepth: 100,
            maxcombine: 6,
            regexpengine: 0,
            helpheight: 20,
            errorbells: false,
            mousetime: 500,
            writedelay: 0,
            maxmempattern: 1000,
            emoji: true,
            ambiwidth: "single".into(),
            paste: false,
            paste_set: false,
            nopaste: Nopaste::default(),
            synmaxcol: 3000,
            hidden_flag: false,
            tagfunc: String::new(),
            tfu_cb: OptCb::default(),
            complete: ".,w,b,u,t".into(),
            infercase: false,
            follow: false,
            suffixesadd: String::new(),
            iskeyword: super::wordclass::ISKEYWORD.into(),
            kw: super::wordclass::Chartab::default(),
            splitbelow: false,
            splitright: false,
            softtabstop: 0,
            textwidth: 0,
            wrapmargin: 0,
            undolevels: 1000,
            undoreload: 10000,
            modified: false,
            buflisted: true,
            ff_changed: false,
            modified_set: false,
            dirty: false,
            varsofttabstop: String::new(),
            vsts_array: Vec::new(),
            expandtab: false,
            shiftwidth: 8,
            list: false,
            smoothscroll: false,
            scrollbind: false,
            cursorbind: false,
            diff: false,
            ignorecase: false,
            smartcase: false,
            hlsearch: true,
            incsearch: true,
            wrapscan: true,
            gdefault: false,
            joinspaces: false,
            tildeop: false,
            shiftround: false,
            magic: true,
            scrolloff: 0,
            scrolloffpad: 0,
            sidescrolloff: 0,
            sidescroll: 1,
            scrolljump: 1,
            window: 23,
            window_set: false,
            scroll: 11,
            win_height: 22,
            term_rows: 24,
            report: 2,
            maxsearchcount: 999,
            history: 10000,
            verbose: 0,
            background: Background::Dark,
            termguicolors: false,
            compactat: 10_000,
            filetype: String::new(),
            commentstring: String::new(),
            completefunc: String::new(),
            omnifunc: String::new(),
            cfu_cb: OptCb::default(),
            ofu_cb: OptCb::default(),
            cpt_cbs: Vec::new(),
            comments: "s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•".into(),
            formatoptions: "tcqj".into(),
            quoteescape: "\\".into(),
            formatlistpat: DEFAULT_FORMATLISTPAT.into(),
            laststatus: 2,
            showtabline: 1,
            tabpagemax: 50,
            tabline: String::new(),
            tabclose: String::new(),
            showmode: true,
            showmatch: false,
            autocomplete: false,
            local_autocomplete: None,
            autoread: true,
            local_autoread: None,
            autocompletedelay: 0,
            autocompletetimeout: 80,
            completetimeout: 0,
            belloff: "all".into(),
            backspace: "indent,eol,start".into(),
            mousemodel: "popup_setpos".into(),
            selectmode: String::new(),
            keymodel: String::new(),
            visualbell: false,
            selection: Selection::Inclusive,
            matchtime: 5,
            matchpairs: "(:),{:},[:]".into(),
            nrformats: "bin,hex".into(),
            keymap: String::new(),
            showcmd: true,
            ruler: true,
            rulerformat: DEFAULT_RULERFORMAT.into(),
            ru_wid: 0,
            showcmdloc: "last".into(),
            busy: 0,
            statusline: DEFAULT_STATUSLINE.into(),
            local_statusline: String::new(),
            winbar: String::new(),
            local_winbar: String::new(),
            msg_hit_enter: true,
            msg_wait: None,
            msg_history: 500,
            shortmess: "ltToOCF".into(),
            cpoptions: "aABceFs_".into(),
            buftype: String::new(),
            mopt: "hit-enter,history:500,progress:c".into(),
            guicursor: super::cursor::DEFAULT.into(),
            cursor_shapes: super::cursor::parse(super::cursor::DEFAULT, &mut Vec::new())
                .unwrap_or(None),
            modifiable: true,
            readonly: false,
            bufhidden: String::new(),
            more: true,
            cmdwinheight: 7,
            previewheight: 12,
            inccommand: "nosplit".into(),
            redrawtime: 2000,
            cmdheight: 1,
            lines: 24,
            columns: 80,
            min_rows: 3,
            wildmenu: true,
            wildmode: "full".into(),
            wildoptions: "pum,tagfile".into(),
            jumpoptions: "clean".into(),
            switchbuf: "uselast".into(),
            scrollopt: "ver,jump".into(),
            diffopt: super::diff::DEFAULT_DIFFOPT.into(),
            diffexpr: String::new(),
            patchexpr: String::new(),
            diffanchors: String::new(),
            local_diffanchors: String::new(),
            viewdir: default_viewdir(),
            undodir: default_state_dir("undo"),
            directory: default_state_dir("swap"),
            shada: "!,'100,<50,s10,h,r/tmp/,r/private/".to_string(),
            shadafile: String::new(),
            viewoptions: "folds,cursor,curdir".into(),
            sessionoptions: "blank,buffers,curdir,folds,help,tabpages,winsize,terminal".into(),
            wildignore: String::new(),
            wildignorecase: false,
            cdpath: default_cdpath(),
            eventignore: String::new(),
            timeout: true,
            ttimeout: true,
            timeoutlen: 1000,
            ttimeoutlen: 50,
            maxmapdepth: 1000,
            updatetime: 4000,
            updatecount: 200,
            swapfile: true,
            iminsert: 0,
            imsearch: -1,
            wildchar: 9,
            wildcharm: 0,
            pumheight: 0,
            pumwidth: 15,
            pummaxwidth: 0,
            pumblend: 0,
            pumborder: String::new(),
            completeitemalign: "abbr,kind,menu".into(),
            cia_flags: 0,
            cedit: "\u{6}".into(),
            mouse: "nvi".into(),
            mousescroll: "ver:3,hor:6".into(),
            eadirection: "both".into(),
            whichwrap: "b,s".into(),
            equalalways: true,
            winheight: 1,
            winminheight: 1,
            winwidth: 20,
            winminwidth: 1,
            modeline: true,
            modelines: 5,
            fileformat: "unix".into(),
            endofline: true,
            fixendofline: true,
            binary: false,
            nobin_expandtab: true,
            nobin_textwidth: 0,
            fold: FoldOpts::default(),
            display: "lastline".into(),
            encoding: "utf-8".into(),
            foldopen: "block,hor,mark,percent,quickfix,search,tag,undo".into(),
            fillchars: String::new(),
            local_fillchars: String::new(),
            local_win_nums: [None; 3],
            listchars: DEFAULT_LISTCHARS.into(),
            local_listchars: String::new(),
            showbreak: String::new(),
            local_showbreak: String::new(),
            ve: String::new(),
            local_ve: String::new(),
            foldclose: String::new(),
            foldlevelstart: -1,
            nobin_modeline: true,
        }
    }
}

/// `tabstop_set`: the stops in `arg` (`4`, `4,8`); none for an empty one or `0`.
pub(super) fn tabstop_set(arg: &str) -> Result<Vec<usize>, String> {
    if arg.is_empty() || arg == "0" {
        return Ok(Vec::new());
    }
    let b = arg.as_bytes();
    let mut count = 1;
    for (i, &c) in b.iter().enumerate() {
        if i == 0 || b[i - 1] == b',' {
            let digits = arg[i..]
                .trim_start_matches(['+', '-'])
                .bytes()
                .take_while(u8::is_ascii_digit)
                .count();
            let sign_len = arg[i..].len() - arg[i..].trim_start_matches(['+', '-']).len();
            let v: i64 = arg[i..i + sign_len + digits]
                .parse()
                .unwrap_or(if arg[i..].starts_with('-') { -1 } else { 0 });
            if v <= 0 {
                return Err(if digits > 0 {
                    "E487: Argument must be positive".into()
                } else {
                    format!("E475: Invalid argument: {}", &arg[i..])
                });
            }
        }
        if c.is_ascii_digit() {
            continue;
        }
        if c == b',' && i > 0 && b[i - 1] != b',' && i + 1 < b.len() {
            count += 1;
            continue;
        }
        return Err(format!("E475: Invalid argument: {arg}"));
    }
    let _ = count;
    arg.split(',')
        .map(|n| {
            n.parse::<usize>()
                .ok()
                .filter(|&n| (1..=9999).contains(&n))
                .ok_or_else(|| format!("E475: Invalid argument: {n}"))
        })
        .collect()
}

/// Every option: long name, short name, and whether it is a flag (`:set nox`, `:set invx`).
pub(super) const NAMES: &[(&str, Option<&str>, bool)] = &[
    ("number", Some("nu"), true),
    ("relativenumber", Some("rnu"), true),
    ("numberwidth", Some("nuw"), false),
    ("foldenable", Some("fen"), true),
    ("foldlevel", Some("fdl"), false),
    ("foldlevelstart", Some("fdls"), false),
    ("foldmethod", Some("fdm"), false),
    ("foldminlines", Some("fml"), false),
    ("foldnestmax", Some("fdn"), false),
    ("foldmarker", Some("fmr"), false),
    ("foldignore", Some("fdi"), false),
    ("foldexpr", Some("fde"), false),
    ("foldtext", Some("fdt"), false),
    ("foldcolumn", Some("fdc"), false),
    ("signcolumn", Some("scl"), false),
    ("statuscolumn", Some("stc"), false),
    ("display", Some("dy"), false),
    ("encoding", Some("enc"), false),
    ("foldopen", Some("fdo"), false),
    ("fillchars", Some("fcs"), false),
    ("listchars", Some("lcs"), false),
    ("showbreak", Some("sbr"), false),
    ("virtualedit", Some("ve"), false),
    ("foldclose", Some("fcl"), false),
    ("cursorline", Some("cul"), true),
    ("cursorcolumn", Some("cuc"), true),
    ("colorcolumn", Some("cc"), false),
    ("wrap", None, true),
    ("winfixheight", Some("wfh"), true),
    ("previewwindow", Some("pvw"), true),
    ("winfixwidth", Some("wfw"), true),
    ("winfixbuf", Some("wfb"), true),
    ("winpinned", Some("wp"), true),
    ("rightleft", Some("rl"), true),
    ("rightleftcmd", Some("rlc"), false),
    ("linebreak", Some("lbr"), true),
    ("arabic", Some("arab"), true),
    ("arabicshape", Some("arshape"), true),
    ("termbidi", Some("tbidi"), true),
    ("delcombine", Some("deco"), true),
    ("breakindent", Some("bri"), true),
    ("breakindentopt", Some("briopt"), false),
    ("conceallevel", Some("cole"), false),
    ("concealcursor", Some("cocu"), false),
    ("cursorlineopt", Some("culopt"), false),
    ("winhighlight", Some("winhl"), false),
    ("breakat", Some("brk"), false),
    ("tabstop", Some("ts"), false),
    ("vartabstop", Some("vts"), false),
    ("smarttab", Some("sta"), true),
    ("startofline", Some("sol"), true),
    ("hidden", Some("hid"), true),
    ("autowrite", Some("aw"), true),
    ("autowriteall", Some("awa"), true),
    ("write", None, true),
    ("confirm", Some("cf"), true),
    ("writeany", Some("wa"), true),
    ("modelineexpr", Some("mle"), true),
    ("includeexpr", Some("inex"), false),
    ("formatexpr", Some("fex"), false),
    ("formatprg", Some("fp"), false),
    ("equalprg", Some("ep"), false),
    ("keywordprg", Some("kp"), false),
    ("autochdir", Some("acd"), true),
    ("lazyredraw", Some("lz"), true),
    ("ttyfast", Some("tf"), true),
    ("debug", None, false),
    ("mousemoveevent", Some("mousemev"), true),
    ("indentexpr", Some("inde"), false),
    ("indentkeys", Some("indk"), false),
    ("autoindent", Some("ai"), true),
    ("smartindent", Some("si"), true),
    ("copyindent", Some("ci"), true),
    ("preserveindent", Some("pi"), true),
    ("cindent", Some("cin"), true),
    ("cinkeys", Some("cink"), false),
    ("cinoptions", Some("cino"), false),
    ("cinwords", Some("cinw"), false),
    ("cinscopedecls", Some("cinsd"), false),
    ("modifiable", Some("ma"), true),
    ("readonly", Some("ro"), true),
    ("bufhidden", Some("bh"), false),
    ("isfname", Some("isf"), false),
    ("isident", Some("isi"), false),
    ("iskeyword", Some("isk"), false),
    ("shell", Some("sh"), false),
    ("runtimepath", Some("rtp"), false),
    ("verbosefile", Some("vfile"), false),
    ("suffixes", Some("su"), false),
    ("path", Some("pa"), false),
    ("complete", Some("cpt"), false),
    ("completeopt", Some("cot"), false),
    ("dictionary", Some("dict"), false),
    ("thesaurus", Some("tsr"), false),
    ("thesaurusfunc", Some("tsrfu"), false),
    ("findfunc", Some("ffu"), false),
    ("tags", Some("tag"), false),
    ("tagcase", Some("tc"), false),
    ("errorformat", Some("efm"), false),
    ("grepformat", Some("gfm"), false),
    ("grepprg", Some("gp"), false),
    ("makeprg", Some("mp"), false),
    ("makeencoding", Some("menc"), false),
    ("makeef", Some("mef"), false),
    ("errorfile", Some("ef"), false),
    ("shellpipe", Some("sp"), false),
    ("shellredir", Some("srr"), false),
    ("shellquote", Some("shq"), false),
    ("quickfixtextfunc", Some("qftf"), false),
    ("operatorfunc", Some("opfunc"), false),
    ("chistory", Some("chi"), false),
    ("lhistory", Some("lhi"), false),
    ("tagbsearch", Some("tbs"), true),
    ("taglength", Some("tl"), false),
    ("tagrelative", Some("tr"), true),
    ("tagstack", Some("tgst"), true),
    ("showfulltag", Some("sft"), true),
    ("fileignorecase", Some("fic"), true),
    ("cdhome", Some("cdh"), true),
    ("casemap", Some("cmp"), false),
    ("splitkeep", Some("spk"), false),
    ("maxfuncdepth", Some("mfd"), false),
    ("maxcombine", Some("mco"), false),
    ("regexpengine", Some("re"), false),
    ("helpheight", Some("hh"), false),
    ("errorbells", Some("eb"), true),
    ("mousetime", Some("mouset"), false),
    ("writedelay", Some("wd"), false),
    ("maxmempattern", Some("mmp"), false),
    ("emoji", Some("emo"), true),
    ("ambiwidth", Some("ambw"), false),
    ("synmaxcol", Some("smc"), false),
    ("paste", None, true),
    ("aleph", Some("al"), false),
    ("browsedir", Some("bsdir"), false),
    ("compatible", Some("cp"), true),
    ("edcompatible", Some("ed"), true),
    ("guioptions", Some("go"), false),
    ("guitablabel", Some("gtl"), false),
    ("guitabtooltip", Some("gtt"), false),
    ("hkmap", Some("hk"), true),
    ("hkmapp", Some("hkp"), true),
    ("imcmdline", Some("imc"), true),
    ("imdisable", Some("imd"), true),
    ("insertmode", Some("im"), true),
    ("isprint", Some("isp"), false),
    ("mouseshape", Some("mouses"), false),
    ("opendevice", Some("odev"), true),
    ("pastetoggle", Some("pt"), false),
    ("prompt", None, true),
    ("remap", None, true),
    ("termencoding", Some("tenc"), false),
    ("terse", None, true),
    ("tagfunc", Some("tfu"), false),
    ("infercase", Some("inf"), true),
    ("follow", None, true),
    ("suffixesadd", Some("sua"), false),
    ("splitbelow", Some("sb"), true),
    ("splitright", Some("spr"), true),
    ("softtabstop", Some("sts"), false),
    ("textwidth", Some("tw"), false),
    ("wrapmargin", Some("wm"), false),
    ("undolevels", Some("ul"), false),
    ("undoreload", Some("ur"), false),
    ("modified", Some("mod"), true),
    ("buflisted", Some("bl"), true),
    ("varsofttabstop", Some("vsts"), false),
    ("expandtab", Some("et"), true),
    ("shiftwidth", Some("sw"), false),
    ("list", None, true),
    ("smoothscroll", Some("sms"), true),
    ("ignorecase", Some("ic"), true),
    ("smartcase", Some("scs"), true),
    ("hlsearch", Some("hls"), true),
    ("incsearch", Some("is"), true),
    ("wrapscan", Some("ws"), true),
    ("gdefault", Some("gd"), true),
    ("joinspaces", Some("js"), true),
    ("tildeop", Some("top"), true),
    ("shiftround", Some("sr"), true),
    ("magic", None, true),
    ("scrolloff", Some("so"), false),
    ("scrolloffpad", Some("sop"), false),
    ("sidescrolloff", Some("siso"), false),
    ("sidescroll", Some("ss"), false),
    ("scrolljump", Some("sj"), false),
    ("window", Some("wi"), false),
    ("scroll", Some("scr"), false),
    ("report", None, false),
    ("maxsearchcount", Some("msc"), false),
    ("history", Some("hi"), false),
    ("verbose", Some("vbs"), false),
    ("background", Some("bg"), false),
    ("termguicolors", Some("tgc"), true),
    ("compactat", None, false),
    ("filetype", Some("ft"), false),
    ("commentstring", Some("cms"), false),
    ("completefunc", Some("cfu"), false),
    ("omnifunc", Some("ofu"), false),
    ("comments", Some("com"), false),
    ("formatoptions", Some("fo"), false),
    ("quoteescape", Some("qe"), false),
    ("formatlistpat", Some("flp"), false),
    ("laststatus", Some("ls"), false),
    ("showtabline", Some("stal"), false),
    ("tabpagemax", Some("tpm"), false),
    ("tabline", Some("tal"), false),
    ("tabclose", Some("tcl"), false),
    ("showmode", Some("smd"), true),
    ("showmatch", Some("sm"), true),
    ("belloff", Some("bo"), false),
    ("backspace", Some("bs"), false),
    ("mousemodel", Some("mousem"), false),
    ("selectmode", Some("slm"), false),
    ("keymodel", Some("km"), false),
    ("visualbell", Some("vb"), true),
    ("selection", Some("sel"), false),
    ("matchtime", Some("mat"), false),
    ("autocomplete", Some("ac"), true),
    ("autoread", Some("ar"), true),
    ("autocompletedelay", Some("acl"), false),
    ("autocompletetimeout", Some("act"), false),
    ("completetimeout", Some("cto"), false),
    ("matchpairs", Some("mps"), false),
    ("nrformats", Some("nf"), false),
    ("keymap", Some("kmp"), false),
    ("showcmd", Some("sc"), true),
    ("ruler", Some("ru"), true),
    ("rulerformat", Some("ruf"), false),
    ("showcmdloc", Some("sloc"), false),
    ("busy", None, false),
    ("statusline", Some("stl"), false),
    ("winbar", Some("wbr"), false),
    ("more", None, true),
    ("buftype", Some("bt"), false),
    ("cmdwinheight", Some("cwh"), false),
    ("previewheight", Some("pvh"), false),
    ("inccommand", Some("icm"), false),
    ("redrawtime", Some("rdt"), false),
    ("cmdheight", Some("ch"), false),
    ("lines", None, false),
    ("columns", Some("co"), false),
    ("messagesopt", Some("mopt"), false),
    ("guicursor", Some("gcr"), false),
    ("shortmess", Some("shm"), false),
    ("cpoptions", Some("cpo"), false),
    ("wildmenu", Some("wmnu"), true),
    ("wildmode", Some("wim"), false),
    ("wildoptions", Some("wop"), false),
    ("jumpoptions", Some("jop"), false),
    ("switchbuf", Some("swb"), false),
    ("scrollopt", Some("sbo"), false),
    ("scrollbind", Some("scb"), true),
    ("cursorbind", Some("crb"), true),
    ("diff", None, true),
    ("diffopt", Some("dip"), false),
    ("diffexpr", Some("dex"), false),
    ("patchexpr", Some("pex"), false),
    ("diffanchors", Some("dia"), false),
    ("viewdir", Some("vdir"), false),
    ("undodir", Some("udir"), false),
    ("directory", Some("dir"), false),
    ("shada", Some("sd"), false),
    ("shadafile", Some("sdf"), false),
    ("viewoptions", Some("vop"), false),
    ("sessionoptions", Some("ssop"), false),
    ("wildignore", Some("wig"), false),
    ("cdpath", Some("cd"), false),
    ("wildignorecase", Some("wic"), true),
    ("eventignore", Some("ei"), false),
    ("eventignorewin", Some("eiw"), false),
    ("timeout", Some("to"), true),
    ("ttimeout", None, true),
    ("timeoutlen", Some("tm"), false),
    ("ttimeoutlen", Some("ttm"), false),
    ("maxmapdepth", Some("mmd"), false),
    ("updatetime", Some("ut"), false),
    ("updatecount", Some("uc"), false),
    ("swapfile", Some("swf"), true),
    ("iminsert", Some("imi"), false),
    ("imsearch", Some("ims"), false),
    ("wildchar", Some("wc"), false),
    ("wildcharm", Some("wcm"), false),
    ("pumheight", Some("ph"), false),
    ("pumwidth", Some("pw"), false),
    ("pummaxwidth", Some("pmw"), false),
    ("pumblend", Some("pb"), false),
    ("pumborder", None, false),
    ("completeitemalign", Some("cia"), false),
    ("cedit", None, false),
    ("mouse", None, false),
    ("mousescroll", None, false),
    ("eadirection", Some("ead"), false),
    ("whichwrap", Some("ww"), false),
    ("equalalways", Some("ea"), true),
    ("winheight", Some("wh"), false),
    ("winminheight", Some("wmh"), false),
    ("winwidth", Some("wiw"), false),
    ("winminwidth", Some("wmw"), false),
    ("modeline", Some("ml"), true),
    ("endofline", Some("eol"), true),
    ("fixendofline", Some("fixeol"), true),
    ("binary", Some("bin"), true),
    ("modelines", Some("mls"), false),
    ("fileformat", Some("ff"), false),
];

/// Every flag of `'shortmess'` (`SHM_ALL`).
const SHM_ALL: &str = "rmlwaWtToOsAIcCqFSunfxi";

/// Long name of an option given by its long or vim short name.
pub(super) fn long(name: &str) -> Option<&'static str> {
    // The `alias` of `options.lua`.
    if matches!(name, "vi" | "viminfo") {
        return Some("shada");
    }
    if matches!(name, "vif" | "viminfofile") {
        return Some("shadafile");
    }
    // Each `&opt` of the default 'statusline' asks at every build, which is every frame while the buffer changes: a scan of `NAMES` was a
    // third of the evaluation of its expressions (`feel_check`, `x2000 u2000 ^R2000`). The first entry that has the name wins, as the scan did.
    static BY_NAME: std::sync::LazyLock<std::collections::HashMap<&'static str, &'static str>> =
        std::sync::LazyLock::new(|| {
            let mut m = std::collections::HashMap::new();
            for &(l, s, _) in NAMES {
                m.entry(l).or_insert(l);
                if let Some(s) = s {
                    m.entry(s).or_insert(l);
                }
            }
            m
        });
    BY_NAME.get(name).copied()
}

/// The flags of 'cursorlineopt' (`kOptCuloptFlag*`).
pub(super) const CULOPT_LINE: u8 = 0x01;
pub(super) const CULOPT_SCREENLINE: u8 = 0x02;
pub(super) const CULOPT_NUMBER: u8 = 0x04;

/// `fill_culopt_flags`: the flags of a value of 'cursorlineopt', none for a bad one (`line` and `screenline` together are one).
pub(super) fn culopt_flags(val: &str) -> Option<u8> {
    let mut p = val;
    let mut flags = 0;
    while !p.is_empty() {
        for (name, f) in [
            ("line", CULOPT_LINE),
            ("both", CULOPT_LINE | CULOPT_NUMBER),
            ("number", CULOPT_NUMBER),
            ("screenline", CULOPT_SCREENLINE),
        ] {
            if let Some(rest) = p.strip_prefix(name) {
                p = rest;
                flags |= f;
                break;
            }
        }
        if !p.is_empty() && !p.starts_with(',') {
            return None;
        }
        p = p.strip_prefix(',').unwrap_or(p);
    }
    (flags & CULOPT_LINE == 0 || flags & CULOPT_SCREENLINE == 0).then_some(flags)
}

/// `check_colorcolumn`: the columns of 'colorcolumn' (from 0) with 'textwidth' `tw`, sorted and without duplicates, none for a bad value.
/// A `+N` or `-N` is left out without a 'textwidth' or when it comes before the first column; column 0 gives -1, which ends the list
/// for `win_line` as its end marker does.
pub(super) fn check_colorcolumn(cc: &str, tw: i64) -> Option<Vec<i64>> {
    let b = cc.as_bytes();
    let mut i = 0;
    let mut cols: Vec<i64> = Vec::new();
    let digits = |i: &mut usize| {
        let st = *i;
        while *i < b.len() && b[*i].is_ascii_digit() {
            *i += 1;
        }
        // `getdigits_int(&s, true, 0)`: a number past `int` is clamped.
        cc[st..*i]
            .parse::<i64>()
            .unwrap_or(i64::from(i32::MAX))
            .min(i64::from(i32::MAX))
    };
    while i < b.len() && cols.len() < 255 {
        let col = if b[i] == b'-' || b[i] == b'+' {
            let sign = if b[i] == b'-' { -1 } else { 1 };
            i += 1;
            if !b.get(i).is_some_and(u8::is_ascii_digit) {
                return None;
            }
            let n = sign * digits(&mut i);
            (tw != 0 && n + tw >= 0).then_some(n + tw)
        } else if b[i].is_ascii_digit() {
            Some(digits(&mut i))
        } else {
            return None;
        };
        if let Some(c) = col {
            cols.push(c - 1);
        }
        if i >= b.len() {
            break;
        }
        if b[i] != b',' {
            return None;
        }
        i += 1;
        // An illegal trailing comma as in "set cc=80,".
        if i >= b.len() {
            return None;
        }
    }
    cols.sort_unstable();
    cols.dedup();
    Some(cols)
}

/// String options whose value can be all digits (`:set fdc=2`): their value stays a String.
const STR_DIGITS: &[&str] = &[
    "vartabstop",
    "varsofttabstop",
    "foldcolumn",
    "foldexpr",
    "iskeyword",
    "tags",
    "tagfunc",
    "tagcase",
    "errorformat",
    "grepformat",
    "grepprg",
    "makeprg",
    "makeencoding",
    "makeef",
    "errorfile",
    "shellpipe",
    "shellredir",
    "shellquote",
    "quickfixtextfunc",
    "operatorfunc",
    "colorcolumn",
    "diffanchors",
];

impl Options {
    /// `can_bs`: Backspace may delete over `what` (`indent`, `eol`, `start`, `nostop`).
    pub fn can_bs(&self, what: &str) -> bool {
        // `can_bs`: `2` is "indent,eol,start".
        (self.backspace.starts_with('2') && what != "nostop")
            || self.backspace.split(',').any(|w| w == what)
    }

    /// Whether `args` of `:set` name `scrolloff`.
    pub fn names_scrolloff(args: &str) -> bool {
        Self::names(args, "scrolloff")
    }

    /// Whether `args` of `:set` name the option `name` (a long name).
    pub fn names(args: &str, name: &str) -> bool {
        args.split_whitespace().any(|a| {
            let a = a
                .strip_prefix("no")
                .or_else(|| a.strip_prefix("inv"))
                .unwrap_or(a);
            let end = a
                .find(|c: char| !c.is_ascii_alphabetic())
                .unwrap_or(a.len());
            // `:set so?` and a bare `:set so` only show the value.
            let shows = a[end..].starts_with('?')
                || (end == a.len()
                    && matches!(
                        long(a),
                        Some("scrolloff" | "sidescrolloff" | "scrolloffpad")
                    ));
            !shows && long(&a[..end]) == Some(name)
        })
    }

    /// Copies the options of global scope in Neovim (`scope = { 'global' }` in `options.lua`) to `to`.
    pub fn copy_global(&self, to: &mut Options) {
        (
            to.background,
            to.termguicolors,
            to.report,
            to.modelines,
            to.verbose,
        ) = (
            self.background,
            self.termguicolors,
            self.report,
            self.modelines,
            self.verbose,
        );
        (to.maxsearchcount, to.history) = (self.maxsearchcount, self.history);
        (
            to.hlsearch,
            to.incsearch,
            to.ignorecase,
            to.smartcase,
            to.wrapscan,
        ) = (
            self.hlsearch,
            self.incsearch,
            self.ignorecase,
            self.smartcase,
            self.wrapscan,
        );
        (to.laststatus, to.showmode, to.showcmd) = (self.laststatus, self.showmode, self.showcmd);
        (to.showtabline, to.tabpagemax, to.tabline, to.tabclose) = (
            self.showtabline,
            self.tabpagemax,
            self.tabline.clone(),
            self.tabclose.clone(),
        );
        (to.showmatch, to.matchtime, to.selection) =
            (self.showmatch, self.matchtime, self.selection);
        (
            to.autocompletedelay,
            to.autocompletetimeout,
            to.completetimeout,
        ) = (
            self.autocompletedelay,
            self.autocompletetimeout,
            self.completetimeout,
        );
        (to.belloff, to.visualbell, to.mousemodel, to.backspace) = (
            self.belloff.clone(),
            self.visualbell,
            self.mousemodel.clone(),
            self.backspace.clone(),
        );
        (to.selectmode, to.keymodel) = (self.selectmode.clone(), self.keymodel.clone());
        (to.ruler, to.rulerformat, to.ru_wid, to.showcmdloc) = (
            self.ruler,
            self.rulerformat.clone(),
            self.ru_wid,
            self.showcmdloc.clone(),
        );
        (to.msg_hit_enter, to.msg_wait, to.msg_history) =
            (self.msg_hit_enter, self.msg_wait, self.msg_history);
        to.mopt = self.mopt.clone();
        (to.guicursor, to.cursor_shapes) = (self.guicursor.clone(), self.cursor_shapes.clone());
        to.shortmess = self.shortmess.clone();
        to.cpoptions = self.cpoptions.clone();
        to.smarttab = self.smarttab;
        (
            to.gdefault,
            to.joinspaces,
            to.tildeop,
            to.shiftround,
            to.magic,
        ) = (
            self.gdefault,
            self.joinspaces,
            self.tildeop,
            self.shiftround,
            self.magic,
        );
        to.startofline = self.startofline;
        to.hidden = self.hidden;
        (
            to.autowrite,
            to.autowriteall,
            to.write,
            to.confirm,
            to.writeany,
        ) = (
            self.autowrite,
            self.autowriteall,
            self.write,
            self.confirm,
            self.writeany,
        );
        to.modelineexpr = self.modelineexpr;
        (
            to.tagbsearch,
            to.taglength,
            to.tagrelative,
            to.tagstack,
            to.showfulltag,
        ) = (
            self.tagbsearch,
            self.taglength,
            self.tagrelative,
            self.tagstack,
            self.showfulltag,
        );
        (
            to.shell,
            to.suffixes,
            to.isfname,
            to.isident,
            to.runtimepath,
            to.verbosefile,
        ) = (
            self.shell.clone(),
            self.suffixes.clone(),
            self.isfname.clone(),
            self.isident.clone(),
            self.runtimepath.clone(),
            self.verbosefile.clone(),
        );
        (to.splitbelow, to.splitright) = (self.splitbelow, self.splitright);
        to.splitkeep = self.splitkeep.clone();
        (
            to.errorbells,
            to.mousetime,
            to.writedelay,
            to.maxmempattern,
            to.emoji,
        ) = (
            self.errorbells,
            self.mousetime,
            self.writedelay,
            self.maxmempattern,
            self.emoji,
        );
        to.ambiwidth = self.ambiwidth.clone();
        to.debug = self.debug.clone();
        (to.autochdir, to.lazyredraw, to.mousemoveevent, to.ttyfast) = (
            self.autochdir,
            self.lazyredraw,
            self.mousemoveevent,
            self.ttyfast,
        );
        (
            to.fileignorecase,
            to.cdhome,
            to.casemap,
            to.maxfuncdepth,
            to.maxcombine,
        ) = (
            self.fileignorecase,
            self.cdhome,
            self.casemap.clone(),
            self.maxfuncdepth,
            self.maxcombine,
        );
        (to.regexpengine, to.helpheight, to.paste, to.paste_set) = (
            self.regexpengine,
            self.helpheight,
            self.paste,
            self.paste_set,
        );
        to.undoreload = self.undoreload;
        (to.cmdwinheight, to.previewheight) = (self.cmdwinheight, self.previewheight);
        (to.inccommand, to.redrawtime) = (self.inccommand.clone(), self.redrawtime);
        to.cmdheight = self.cmdheight;
        (to.lines, to.columns) = (self.lines, self.columns);
        (to.sidescroll, to.scrolljump, to.window, to.window_set) = (
            self.sidescroll,
            self.scrolljump,
            self.window,
            self.window_set,
        );
        to.more = self.more;
        (to.wildmenu, to.wildmode, to.wildoptions) = (
            self.wildmenu,
            self.wildmode.clone(),
            self.wildoptions.clone(),
        );
        to.jumpoptions = self.jumpoptions.clone();
        (
            to.makeef,
            to.errorfile,
            to.shellpipe,
            to.shellredir,
            to.shellquote,
        ) = (
            self.makeef.clone(),
            self.errorfile.clone(),
            self.shellpipe.clone(),
            self.shellredir.clone(),
            self.shellquote.clone(),
        );
        (to.quickfixtextfunc, to.chistory) = (self.quickfixtextfunc.clone(), self.chistory);
        to.operatorfunc = self.operatorfunc.clone();
        to.switchbuf = self.switchbuf.clone();
        to.scrollopt = self.scrollopt.clone();
        (to.diffopt, to.diffexpr, to.patchexpr) = (
            self.diffopt.clone(),
            self.diffexpr.clone(),
            self.patchexpr.clone(),
        );
        (to.viewdir, to.viewoptions) = (self.viewdir.clone(), self.viewoptions.clone());
        to.sessionoptions = self.sessionoptions.clone();
        to.undodir = self.undodir.clone();
        (to.directory, to.shada, to.shadafile) = (
            self.directory.clone(),
            self.shada.clone(),
            self.shadafile.clone(),
        );
        (to.wildignore, to.wildignorecase, to.cdpath) = (
            self.wildignore.clone(),
            self.wildignorecase,
            self.cdpath.clone(),
        );
        to.eventignore = self.eventignore.clone();
        (
            to.timeout,
            to.ttimeout,
            to.timeoutlen,
            to.ttimeoutlen,
            to.maxmapdepth,
        ) = (
            self.timeout,
            self.ttimeout,
            self.timeoutlen,
            self.ttimeoutlen,
            self.maxmapdepth,
        );
        to.updatetime = self.updatetime;
        to.updatecount = self.updatecount;
        (to.iminsert, to.imsearch) = (self.iminsert, self.imsearch);
        (to.wildchar, to.wildcharm, to.pumheight, to.pumwidth) =
            (self.wildchar, self.wildcharm, self.pumheight, self.pumwidth);
        (to.pummaxwidth, to.pumblend, to.pumborder) =
            (self.pummaxwidth, self.pumblend, self.pumborder.clone());
        (to.completeitemalign, to.cia_flags) = (self.completeitemalign.clone(), self.cia_flags);
        (to.foldopen, to.foldclose, to.foldlevelstart) = (
            self.foldopen.clone(),
            self.foldclose.clone(),
            self.foldlevelstart,
        );
        to.display = self.display.clone();
        (to.arabicshape, to.termbidi, to.delcombine) =
            (self.arabicshape, self.termbidi, self.delcombine);
        to.breakat = self.breakat.clone();
        to.cedit = self.cedit.clone();
        (to.mouse, to.mousescroll) = (self.mouse.clone(), self.mousescroll.clone());
        to.eadirection = self.eadirection.clone();
        to.whichwrap = self.whichwrap.clone();
        (
            to.equalalways,
            to.winheight,
            to.winminheight,
            to.winwidth,
            to.winminwidth,
        ) = (
            self.equalalways,
            self.winheight,
            self.winminheight,
            self.winwidth,
            self.winminwidth,
        );
    }

    /// The value of the String option `name` in `to`.
    pub(super) fn copy_text(&self, name: &str, to: &mut Options) {
        if let Some((_, v)) = self.show(name).split_once('=') {
            let _ = to.set_text(name, v);
        }
    }

    /// The value of option `name` (long or short name) for `&name` in an expression: a number
    /// (flags as 0 or 1) or a string.
    pub fn lookup(&self, name: &str) -> Option<super::script::Value> {
        use super::script::Value;
        let shown = self.show(long(name)?);
        if let Some(n @ ("wildchar" | "wildcharm")) = long(name) {
            return Some(Value::Int(self.num_value(n)));
        }
        Some(match shown.split_once('=') {
            Some((_, v)) if long(name).is_some_and(|n| STR_DIGITS.contains(&n)) => {
                Value::Str(v.into())
            }
            Some((_, v)) => v.parse().map_or_else(|_| Value::Str(v.into()), Value::Int),
            None => Value::Int(i64::from(!shown.starts_with("no"))),
        })
    }

    /// Whether `name` is a Number option (a String option can hold digits only: `'vartabstop'` set to `5`).
    fn is_number(&self, name: &str) -> bool {
        matches!(name, "wildchar" | "wildcharm")
            || (!STR_DIGITS.contains(&name)
                && self
                    .show(name)
                    .split_once('=')
                    .is_some_and(|(_, v)| v.parse::<i64>().is_ok()))
    }

    /// The value of a Number option.
    pub(super) fn num_value(&self, name: &str) -> i64 {
        match name {
            "wildchar" => self.wildchar,
            "wildcharm" => self.wildcharm,
            _ => self
                .show(name)
                .split_once('=')
                .and_then(|(_, v)| v.parse().ok())
                .unwrap_or(0),
        }
    }

    /// `set all&`: every option back to its default value (what a buffer holds apart from the options stays).
    fn reset_all(&mut self) {
        *self = Options {
            modified: self.modified,
            ff_changed: self.ff_changed,
            modified_set: self.modified_set,
            dirty: self.dirty,
            buftype: self.buftype.clone(),
            ..Options::default()
        };
        // The window options named: their global values go back too.
        self.touched.extend([
            "number",
            "relativenumber",
            "numberwidth",
            "scroll",
            "cursorline",
            "cursorlineopt",
            "cursorcolumn",
            "colorcolumn",
            "wrap",
            "list",
            "winfixheight",
            "winfixwidth",
            "winfixbuf",
            "winpinned",
            "smoothscroll",
            "scrollbind",
            "cursorbind",
            "diff",
            "rightleft",
            "rightleftcmd",
            "linebreak",
            "breakindent",
            "breakindentopt",
            "arabic",
            "conceallevel",
            "concealcursor",
            "winhighlight",
            "virtualedit",
        ]);
    }

    /// `:let &name`: the kind of the option, None when there is none.
    pub fn kind(&mut self, name: &str) -> Option<OptKind> {
        let name = long(name)?;
        Some(if self.flag(name).is_some() {
            OptKind::Flag
        } else if self.is_number(name) {
            OptKind::Number
        } else {
            OptKind::Text
        })
    }

    /// `set_option` for a Number option: its range is checked (`validate_num_option`).
    pub fn set_number(&mut self, name: &str, n: i64) -> Result<(), Cow<'static, str>> {
        let name = long(name).ok_or("E355: Unknown option")?;
        self.set_checked(name, n)
    }

    /// `validate_num_option` then the value; an invalid `'scrolljump'` or `'scroll'` is given its default after the error.
    fn set_checked(&mut self, name: &str, n: i64) -> Result<(), Cow<'static, str>> {
        // `check_num_option_bounds`: a screen that is too small for the windows (or the columns of the smallest screen) is refused.
        if name == "lines" && n < self.min_rows as i64 {
            return Err(format!("E593: Need at least {} lines", self.min_rows).into());
        }
        if name == "columns" && n < 12 {
            return Err("E594: Need at least 12 columns".into());
        }
        match self.validate_num(name, n) {
            Ok(n) => self.set_value(name, &n.to_string()),
            Err(m) => {
                let default = match name {
                    "scrolljump" => Some(1),
                    "scroll" => Some((self.win_height as i64 / 2).max(1)),
                    _ => None,
                };
                if let Some(d) = default {
                    let _ = self.set_value(name, &d.to_string());
                }
                Err(m.into())
            }
        }
    }

    /// `set_option` for a String option.
    pub fn set_text(&mut self, name: &str, s: &str) -> Result<(), Cow<'static, str>> {
        let name = long(name).ok_or("E355: Unknown option")?;
        self.set_value(name, s)
    }

    /// `set_options_bin`: `'binary'` on saves `'textwidth'`, `'expandtab'` and `'modeline'` and turns them off (rim has no
    /// `'wrapmargin'`); off gives them back.
    fn set_bin(&mut self, on: bool) {
        if on == self.binary {
            return;
        }
        if on {
            (
                self.nobin_textwidth,
                self.nobin_expandtab,
                self.nobin_modeline,
            ) = (self.textwidth, self.expandtab, self.modeline);
            (self.textwidth, self.expandtab, self.modeline) = (0, false, false);
        } else {
            (self.textwidth, self.expandtab, self.modeline) = (
                self.nobin_textwidth,
                self.nobin_expandtab,
                self.nobin_modeline,
            );
        }
        self.binary = on;
    }

    /// `set_option` for a flag.
    pub fn set_flag(&mut self, name: &str, on: bool) {
        let Some(name) = long(name) else { return };
        self.touched.push(name);
        if name == "binary" {
            self.set_bin(on);
            return;
        }
        self.modified_set |= name == "modified";
        self.paste_set |= name == "paste";
        if let Some(f) = self.flag(name) {
            *f = on;
        }
    }

    /// `check_chars_options` with the widths of 'ambiwidth' `double` and 'emoji' `emoji`: `E834`/`E835` when a char of
    /// 'listchars' or 'fillchars' would not be one cell wide: the global values, then the local ones of every window.
    fn check_chars_with(&self, double: bool, emoji: bool) -> Result<(), Cow<'static, str>> {
        let old = super::graphemes::set_widths(double, emoji);
        let ok = |lcs: &str, fcs: &str| match (
            lcs.is_empty() || parse_listchars(lcs).is_ok(),
            fcs.is_empty() || check_fillchars(fcs).is_ok(),
        ) {
            (false, _) => Err("E834: Conflicts with value of 'listchars'".into()),
            (_, false) => Err("E835: Conflicts with value of 'fillchars'".into()),
            _ => Ok(()),
        };
        // The effective value is the global one where the window has no local value.
        let pick = |eff: &'_ str, local: &str, i: usize| -> String {
            match self.other_chars.first() {
                Some(g) if !local.is_empty() => {
                    if i == 0 {
                        g.0.clone()
                    } else {
                        g.1.clone()
                    }
                }
                _ => eff.to_string(),
            }
        };
        let global = (
            pick(&self.listchars, &self.local_listchars, 0),
            pick(&self.fillchars, &self.local_fillchars, 1),
        );
        let r = ok(&global.0, &global.1).and_then(|()| {
            std::iter::once((&self.local_listchars, &self.local_fillchars))
                .chain(self.other_chars.iter().skip(1).map(|(l, f)| (l, f)))
                .try_for_each(|(l, f)| ok(l, f))
        });
        super::graphemes::set_widths(old.0, old.1);
        r
    }

    /// `check_chars_with` for 'emoji' set to `emoji` (`:let &emoji`).
    pub fn check_chars_pub(&self, emoji: bool) -> Result<(), Cow<'static, str>> {
        self.check_chars_with(self.ambiwidth == "double", emoji)
    }

    /// `shortmess()`: the flag `c` is in `'shortmess'`, or `a` stands for it (`SHM_ALL_ABBREVIATIONS`).
    pub fn shortmess(&self, c: char) -> bool {
        self.shortmess.contains(c) || (self.shortmess.contains('a') && "rmlw".contains(c))
    }

    /// The options an editor starts with: the defaults of Neovim. The unit tests of the editor start with the look most of them
    /// were written for (numbers, cursor line, spaces for Tab, four columns); the ones about the defaults use `default()`.
    pub fn start() -> Self {
        #[cfg(test)]
        {
            Self {
                number: true,
                relativenumber: true,
                numberwidth: 1,
                cursorline: true,
                tabstop: 4,
                shiftwidth: 0,
                expandtab: true,
                laststatus: 1,
                ..Self::default()
            }
        }
        #[cfg(not(test))]
        Self::default()
    }

    /// `bt_nofile`.
    pub fn bt_nofile(&self) -> bool {
        self.buftype == "nofile"
    }

    /// `bt_dontwrite`: `nofile`, `nowrite` and `prompt` buffers are never written implicitly and never count as changed.
    pub fn bt_dontwrite(&self) -> bool {
        self.buftype.starts_with(['n', 'p'])
    }

    /// `bt_nofileread`: the file of a `nofile`, `quickfix` or `prompt` buffer is never read.
    pub fn bt_nofileread(&self) -> bool {
        self.bt_nofile() || self.buftype.starts_with(['q', 'p'])
    }

    /// `bt_nofilename`: `nofile`, `acwrite` and `prompt`: the name is not (only) a file name.
    pub fn bt_nofilename(&self) -> bool {
        self.bt_nofile() || self.buftype.starts_with(['a', 'p'])
    }

    /// `get_sw_value`: the size of a shift: 'shiftwidth', else 'tabstop' (the first stop of 'vartabstop').
    pub fn sw_value(&self) -> usize {
        if self.shiftwidth != 0 {
            self.shiftwidth
        } else {
            self.tabs_plain().at(0, false)
        }
    }

    /// `get_sts_value`: 'softtabstop', or the shift size when it is negative.
    pub fn sts_value(&self) -> usize {
        if self.softtabstop < 0 {
            self.sw_value()
        } else {
            self.softtabstop as usize
        }
    }

    /// The stops 'softtabstop' and 'varsofttabstop' make.
    pub fn sts_tabs(&self) -> super::graphemes::Tabs<'_> {
        super::graphemes::Tabs {
            ts: self.sts_value(),
            vts: &self.vsts_array,
            ctrl: false,
            eol: false,
            inl: &[],
            conc: &[],
        }
    }

    /// Whether 'display' has the flag `f`.
    pub fn dy(&self, f: &str) -> bool {
        self.display.split(',').any(|v| v == f)
    }

    /// The tab stops of the buffer, as the window shows them: with 'list' and no `tab:` in 'listchars' a Tab is the two cells of `^I`.
    pub fn tabs(&self) -> super::graphemes::Tabs<'_> {
        let lcs = if self.list {
            parse_listchars(&self.listchars).ok()
        } else {
            None
        };
        let (ctrl, eol) = lcs.map_or((false, false), |l| (l.tab.is_none(), l.eol.is_some()));
        super::graphemes::Tabs {
            ts: self.tabstop,
            vts: &self.vts_array,
            ctrl,
            eol,
            inl: &[],
            conc: &[],
        }
    }

    /// The tab stops of the buffer for what is typed and computed from the indent: they do not depend on 'list'.
    pub fn tabs_plain(&self) -> super::graphemes::Tabs<'_> {
        super::graphemes::Tabs {
            ts: self.tabstop,
            vts: &self.vts_array,
            ctrl: false,
            eol: false,
            inl: &[],
            conc: &[],
        }
    }

    /// `indent_size_ts`: the cells of `blanks` (spaces and Tabs) from the start of a line.
    pub fn indent_width(&self, blanks: &str) -> usize {
        let tabs = self.tabs_plain();
        blanks
            .bytes()
            .fold(0, |col, b| col + if b == b'\t' { tabs.pad(col) } else { 1 })
    }

    /// `shift_line`: the indent a line of `cols` cells gets from `amount` shifts to the right or left. 'shiftwidth' is the
    /// size of a shift, else 'tabstop', or the stops of 'vartabstop' when there is a list (`get_new_vts_indent`).
    pub fn shift_indent(&self, cols: usize, right: bool, amount: usize, round: bool) -> usize {
        if self.shiftwidth != 0 || self.vts_array.is_empty() {
            let sw = self.sw();
            if round {
                // `get_new_sw_indent`: extra spaces are removed first.
                let (i, j) = (cols / sw, cols % sw);
                let amount = if j != 0 && !right {
                    amount.saturating_sub(1)
                } else {
                    amount
                };
                return if right {
                    i + amount
                } else {
                    i.saturating_sub(amount)
                } * sw;
            }
            return if right {
                cols + sw * amount
            } else {
                cols.saturating_sub(sw * amount)
            };
        }
        let stops = &self.vts_array;
        // `get_vts`: the stop with index `i` (from 1), the last one for any beyond.
        let get_vts = |i: usize| {
            if i < 1 {
                0
            } else {
                stops[(i - 1).min(stops.len() - 1)]
            }
        };
        // `get_vts_sum`: the columns up to the stop with index `i`.
        let sum = |i: usize| {
            stops.iter().take(i).sum::<usize>()
                + stops[stops.len() - 1] * i.saturating_sub(stops.len())
        };
        // The stop at or left of the indent.
        let (mut at, mut stop_col, mut width) = (0, 0, 0);
        while stop_col <= cols {
            at += 1;
            width = get_vts(at);
            stop_col += width;
        }
        stop_col -= width;
        at -= 1;
        let offset = cols - stop_col;
        if round {
            // `get_new_vts_indent`: a negative index sums nothing.
            return if right {
                sum(at + amount)
            } else if offset == 0 {
                sum(at.saturating_sub(amount))
            } else {
                sum((at + 1).saturating_sub(amount))
            };
        }
        if right {
            sum(at + amount) + offset
        } else if amount > at {
            0
        } else {
            sum(at - amount) + offset
        }
    }

    /// Effective shift width (`shiftwidth`, or `tabstop` when 0).
    pub fn sw(&self) -> usize {
        if self.shiftwidth == 0 {
            self.tabstop
        } else {
            self.shiftwidth
        }
    }

    /// Indent of `width` columns: spaces with `expandtab`, else tabs then spaces.
    pub fn indent(&self, width: usize) -> String {
        if self.expandtab {
            " ".repeat(width)
        } else {
            let (tabs, spaces) = self.tabs_plain().fromto(0, width);
            format!("{}{}", "\t".repeat(tabs), " ".repeat(spaces))
        }
    }

    /// `set_indent` without `SIN_INSERT`: the blanks that replace the leading blanks `old` of a line for an indent of `size` cells.
    /// With 'preserveindent' the old ones are kept as far as they fit, then a Tab (without 'expandtab') and the rest.
    pub fn indent_from(&self, old: &str, size: usize) -> String {
        if !self.preserveindent {
            return self.indent(size);
        }
        self.copy_indent(size, old)
    }

    /// `copy_indent`: an indent of `size` cells that starts with the blanks `src` starts with, as far as they fit, then Tabs
    /// (without 'expandtab') and spaces ('copyindent', and `set_indent` with 'preserveindent').
    pub fn copy_indent(&self, size: usize, src: &str) -> String {
        let tabs = self.tabs_plain();
        let (mut out, mut todo, mut done) = (String::new(), size, 0);
        for c in src.chars().take_while(|&c| c == ' ' || c == '\t') {
            if todo == 0 {
                break;
            }
            let pad = if c == '\t' { tabs.pad(done) } else { 1 };
            // Stop if this tab will overshoot the target.
            if todo < pad {
                break;
            }
            todo -= pad;
            done += pad;
            out.push(c);
        }
        if !self.expandtab {
            while todo >= tabs.pad(done) {
                let pad = tabs.pad(done);
                out.push('\t');
                todo -= pad;
                done += pad;
            }
        }
        out.extend(std::iter::repeat_n(' ', todo));
        out
    }

    /// `pat` as the regex to search: case-insensitive under `ignorecase`, unless `smartcase` and
    /// the pattern has an uppercase letter.
    pub fn case_pattern(&self, pat: &str) -> String {
        self.case_pattern_scs(pat, true)
    }

    /// `case_pattern` with 'smartcase' only when `scs` (`no_smartcase` of `*` and `#`, `spats[].no_scs`).
    pub fn case_pattern_scs(&self, pat: &str, scs: bool) -> String {
        let (bare, _) = super::search::case_flags(pat);
        let ic =
            self.ignorecase && !(scs && self.smartcase && bare.chars().any(char::is_uppercase));
        super::search::with_case_in(pat, ic, true, self)
    }

    /// How `:highlight` groups are resolved for these options.
    pub fn env(&self) -> Env {
        Env {
            light: self.background == Background::Light,
            gui: self.termguicolors,
        }
    }

    /// `validate_messagesopt` after `opt_strings_check`, then `did_set_messagesopt`: `hit-enter` or `wait` and `history` are
    /// required, `history` and `wait` are at most 10000, `maxheight` is a percentage.
    // shortcut: `maxheight`, `pager` and `timeout` (new in Neovim 0.13) are accepted and do nothing, port them with the message UI.
    fn set_messagesopt(&mut self, value: &str) -> Result<(), Cow<'static, str>> {
        opt_strings_check(value, SCHEMA_MOPT)?;
        let hit = opt_key(value, "hit-enter").is_some();
        let (wait, history) = (opt_key_num(value, "wait"), opt_key_num(value, "history"));
        if (!hit && wait.is_none()) || history.is_none() {
            return Err("E474: Invalid argument".into());
        }
        let history = history.unwrap_or(0);
        if history > 10_000
            || wait.unwrap_or(0) > 10_000
            || opt_key_num(value, "maxheight").unwrap_or(0) > 100
        {
            return Err("E474: Invalid argument".into());
        }
        (self.msg_hit_enter, self.msg_wait, self.msg_history) =
            (hit, wait.map(|n| n as usize), history as usize);
        self.mopt = value.to_string();
        Ok(())
    }

    fn flag(&mut self, name: &str) -> Option<&mut bool> {
        if let Some(OptDef::Bool(b)) = hidden(name) {
            self.hidden_flag = *b;
            return Some(&mut self.hidden_flag);
        }
        match name {
            "number" => Some(&mut self.number),
            "relativenumber" => Some(&mut self.relativenumber),
            "cursorline" => Some(&mut self.cursorline),
            "cursorcolumn" => Some(&mut self.cursorcolumn),
            "wrap" => Some(&mut self.wrap),
            "winfixheight" => Some(&mut self.winfixheight),
            "previewwindow" => Some(&mut self.previewwindow),
            "winfixwidth" => Some(&mut self.winfixwidth),
            "winfixbuf" => Some(&mut self.winfixbuf),
            "winpinned" => Some(&mut self.winpinned),
            "rightleft" => Some(&mut self.rightleft),
            "linebreak" => Some(&mut self.linebreak),
            "arabic" => Some(&mut self.arabic),
            "arabicshape" => Some(&mut self.arabicshape),
            "termbidi" => Some(&mut self.termbidi),
            "delcombine" => Some(&mut self.delcombine),
            "breakindent" => Some(&mut self.breakindent),
            "foldenable" => Some(&mut self.fold.enable),
            "expandtab" => Some(&mut self.expandtab),
            "autoindent" => Some(&mut self.autoindent),
            "smartindent" => Some(&mut self.smartindent),
            "copyindent" => Some(&mut self.copyindent),
            "preserveindent" => Some(&mut self.preserveindent),
            "cindent" => Some(&mut self.cindent),
            "infercase" => Some(&mut self.infercase),
            "follow" => Some(&mut self.follow),
            "smarttab" => Some(&mut self.smarttab),
            "startofline" => Some(&mut self.startofline),
            "hidden" => Some(&mut self.hidden),
            "autowrite" => Some(&mut self.autowrite),
            "autowriteall" => Some(&mut self.autowriteall),
            "write" => Some(&mut self.write),
            "confirm" => Some(&mut self.confirm),
            "writeany" => Some(&mut self.writeany),
            "scrollbind" => Some(&mut self.scrollbind),
            "cursorbind" => Some(&mut self.cursorbind),
            "diff" => Some(&mut self.diff),
            "modelineexpr" => Some(&mut self.modelineexpr),
            "tagbsearch" => Some(&mut self.tagbsearch),
            "tagrelative" => Some(&mut self.tagrelative),
            "tagstack" => Some(&mut self.tagstack),
            "showfulltag" => Some(&mut self.showfulltag),
            "fileignorecase" => Some(&mut self.fileignorecase),
            "cdhome" => Some(&mut self.cdhome),
            "errorbells" => Some(&mut self.errorbells),
            "autochdir" => Some(&mut self.autochdir),
            "lazyredraw" => Some(&mut self.lazyredraw),
            "ttyfast" => Some(&mut self.ttyfast),
            "mousemoveevent" => Some(&mut self.mousemoveevent),
            "emoji" => Some(&mut self.emoji),
            "paste" => Some(&mut self.paste),
            "modifiable" => Some(&mut self.modifiable),
            "readonly" => Some(&mut self.readonly),
            "swapfile" => Some(&mut self.swapfile),
            "splitbelow" => Some(&mut self.splitbelow),
            "splitright" => Some(&mut self.splitright),
            "list" => Some(&mut self.list),
            "smoothscroll" => Some(&mut self.smoothscroll),
            "ignorecase" => Some(&mut self.ignorecase),
            "smartcase" => Some(&mut self.smartcase),
            "hlsearch" => Some(&mut self.hlsearch),
            "incsearch" => Some(&mut self.incsearch),
            "wrapscan" => Some(&mut self.wrapscan),
            "gdefault" => Some(&mut self.gdefault),
            "joinspaces" => Some(&mut self.joinspaces),
            "tildeop" => Some(&mut self.tildeop),
            "shiftround" => Some(&mut self.shiftround),
            "magic" => Some(&mut self.magic),
            "termguicolors" => Some(&mut self.termguicolors),
            "showmode" => Some(&mut self.showmode),
            "showmatch" => Some(&mut self.showmatch),
            "autocomplete" => Some(&mut self.autocomplete),
            "autoread" => Some(&mut self.autoread),
            "visualbell" => Some(&mut self.visualbell),
            "showcmd" => Some(&mut self.showcmd),
            "ruler" => Some(&mut self.ruler),
            "more" => Some(&mut self.more),
            "wildmenu" => Some(&mut self.wildmenu),
            "equalalways" => Some(&mut self.equalalways),
            "wildignorecase" => Some(&mut self.wildignorecase),
            "timeout" => Some(&mut self.timeout),
            "ttimeout" => Some(&mut self.ttimeout),
            "modeline" => Some(&mut self.modeline),
            "modified" => Some(&mut self.modified),
            "buflisted" => Some(&mut self.buflisted),
            "endofline" => Some(&mut self.endofline),
            "fixendofline" => Some(&mut self.fixendofline),
            "binary" => Some(&mut self.binary),
            _ => None,
        }
    }

    /// `name=value` as `:set name?` shows it (effective colors included).
    pub(super) fn show(&self, name: &str) -> String {
        let on = |b: bool, n: &str| if b { n.to_string() } else { format!("no{n}") };
        match hidden(name) {
            Some(OptDef::Bool(b)) => return on(*b, name),
            Some(OptDef::Num(n)) => return format!("{name}={n}"),
            Some(OptDef::Str(v)) => return format!("{name}={v}"),
            _ => {}
        }
        match name {
            "number" => on(self.number, name),
            "relativenumber" => on(self.relativenumber, name),
            "cursorline" => on(self.cursorline, name),
            "cursorcolumn" => on(self.cursorcolumn, name),
            "colorcolumn" => format!("colorcolumn={}", self.colorcolumn),
            "wrap" => on(self.wrap, name),
            "winfixheight" => on(self.winfixheight, name),
            "previewwindow" => on(self.previewwindow, name),
            "winfixwidth" => on(self.winfixwidth, name),
            "winfixbuf" => on(self.winfixbuf, name),
            "winpinned" => on(self.winpinned, name),
            "rightleft" => on(self.rightleft, name),
            "rightleftcmd" => format!("rightleftcmd={}", self.rightleftcmd),
            "linebreak" => on(self.linebreak, name),
            "arabic" => on(self.arabic, name),
            "arabicshape" => on(self.arabicshape, name),
            "termbidi" => on(self.termbidi, name),
            "delcombine" => on(self.delcombine, name),
            "breakindent" => on(self.breakindent, name),
            "breakindentopt" => format!("breakindentopt={}", self.breakindentopt),
            "conceallevel" => format!("conceallevel={}", self.conceallevel),
            "concealcursor" => format!("concealcursor={}", self.concealcursor),
            "cursorlineopt" => format!("cursorlineopt={}", self.cursorlineopt),
            "winhighlight" => format!("winhighlight={}", self.winhighlight),
            "breakat" => format!("breakat={}", self.breakat),
            "foldenable" => on(self.fold.enable, name),
            "foldlevel" => format!("foldlevel={}", self.fold.level),
            "foldlevelstart" => format!("foldlevelstart={}", self.foldlevelstart),
            "foldmethod" => format!("foldmethod={}", self.fold.method),
            "foldminlines" => format!("foldminlines={}", self.fold.minlines),
            "foldnestmax" => format!("foldnestmax={}", self.fold.nestmax),
            "foldmarker" => format!("foldmarker={}", self.fold.marker),
            "foldignore" => format!("foldignore={}", self.fold.ignore),
            "foldexpr" => format!("foldexpr={}", self.fold.expr),
            "foldtext" => format!("foldtext={}", self.fold.text),
            "foldcolumn" => format!("foldcolumn={}", self.fold.column),
            "signcolumn" => format!("signcolumn={}", self.fold.signcolumn),
            "statuscolumn" => format!("statuscolumn={}", self.fold.statuscolumn),
            "eventignorewin" => format!("eventignorewin={}", self.fold.eventignorewin),
            "display" => format!("display={}", self.display),
            "encoding" => format!("encoding={}", self.encoding),
            "foldopen" => format!("foldopen={}", self.foldopen),
            "fillchars" => format!("fillchars={}", self.fillchars),
            "listchars" => format!("listchars={}", self.listchars),
            "showbreak" => format!("showbreak={}", self.showbreak),
            "virtualedit" => format!("virtualedit={}", self.ve),
            "foldclose" => format!("foldclose={}", self.foldclose),
            "expandtab" => on(self.expandtab, name),
            "infercase" => on(self.infercase, name),
            "follow" => on(self.follow, name),
            "smarttab" => on(self.smarttab, name),
            "startofline" => on(self.startofline, name),
            "hidden" => on(self.hidden, name),
            "autowrite" => on(self.autowrite, name),
            "autowriteall" => on(self.autowriteall, name),
            "write" => on(self.write, name),
            "confirm" => on(self.confirm, name),
            "writeany" => on(self.writeany, name),
            "scrollbind" => on(self.scrollbind, name),
            "cursorbind" => on(self.cursorbind, name),
            "diff" => on(self.diff, name),
            "modelineexpr" => on(self.modelineexpr, name),
            "tagbsearch" => on(self.tagbsearch, name),
            "tagrelative" => on(self.tagrelative, name),
            "tagstack" => on(self.tagstack, name),
            "showfulltag" => on(self.showfulltag, name),
            "fileignorecase" => on(self.fileignorecase, name),
            "cdhome" => on(self.cdhome, name),
            "errorbells" => on(self.errorbells, name),
            "autochdir" => on(self.autochdir, name),
            "lazyredraw" => on(self.lazyredraw, name),
            "ttyfast" => on(self.ttyfast, name),
            "mousemoveevent" => on(self.mousemoveevent, name),
            "emoji" => on(self.emoji, name),
            "mousetime" => format!("mousetime={}", self.mousetime),
            "writedelay" => format!("writedelay={}", self.writedelay),
            "maxmempattern" => format!("maxmempattern={}", self.maxmempattern),
            "ambiwidth" => format!("ambiwidth={}", self.ambiwidth),
            "paste" => on(self.paste, name),
            "casemap" => format!("casemap={}", self.casemap),
            "splitkeep" => format!("splitkeep={}", self.splitkeep),
            "maxfuncdepth" => format!("maxfuncdepth={}", self.maxfuncdepth),
            "maxcombine" => format!("maxcombine={}", self.maxcombine),
            "regexpengine" => format!("regexpengine={}", self.regexpengine),
            "helpheight" => format!("helpheight={}", self.helpheight),
            "synmaxcol" => format!("synmaxcol={}", self.synmaxcol),
            "taglength" => format!("taglength={}", self.taglength),
            "tags" => format!("tags={}", self.tags),
            "tagcase" => format!("tagcase={}", self.tagcase),
            "errorformat" => format!("errorformat={}", self.errorformat),
            "grepformat" => format!("grepformat={}", self.grepformat),
            "grepprg" => format!("grepprg={}", self.grepprg),
            "makeprg" => format!("makeprg={}", self.makeprg),
            "makeencoding" => format!("makeencoding={}", self.makeencoding),
            "makeef" => format!("makeef={}", self.makeef),
            "errorfile" => format!("errorfile={}", self.errorfile),
            "shellpipe" => format!("shellpipe={}", self.shellpipe),
            "shellredir" => format!("shellredir={}", self.shellredir),
            "shellquote" => format!("shellquote={}", self.shellquote),
            "quickfixtextfunc" => format!("quickfixtextfunc={}", self.quickfixtextfunc),
            "operatorfunc" => format!("operatorfunc={}", self.operatorfunc),
            "chistory" => format!("chistory={}", self.chistory),
            "lhistory" => format!("lhistory={}", self.fold.lhistory),
            "tagfunc" => format!("tagfunc={}", self.tagfunc),
            "modifiable" => on(self.modifiable, name),
            "readonly" => on(self.readonly, name),
            "swapfile" => on(self.swapfile, name),
            "splitbelow" => on(self.splitbelow, name),
            "splitright" => on(self.splitright, name),
            "softtabstop" => format!("softtabstop={}", self.softtabstop),
            "textwidth" => format!("textwidth={}", self.textwidth),
            "wrapmargin" => format!("wrapmargin={}", self.wrapmargin),
            "undolevels" => format!("undolevels={}", self.undolevels),
            "undoreload" => format!("undoreload={}", self.undoreload),
            "varsofttabstop" => format!("varsofttabstop={}", self.varsofttabstop),
            "numberwidth" => format!("numberwidth={}", self.numberwidth),
            "list" => on(self.list, name),
            "smoothscroll" => on(self.smoothscroll, name),
            "ignorecase" => on(self.ignorecase, name),
            "smartcase" => on(self.smartcase, name),
            "hlsearch" => on(self.hlsearch, name),
            "incsearch" => on(self.incsearch, name),
            "wrapscan" => on(self.wrapscan, name),
            "gdefault" => on(self.gdefault, name),
            "joinspaces" => on(self.joinspaces, name),
            "tildeop" => on(self.tildeop, name),
            "shiftround" => on(self.shiftround, name),
            "magic" => on(self.magic, name),
            "termguicolors" => on(self.termguicolors, name),
            "showmode" => on(self.showmode, name),
            "showmatch" => on(self.showmatch, name),
            "autocomplete" => on(self.autocomplete, name),
            "autoread" => on(self.autoread, name),
            "visualbell" => on(self.visualbell, name),
            "showcmd" => on(self.showcmd, name),
            "ruler" => on(self.ruler, name),
            "rulerformat" => format!("rulerformat={}", self.rulerformat),
            "showcmdloc" => format!("showcmdloc={}", self.showcmdloc),
            "busy" => format!("busy={}", self.busy),
            "statusline" => format!("statusline={}", self.statusline),
            "winbar" => format!("winbar={}", self.winbar),
            "more" => on(self.more, name),
            "wildmenu" => on(self.wildmenu, name),
            "equalalways" => on(self.equalalways, name),
            "mouse" => format!("mouse={}", self.mouse),
            "mousescroll" => format!("mousescroll={}", self.mousescroll),
            "eadirection" => format!("eadirection={}", self.eadirection),
            "whichwrap" => format!("whichwrap={}", self.whichwrap),
            "winheight" => format!("winheight={}", self.winheight),
            "winminheight" => format!("winminheight={}", self.winminheight),
            "winwidth" => format!("winwidth={}", self.winwidth),
            "winminwidth" => format!("winminwidth={}", self.winminwidth),
            "wildignorecase" => on(self.wildignorecase, name),
            "timeout" => on(self.timeout, name),
            "ttimeout" => on(self.ttimeout, name),
            "timeoutlen" => format!("timeoutlen={}", self.timeoutlen),
            "ttimeoutlen" => format!("ttimeoutlen={}", self.ttimeoutlen),
            "maxmapdepth" => format!("maxmapdepth={}", self.maxmapdepth),
            "updatetime" => format!("updatetime={}", self.updatetime),
            "updatecount" => format!("updatecount={}", self.updatecount),
            "iminsert" => format!("iminsert={}", self.iminsert),
            "imsearch" => format!("imsearch={}", self.imsearch),
            "modeline" => on(self.modeline, name),
            "modified" => on(self.dirty, name),
            "buflisted" => on(self.buflisted, name),
            "endofline" => on(self.endofline, name),
            "fixendofline" => on(self.fixendofline, name),
            "binary" => on(self.binary, name),
            "modelines" => format!("modelines={}", self.modelines),
            "fileformat" => format!("fileformat={}", self.fileformat),
            "wildmode" => format!("wildmode={}", self.wildmode),
            "wildoptions" => format!("wildoptions={}", self.wildoptions),
            "jumpoptions" => format!("jumpoptions={}", self.jumpoptions),
            "switchbuf" => format!("switchbuf={}", self.switchbuf),
            "scrollopt" => format!("scrollopt={}", self.scrollopt),
            "diffopt" => format!("diffopt={}", self.diffopt),
            "diffexpr" => format!("diffexpr={}", self.diffexpr),
            "patchexpr" => format!("patchexpr={}", self.patchexpr),
            "diffanchors" => format!("diffanchors={}", self.diffanchors),
            "viewdir" => format!("viewdir={}", self.viewdir),
            "undodir" => format!("undodir={}", self.undodir),
            "directory" => format!("directory={}", self.directory),
            "shada" => format!("shada={}", self.shada),
            "shadafile" => format!("shadafile={}", self.shadafile),
            "viewoptions" => format!("viewoptions={}", self.viewoptions),
            "sessionoptions" => format!("sessionoptions={}", self.sessionoptions),
            "shell" => format!("shell={}", self.shell),
            "runtimepath" => format!("runtimepath={}", self.runtimepath),
            "verbosefile" => format!("verbosefile={}", self.verbosefile),
            "bufhidden" => format!("bufhidden={}", self.bufhidden),
            "isfname" => format!("isfname={}", self.isfname),
            "isident" => format!("isident={}", self.isident),
            "iskeyword" => format!("iskeyword={}", self.iskeyword),
            "suffixes" => format!("suffixes={}", self.suffixes),
            "path" => format!("path={}", self.path),
            "complete" => format!("complete={}", self.complete),
            "completeopt" => format!("completeopt={}", self.completeopt),
            "dictionary" => format!("dictionary={}", self.dictionary),
            "thesaurus" => format!("thesaurus={}", self.thesaurus),
            "thesaurusfunc" => format!("thesaurusfunc={}", self.thesaurusfunc),
            "findfunc" => format!("findfunc={}", self.findfunc),
            "suffixesadd" => format!("suffixesadd={}", self.suffixesadd),
            "includeexpr" => format!("includeexpr={}", self.includeexpr),
            "formatexpr" => format!("formatexpr={}", self.formatexpr),
            "formatprg" => format!("formatprg={}", self.formatprg),
            "equalprg" => format!("equalprg={}", self.equalprg),
            "keywordprg" => format!("keywordprg={}", self.keywordprg),
            "indentexpr" => format!("indentexpr={}", self.indentexpr),
            "indentkeys" => format!("indentkeys={}", self.indentkeys),
            "autoindent" => on(self.autoindent, name),
            "smartindent" => on(self.smartindent, name),
            "copyindent" => on(self.copyindent, name),
            "preserveindent" => on(self.preserveindent, name),
            "cindent" => on(self.cindent, name),
            "cinkeys" => format!("cinkeys={}", self.cinkeys),
            "cinoptions" => format!("cinoptions={}", self.cinoptions),
            "cinwords" => format!("cinwords={}", self.cinwords),
            "cinscopedecls" => format!("cinscopedecls={}", self.cinscopedecls),
            "shortmess" => format!("shortmess={}", self.shortmess),
            "cpoptions" => format!("cpoptions={}", self.cpoptions),
            "wildignore" => format!("wildignore={}", self.wildignore),
            "cdpath" => format!("cdpath={}", self.cdpath),
            "eventignore" => format!("eventignore={}", self.eventignore),
            "wildchar" => format!("wildchar={}", key_name(self.wildchar)),
            "wildcharm" => format!("wildcharm={}", key_name(self.wildcharm)),
            "pumheight" => format!("pumheight={}", self.pumheight),
            "pumwidth" => format!("pumwidth={}", self.pumwidth),
            "pummaxwidth" => format!("pummaxwidth={}", self.pummaxwidth),
            "pumblend" => format!("pumblend={}", self.pumblend),
            "pumborder" => format!("pumborder={}", self.pumborder),
            "completeitemalign" => format!("completeitemalign={}", self.completeitemalign),
            "cedit" => format!("cedit={}", self.cedit),
            "laststatus" => format!("laststatus={}", self.laststatus),
            "showtabline" => format!("showtabline={}", self.showtabline),
            "tabpagemax" => format!("tabpagemax={}", self.tabpagemax),
            "tabline" => format!("tabline={}", self.tabline),
            "tabclose" => format!("tabclose={}", self.tabclose),
            "cmdwinheight" => format!("cmdwinheight={}", self.cmdwinheight),
            "previewheight" => format!("previewheight={}", self.previewheight),
            "inccommand" => format!("inccommand={}", self.inccommand),
            "redrawtime" => format!("redrawtime={}", self.redrawtime),
            "cmdheight" => format!("cmdheight={}", self.cmdheight),
            "lines" => format!("lines={}", self.lines),
            "columns" => format!("columns={}", self.columns),
            "buftype" => format!("buftype={}", self.buftype),
            "messagesopt" => format!("messagesopt={}", self.mopt),
            "guicursor" => format!("guicursor={}", self.guicursor),
            "tabstop" => format!("tabstop={}", self.tabstop),
            "vartabstop" => format!("vartabstop={}", self.vartabstop),
            "shiftwidth" => format!("shiftwidth={}", self.shiftwidth),
            "scrolloff" => format!("scrolloff={}", self.scrolloff),
            "scrolloffpad" => format!("scrolloffpad={}", self.scrolloffpad),
            "sidescrolloff" => format!("sidescrolloff={}", self.sidescrolloff),
            "sidescroll" => format!("sidescroll={}", self.sidescroll),
            "scrolljump" => format!("scrolljump={}", self.scrolljump),
            "window" => format!("window={}", self.window),
            "scroll" => format!("scroll={}", self.scroll),
            "report" => format!("report={}", self.report),
            "maxsearchcount" => format!("maxsearchcount={}", self.maxsearchcount),
            "history" => format!("history={}", self.history),
            "matchtime" => format!("matchtime={}", self.matchtime),
            "autocompletedelay" => format!("autocompletedelay={}", self.autocompletedelay),
            "autocompletetimeout" => format!("autocompletetimeout={}", self.autocompletetimeout),
            "completetimeout" => format!("completetimeout={}", self.completetimeout),
            "belloff" => format!("belloff={}", self.belloff),
            "debug" => format!("debug={}", self.debug),
            "backspace" => format!("backspace={}", self.backspace),
            "mousemodel" => format!("mousemodel={}", self.mousemodel),
            "selectmode" => format!("selectmode={}", self.selectmode),
            "keymodel" => format!("keymodel={}", self.keymodel),
            "selection" => format!("selection={}", self.selection.name()),
            "matchpairs" => format!("matchpairs={}", self.matchpairs),
            "nrformats" => format!("nrformats={}", self.nrformats),
            "keymap" => format!("keymap={}", self.keymap),
            "verbose" => format!("verbose={}", self.verbose),
            "background" => format!(
                "background={}",
                if self.background == Background::Dark {
                    "dark"
                } else {
                    "light"
                }
            ),
            "compactat" => format!("compactat={}", self.compactat),
            "filetype" => format!("filetype={}", self.filetype),
            "commentstring" => format!("commentstring={}", self.commentstring),
            "completefunc" => format!("completefunc={}", self.completefunc),
            "omnifunc" => format!("omnifunc={}", self.omnifunc),
            "comments" => format!("comments={}", self.comments),
            "formatoptions" => format!("formatoptions={}", self.formatoptions),
            "quoteescape" => format!("quoteescape={}", self.quoteescape),
            "formatlistpat" => format!("formatlistpat={}", self.formatlistpat),
            _ => unreachable!("every option name of `long` is shown"),
        }
    }

    /// `set_option` of a value that `:set` took whole (it may hold blanks): its checks (`validate_num_option`'s are `validate_num`) and
    /// what Neovim's `did_set_*` callbacks say; the option keeps its value on an error.
    fn set_value(&mut self, name: &str, value: &str) -> Result<(), Cow<'static, str>> {
        let long_name = long(name).ok_or("E518: Unknown option")?;
        let r = self.set_value_inner(long_name, value);
        // An option that kept its value is not written to the global values of the window (`Editor::win_out`).
        if r.is_ok() {
            self.touched.push(long_name);
        }
        // (A value of 'winhighlight' refused is not written either, but the namespace it would have filled is spoilt.)
        if long_name == "winhighlight" {
            self.winhl_dead = r.is_err() && !self.winhighlight.is_empty();
        }
        r
    }

    fn set_value_inner(
        &mut self,
        name: &'static str,
        value: &str,
    ) -> Result<(), Cow<'static, str>> {
        let invalid = || Cow::Borrowed("E474: Invalid argument");
        // `set_option`: an immutable option takes only the value it has.
        if hidden(name).is_some() {
            return if self.show(name).split_once('=').map(|x| x.1) == Some(value) {
                Ok(())
            } else {
                Err(E_UNSUPPORTED.into())
            };
        }
        match name {
            "tabstop" => self.tabstop = value.parse().map_err(|_| invalid())?,
            "vartabstop" | "varsofttabstop" => {
                // `did_set_vartabstop`: digits and commas, a comma only after a digit; then `tabstop_set`.
                if !(value.is_empty() || value == "0") {
                    let b = value.as_bytes();
                    if b.iter().enumerate().any(|(i, &c)| {
                        !(c.is_ascii_digit() || (c == b',' && i > 0 && b[i - 1] != b','))
                    }) {
                        return Err(invalid());
                    }
                }
                match tabstop_set(value) {
                    Ok(stops) if name == "vartabstop" => {
                        (self.vartabstop, self.vts_array) = (value.to_string(), stops)
                    }
                    Ok(stops) => {
                        (self.varsofttabstop, self.vsts_array) = (value.to_string(), stops)
                    }
                    // (`validate_vartabstop` returns the message of `tabstop_set`: `do_set` puts the argument after it.)
                    Err(m) => return Err(m.into()),
                }
            }
            // Any number that fits 32 bits: a negative one is 'shiftwidth'.
            "softtabstop" => self.softtabstop = value.parse().map_err(|_| invalid())?,
            "textwidth" => self.textwidth = value.parse().map_err(|_| invalid())?,
            "wrapmargin" => self.wrapmargin = value.parse().map_err(|_| invalid())?,
            "undolevels" => self.undolevels = value.parse().map_err(|_| invalid())?,
            "undoreload" => self.undoreload = value.parse().map_err(|_| invalid())?,
            "background" => {
                opt_strings_flags(value, &["light", "dark"], false)?;
                self.background = if value == "dark" {
                    Background::Dark
                } else {
                    Background::Light
                };
            }
            "compactat" => self.compactat = value.parse().map_err(|_| invalid())?,
            "commentstring" => self.commentstring = value.to_string(),
            "completefunc" => self.completefunc = value.to_string(),
            "omnifunc" => self.omnifunc = value.to_string(),
            "quoteescape" => self.quoteescape = value.to_string(),
            "formatlistpat" => self.formatlistpat = value.to_string(),
            // `did_set_comments`: flags (`COM_ALL`, digits, `-`), a colon, then a string that is not empty. As in C, a flag error is
            // overwritten by `E525` when a comma follows the char after it.
            "comments" => {
                let b = value.as_bytes();
                let at = |i: usize| b.get(i).copied().unwrap_or(0);
                let mut s = 0;
                while at(s) != 0 {
                    let mut err: Option<String> = None;
                    while at(s) != 0 && at(s) != b':' {
                        if !b"nbsmexflrO".contains(&at(s))
                            && !at(s).is_ascii_digit()
                            && at(s) != b'-'
                        {
                            err = Some(format!("E539: Illegal character <{}>", at(s) as char));
                            break;
                        }
                        s += 1;
                    }
                    let c = at(s);
                    s += 1;
                    if c == 0 {
                        err = Some("E524: Missing colon".into());
                    } else if at(s) == b',' || at(s) == 0 {
                        err = Some("E525: Zero length string".into());
                    }
                    if let Some(e) = err {
                        return Err(e.into());
                    }
                    while at(s) != 0 && at(s) != b',' {
                        s += usize::from(at(s) == b'\\' && at(s + 1) != 0);
                        s += 1;
                    }
                    s += usize::from(at(s) == b',');
                    while at(s) == b' ' {
                        s += 1;
                    }
                }
                self.comments = value.to_string();
            }
            // `did_set_formatoptions`: `did_set_option_listflag` with `FO_ALL`.
            "formatoptions" => {
                if let Some(c) = value
                    .chars()
                    .find(|c| !"tcro/q2vlb1mMBn,aw]jp".contains(*c))
                {
                    return Err(format!("E539: Illegal character <{c}>").into());
                }
                self.formatoptions = value.to_string();
            }
            // `valid_filetype`: letters, digits and `.-_`.
            "filetype" => {
                self.filetype = value
                    .bytes()
                    .all(|c| c.is_ascii_alphanumeric() || b".-_".contains(&c))
                    .then(|| value.to_string())
                    .ok_or_else(invalid)?
            }
            "shiftwidth" => self.shiftwidth = value.parse().map_err(|_| invalid())?,
            "scrolloff" => self.scrolloff = value.parse().map_err(|_| invalid())?,
            "scrolloffpad" => self.scrolloffpad = value.parse().map_err(|_| invalid())?,
            "sidescrolloff" => self.sidescrolloff = value.parse().map_err(|_| invalid())?,
            "sidescroll" => self.sidescroll = value.parse().map_err(|_| invalid())?,
            "scrolljump" => self.scrolljump = value.parse().map_err(|_| invalid())?,
            "window" => {
                // `did_set_window`: out of the screen it is `Rows - 1`.
                let n: isize = value.parse().map_err(|_| invalid())?;
                let rows = self.term_rows.max(2);
                (self.window, self.window_set) = (
                    if n < 1 || n as usize >= rows {
                        rows - 1
                    } else {
                        n as usize
                    },
                    true,
                );
            }
            "scroll" => self.scroll = value.parse().map_err(|_| invalid())?,
            "report" => self.report = value.parse().map_err(|_| invalid())?,
            "maxfuncdepth" => self.maxfuncdepth = value.parse().map_err(|_| invalid())?,
            "maxcombine" => self.maxcombine = value.parse().map_err(|_| invalid())?,
            "regexpengine" => self.regexpengine = value.parse().map_err(|_| invalid())?,
            "helpheight" => self.helpheight = value.parse().map_err(|_| invalid())?,
            "mousetime" => self.mousetime = value.parse().map_err(|_| invalid())?,
            "writedelay" => self.writedelay = value.parse().map_err(|_| invalid())?,
            "maxmempattern" => self.maxmempattern = value.parse().map_err(|_| invalid())?,
            // `validate_str_generic` over the enum; `did_set_ambiwidth`: `check_chars_options` with the new widths.
            "ambiwidth" => {
                opt_strings_flags(value, &["single", "double"], false)?;
                self.check_chars_with(value == "double", self.emoji)?;
                self.ambiwidth = value.to_string();
            }
            "synmaxcol" => self.synmaxcol = value.parse().map_err(|_| invalid())?,
            // `validate_str_generic` over the schema: `internal`, `keepascii`.
            "casemap" => {
                self.casemap = opt_strings_flags(value, &["internal", "keepascii"], true)
                    .map(|()| value.to_string())?
            }
            "maxsearchcount" => self.maxsearchcount = value.parse().map_err(|_| invalid())?,
            "history" => self.history = value.parse().map_err(|_| invalid())?,
            "matchtime" => self.matchtime = value.parse().map_err(|_| invalid())?,
            "autocompletedelay" => self.autocompletedelay = value.parse().map_err(|_| invalid())?,
            "autocompletetimeout" => {
                self.autocompletetimeout = value.parse().map_err(|_| invalid())?
            }
            "completetimeout" => self.completetimeout = value.parse().map_err(|_| invalid())?,
            // `did_set_backspace`: `indent`, `eol`, `start` and `nostop`.
            "backspace" => {
                // `validate_backspace`: the legacy number `2` (only its first char is looked at).
                if value.starts_with(|c: char| c.is_ascii_digit()) {
                    if !value.starts_with('2') {
                        return Err(invalid());
                    }
                } else {
                    opt_strings_flags(value, &["indent", "eol", "start", "nostop"], true)?;
                }
                self.backspace = value.to_string();
            }
            // `did_set_mousemodel`: one of the values of `opt_mousem_values`.
            "mousemodel" => {
                opt_strings_flags(value, &["extend", "popup", "popup_setpos"], false)?;
                self.mousemodel = value.to_string();
            }
            // `did_set_selectmode`, `did_set_keymodel`: comma separated words of `opt_slm_values` and `opt_km_values`.
            "selectmode" | "keymodel" => {
                let allowed: &[&str] = if name == "selectmode" {
                    &["mouse", "key", "cmd"]
                } else {
                    &["startsel", "stopsel"]
                };
                opt_strings_flags(value, allowed, true)?;
                if name == "selectmode" {
                    self.selectmode = value.to_string();
                } else {
                    self.keymodel = value.to_string();
                }
            }
            // `validate_str_generic` over the schema.
            "debug" => {
                opt_strings_flags(value, &["msg", "throw", "beep"], true)?;
                self.debug = value.to_string();
            }
            // `did_set_belloff`: the values of `opt_bo_values`.
            "belloff" => {
                const VALUES: [&str; 20] = [
                    "all",
                    "backspace",
                    "cursor",
                    "complete",
                    "copy",
                    "ctrlg",
                    "error",
                    "esc",
                    "ex",
                    "hangul",
                    "insertmode",
                    "lang",
                    "mess",
                    "showmatch",
                    "operator",
                    "register",
                    "shell",
                    "spell",
                    "term",
                    "wildmode",
                ];
                opt_strings_flags(value, &VALUES, true)?;
                self.belloff = value.to_string();
            }
            "selection" => {
                opt_strings_flags(value, &["inclusive", "exclusive", "old"], false)?;
                self.selection = Selection::parse(value).ok_or_else(invalid)?;
            }
            // `did_set_matchpairs`: `x:y` pairs (each a char, a colon, a char) separated by commas.
            // `did_set_keymap` loads the keymap after the assignment (`Editor::did_set_keymap`).
            "keymap" => self.keymap = value.to_string(),
            "nrformats" => {
                opt_strings_flags(
                    value,
                    &["bin", "octal", "hex", "alpha", "unsigned", "blank"],
                    true,
                )?;
                self.nrformats = value.to_string();
            }
            "matchpairs" => {
                let mut chars = value.chars().peekable();
                while chars.peek().is_some() {
                    let (a, colon, b, sep) =
                        (chars.next(), chars.next(), chars.next(), chars.next());
                    if a.is_none()
                        || colon != Some(':')
                        || b.is_none()
                        || !matches!(sep, None | Some(','))
                    {
                        return Err(invalid());
                    }
                    if sep.is_none() {
                        break;
                    }
                }
                self.matchpairs = value.to_string();
            }
            "verbose" => self.verbose = value.parse().map_err(|_| invalid())?,
            "messagesopt" => self.set_messagesopt(value)?,
            "guicursor" => {
                self.cursor_shapes =
                    super::cursor::parse(value, &mut self.new_groups).map_err(Cow::Borrowed)?;
                self.guicursor = value.to_string();
            }
            "cpoptions" => {
                // `did_set_cpoptions`: every char is one of `CPO_VI`.
                if let Some(c) = value
                    .chars()
                    .find(|c| !"aAbBcCdDeEfFiIJKlLmMnoOpPqrRsStuvWxXyZ$!%+>;~_".contains(*c))
                {
                    return Err(format!("E539: Illegal character <{c}>").into());
                }
                self.cpoptions = value.to_string();
            }
            "shortmess" => {
                // `did_set_option_listflag`: each char must be a flag.
                if let Some(c) = value.chars().find(|c| !SHM_ALL.contains(*c)) {
                    return Err(format!("E539: Illegal character <{c}>").into());
                }
                self.shortmess = value.to_string();
            }
            "wildmode" => {
                self.wildmode = super::wild::valid_mode(value)
                    .then(|| value.to_string())
                    .ok_or_else(invalid)?
            }
            "shell" => self.shell = value.to_string(),
            "runtimepath" => self.runtimepath = value.to_string(),
            "verbosefile" => self.verbosefile = value.to_string(),
            "bufhidden" => {
                self.bufhidden =
                    opt_strings_flags(value, &["", "hide", "unload", "delete", "wipe"], false)
                        .map(|()| value.to_string())?
            }
            // `did_set_isopt`: `buf_init_chartab` refuses a bad list.
            "isident" => {
                let mut tab = [false; 256];
                if !super::wordclass::parse_isopt(value, &mut tab) {
                    return Err(invalid());
                }
                self.isident = value.to_string();
            }
            "isfname" => {
                self.isfname = super::script::isfname_table(value)
                    .is_some()
                    .then(|| value.to_string())
                    .ok_or_else(invalid)?
            }
            "suffixes" => self.suffixes = value.to_string(),
            "path" => self.path = value.to_string(),
            "complete" => {
                did_set_complete(value)?;
                self.complete = value.to_string();
            }
            // `did_set_completeopt`: the values of `opt_cot_values`.
            "completeopt" => {
                // shortcut: `pathopt` and `preselect` are accepted and do nothing yet, port them with the completion of 0.13.
                const VALUES: [&str; 13] = [
                    "fuzzy",
                    "longest",
                    "menu",
                    "menuone",
                    "nearest",
                    "noinsert",
                    "noselect",
                    "nosort",
                    "pathopt",
                    "popup",
                    "preinsert",
                    "preselect",
                    "preview",
                ];
                opt_strings_flags(value, &VALUES, true)?;
                self.completeopt = value.to_string();
            }
            "suffixesadd" => self.suffixesadd = value.to_string(),
            "includeexpr" => self.includeexpr = value.to_string(),
            "formatexpr" => self.formatexpr = value.to_string(),
            "formatprg" => self.formatprg = value.to_string(),
            "equalprg" => self.equalprg = value.to_string(),
            "keywordprg" => self.keywordprg = value.to_string(),
            "indentexpr" => self.indentexpr = value.to_string(),
            "indentkeys" => self.indentkeys = value.to_string(),
            "cinkeys" => self.cinkeys = value.to_string(),
            "cinoptions" => self.cinoptions = value.to_string(),
            "cinwords" => self.cinwords = value.to_string(),
            "cinscopedecls" => self.cinscopedecls = value.to_string(),
            // `check_illegal_path_names` (`kOptFlagNDname`): no wildcards and no chars a file name seldom has.
            "dictionary" | "thesaurus"
                if value.contains(['*', '?', '[', '|', ';', '&', '<', '>', '\r', '\n']) =>
            {
                return Err(invalid());
            }
            "dictionary" => self.dictionary = value.to_string(),
            "thesaurus" => self.thesaurus = value.to_string(),
            "thesaurusfunc" => self.thesaurusfunc = value.to_string(),
            "findfunc" => self.findfunc = value.to_string(),
            "tags" => self.tags = value.to_string(),
            "errorformat" => self.errorformat = value.to_string(),
            "grepformat" => self.grepformat = value.to_string(),
            "grepprg" => self.grepprg = value.to_string(),
            "makeprg" => self.makeprg = value.to_string(),
            // `did_set_encoding`: `enc_canonize` of the value.
            "makeencoding" => self.makeencoding = enc_canonize(value),
            "makeef" => self.makeef = value.to_string(),
            "errorfile" => self.errorfile = value.to_string(),
            "shellpipe" => self.shellpipe = value.to_string(),
            "shellredir" => self.shellredir = value.to_string(),
            "shellquote" => self.shellquote = value.to_string(),
            "quickfixtextfunc" => self.quickfixtextfunc = value.to_string(),
            "operatorfunc" => self.operatorfunc = value.to_string(),
            "chistory" => self.chistory = value.parse().map_err(|_| invalid())?,
            "lhistory" => self.fold.lhistory = value.parse().map_err(|_| invalid())?,
            // `did_set_tagcase`: the values of `opt_tc_values`; an empty local value is the global one (`set_one` refuses an empty global one).
            "tagcase" => {
                if !value.is_empty() {
                    opt_strings_flags(value, TAGCASE_VALUES, false)?;
                }
                self.tagcase = value.to_string();
            }
            "tagfunc" => self.tagfunc = value.to_string(),
            "taglength" => self.taglength = value.parse().map_err(|_| invalid())?,
            // `did_set_iskeyword`: `buf_init_chartab` refuses a bad list and the option keeps its value.
            "iskeyword" => {
                self.kw = super::wordclass::Chartab::parse(value).ok_or_else(invalid)?;
                self.iskeyword = value.to_string();
            }
            "viewdir" => self.viewdir = value.to_string(),
            "undodir" => self.undodir = value.to_string(),
            "directory" => self.directory = value.to_string(),
            "shada" => {
                check_shada(value)?;
                self.shada = value.to_string();
            }
            "shadafile" => self.shadafile = value.to_string(),
            // `did_set_str_generic` with the values of 'sessionoptions'.
            "viewoptions" => {
                self.viewoptions =
                    opt_strings_flags(value, SESSION_VALUES, true).map(|()| value.to_string())?
            }
            // `did_set_sessionoptions`: "sesdir" and "curdir" together are refused.
            "sessionoptions" => {
                opt_strings_flags(value, SESSION_VALUES, true)?;
                let ok = !(value.split(',').any(|f| f == "curdir")
                    && value.split(',').any(|f| f == "sesdir"));
                self.sessionoptions = ok.then(|| value.to_string()).ok_or_else(invalid)?
            }
            "jumpoptions" => {
                self.jumpoptions = opt_strings_flags(value, &["stack", "view", "clean"], true)
                    .map(|()| value.to_string())?
            }
            "scrollopt" => {
                self.scrollopt = opt_strings_flags(value, &["ver", "hor", "jump"], true)
                    .map(|()| value.to_string())?
            }
            // `did_set_diffopt`: `diffopt_changed` refuses what it cannot parse (it is applied by `Editor::diffopt_changed`).
            "diffopt" => {
                opt_strings_check(value, SCHEMA_DIP)?;
                self.diffopt = super::diff::parse_diffopt(value)
                    .map(|_| value.to_string())
                    .ok_or_else(invalid)?;
            }
            "diffexpr" => self.diffexpr = value.to_string(),
            "patchexpr" => self.patchexpr = value.to_string(),
            // `did_set_diffanchors`: `parse_diffanchors(check_only)` refuses what are not addresses (they are looked for by the diff).
            "diffanchors" => {
                match super::diff::check_diffanchors(value, self.addr_lines, self.magic) {
                    Ok(()) => self.diffanchors = value.to_string(),
                    Err(m) => {
                        if let Some(m) = m {
                            self.first_error.get_or_insert(m);
                        }
                        return Err(invalid());
                    }
                }
            }
            "switchbuf" => {
                self.switchbuf = opt_strings_flags(
                    value,
                    &["useopen", "usetab", "split", "newtab", "vsplit", "uselast"],
                    true,
                )
                .map(|()| value.to_string())?
            }
            "wildoptions" => {
                self.wildoptions =
                    opt_strings_flags(value, &["fuzzy", "tagfile", "pum", "exacttext"], true)
                        .map(|()| value.to_string())?
            }
            "wildignore" => self.wildignore = value.to_string(),
            "cdpath" => self.cdpath = value.to_string(),
            // `did_set_eventignore`: `check_ei`.
            "eventignore" => {
                self.eventignore = super::script::autocmd::check_ei(value, false)
                    .then(|| value.to_string())
                    .ok_or_else(invalid)?
            }
            "eventignorewin" => {
                self.fold.eventignorewin = super::script::autocmd::check_ei(value, true)
                    .then(|| value.to_string())
                    .ok_or_else(invalid)?
            }
            // `did_set_wildchar`: keys that would not work as a completion key.
            "wildchar" | "wildcharm" => {
                let n: i64 = value.parse().map_err(|_| invalid())?;
                if matches!(n, 3 | 10 | 13 | K_KENTER) {
                    return Err(invalid());
                }
                if name == "wildchar" {
                    self.wildchar = n
                } else {
                    self.wildcharm = n
                }
            }
            // `did_set_cedit`: a key that is not a printable char.
            "cedit" => {
                if !value.is_empty() {
                    let n = string_to_key(value);
                    if n == 0 || key_is_printable(n) {
                        return Err(invalid());
                    }
                }
                self.cedit = value.to_string();
            }
            // `did_set_option_listflag` with `MOUSE_ALL`.
            "mouse" => {
                if let Some(c) = value.chars().find(|c| !"anvichr".contains(*c)) {
                    return Err(format!("E539: Illegal character <{c}>").into());
                }
                self.mouse = value.to_string();
            }
            "splitkeep" => {
                // `opt_spk_values`
                opt_strings_flags(value, &["cursor", "screen", "topline"], false)?;
                self.splitkeep = value.to_string();
            }
            "eadirection" => {
                // `opt_ead_values`
                opt_strings_flags(value, &["both", "ver", "hor"], false)?;
                self.eadirection = value.to_string();
            }
            // `did_set_whichwrap`: `did_set_option_listflag` with `WW_ALL` and the comma.
            "whichwrap" => {
                if let Some(c) = value.chars().find(|c| !"bshl<>[]~,".contains(*c)) {
                    return Err(format!("E539: Illegal character <{c}>").into());
                }
                self.whichwrap = value.to_string();
            }
            "mousescroll" => {
                // `validate_mousescroll`: at least one direction is required, even if its count is zero.
                opt_strings_check(value, SCHEMA_MOUSESCROLL)?;
                if opt_key(value, "hor").is_none() && opt_key(value, "ver").is_none() {
                    return Err(invalid());
                }
                self.mousescroll = value.to_string();
            }
            "numberwidth" => self.numberwidth = value.parse().map_err(|_| invalid())?,
            "foldlevel" => self.fold.level = value.parse().map_err(|_| invalid())?,
            "foldlevelstart" => self.foldlevelstart = value.parse().map_err(|_| invalid())?,
            "foldminlines" => self.fold.minlines = value.parse().map_err(|_| invalid())?,
            "foldnestmax" => self.fold.nestmax = value.parse().map_err(|_| invalid())?,
            "foldmethod" => {
                self.fold.method = opt_strings_flags(
                    value,
                    &["manual", "expr", "marker", "indent", "syntax", "diff"],
                    false,
                )
                .map(|()| value.to_string())?
            }
            // `did_set_foldmarker`: a comma, with something on both sides of it.
            "foldmarker" => {
                let Some(p) = value.find(',') else {
                    return Err("E536: Comma required".into());
                };
                if p == 0 || p + 1 == value.len() {
                    return Err(invalid());
                }
                self.fold.marker = value.to_string();
            }
            "foldignore" => self.fold.ignore = value.to_string(),
            "foldexpr" => self.fold.expr = value.to_string(),
            "foldtext" => self.fold.text = value.to_string(),
            // `did_set_statuscolumn`: `check_stl_option`, unless the value starts with "%!" (an expression that gives the format).
            // `did_set_statusline`, `did_set_rulerformat`: `check_stl_option`, unless the value starts with "%!"; a 'rulerformat' that starts
            // with `%99(` gives the width of the ruler.
            // `did_set_winbar`: `check_stl_option`, unless the value starts with "%!".
            "winbar" => {
                if !value.starts_with("%!")
                    && let Some(m) = super::stl::check_stl_option(value)
                {
                    self.touched.pop();
                    return Err(m.into());
                }
                self.winbar = value.to_string();
            }
            "statusline" | "rulerformat" => {
                let ruf = name == "rulerformat";
                if ruf {
                    self.ru_wid = 0;
                }
                if !value.starts_with("%!")
                    && let Some(m) = super::stl::check_stl_option(value)
                {
                    // A value that is refused leaves the window's own one alone (`win_out` looks at `touched`).
                    self.touched.pop();
                    return Err(m.into());
                }
                // An empty 'rulerformat' is its default (it is global only).
                let value = if ruf && value.is_empty() {
                    DEFAULT_RULERFORMAT
                } else {
                    value
                };
                if ruf {
                    let r = value.strip_prefix('%').unwrap_or("");
                    let r = r.strip_prefix('-').unwrap_or(r);
                    let digits = r.bytes().take_while(u8::is_ascii_digit).count();
                    if digits > 0 && r[digits..].starts_with('(') {
                        self.ru_wid = r[..digits].parse().unwrap_or(0);
                    }
                    self.rulerformat = value.to_string();
                } else {
                    self.statusline = value.to_string();
                }
            }
            "showcmdloc" => {
                self.showcmdloc =
                    opt_strings_flags(value, &["last", "statusline", "tabline"], false)
                        .map(|()| value.to_string())?
            }
            "statuscolumn" => {
                if !(value.starts_with("%!"))
                    && let Some(m) = super::stl::check_stl_option(value)
                {
                    return Err(m.into());
                }
                self.fold.statuscolumn = value.to_string();
            }
            // `did_set_signcolumn`: `check_signcolumn`.
            "signcolumn" => {
                if !signcolumn_valid(value) {
                    return Err(invalid());
                }
                self.fold.signcolumn = value.to_string();
            }
            "foldcolumn" => {
                let ok = [
                    "auto", "auto:1", "auto:2", "auto:3", "auto:4", "auto:5", "auto:6", "auto:7",
                    "auto:8", "auto:9", "0", "1", "2", "3", "4", "5", "6", "7", "8", "9",
                ];
                self.fold.column =
                    opt_strings_flags(value, &ok, false).map(|()| value.to_string())?;
            }
            // `did_set_showbreak`: every char takes one cell and is printable.
            "showbreak" => {
                if value
                    .chars()
                    .any(|c| c.is_control() || super::render::str_width(&c.to_string()) != 1)
                {
                    self.touched.pop();
                    return Err("E595: 'showbreak' contains unprintable or wide character".into());
                }
                self.showbreak = value.to_string();
            }
            "virtualedit" => {
                if let Err(e) = opt_strings_flags(
                    value,
                    &["block", "insert", "all", "onemore", "none", "NONE"],
                    true,
                ) {
                    self.touched.pop();
                    return Err(e);
                }
                self.ve = value.to_string();
            }
            "fillchars" => {
                // A value that is refused leaves the window's own one alone (`win_out` looks at `touched`).
                if let Err(e) = check_fillchars(value) {
                    self.touched.pop();
                    return Err(e);
                }
                self.fillchars = value.to_string();
            }
            "listchars" => {
                if let Err(e) = parse_listchars(value) {
                    self.touched.pop();
                    return Err(e);
                }
                self.listchars = value.to_string();
            }
            "foldopen" => {
                let ok = [
                    "all", "block", "hor", "mark", "percent", "quickfix", "search", "tag",
                    "insert", "undo", "jump",
                ];
                self.foldopen = opt_strings_flags(value, &ok, true).map(|()| value.to_string())?;
            }
            // `enc_canonize`: UTF-8 is the only encoding there is.
            "encoding" => {
                if !matches!(value.to_ascii_lowercase().as_str(), "utf-8" | "utf8") {
                    return Err(invalid());
                }
            }
            "display" => {
                self.display =
                    opt_strings_flags(value, &["lastline", "truncate", "uhex", "msgsep"], true)
                        .map(|()| value.to_string())?
            }
            "foldclose" => {
                self.foldclose =
                    opt_strings_flags(value, &["all"], true).map(|()| value.to_string())?
            }
            "winheight" => self.winheight = value.parse().map_err(|_| invalid())?,
            "winwidth" => self.winwidth = value.parse().map_err(|_| invalid())?,
            "winminheight" => self.winminheight = value.parse().map_err(|_| invalid())?,
            "winminwidth" => self.winminwidth = value.parse().map_err(|_| invalid())?,
            "modelines" => self.modelines = value.parse().map_err(|_| invalid())?,
            // `opt_ff_values`
            "fileformat" => {
                self.fileformat = opt_strings_flags(value, &["unix", "dos", "mac"], false)
                    .map(|()| value.to_string())?
            }
            "pumheight" => self.pumheight = value.parse().map_err(|_| invalid())?,
            "timeoutlen" => self.timeoutlen = value.parse().map_err(|_| invalid())?,
            "ttimeoutlen" => self.ttimeoutlen = value.parse().map_err(|_| invalid())?,
            "maxmapdepth" => self.maxmapdepth = value.parse().map_err(|_| invalid())?,
            "updatetime" => self.updatetime = value.parse().map_err(|_| invalid())?,
            "updatecount" => self.updatecount = value.parse().map_err(|_| invalid())?,
            "iminsert" => {
                self.iminsert = value
                    .parse()
                    .ok()
                    .filter(|n| (0..=1).contains(n))
                    .ok_or_else(invalid)?
            }
            "imsearch" => {
                self.imsearch = value
                    .parse()
                    .ok()
                    .filter(|n| (-1..=1).contains(n))
                    .ok_or_else(invalid)?
            }
            "pumwidth" => self.pumwidth = value.parse().map_err(|_| invalid())?,
            "conceallevel" => self.conceallevel = value.parse().map_err(|_| invalid())?,
            // `did_set_colorcolumn`: `check_colorcolumn` parses the value.
            "colorcolumn" => {
                self.colorcolumn = check_colorcolumn(value, 0)
                    .map(|_| value.to_string())
                    .ok_or_else(invalid)?
            }
            // `did_set_option_listflag` with `COCU_ALL`.
            "concealcursor" => {
                if let Some(c) = value.chars().find(|c| !"nvic".contains(*c)) {
                    return Err(format!("E539: Illegal character <{c}>").into());
                }
                self.concealcursor = value.to_string();
            }
            // `did_set_cursorlineopt`: `fill_culopt_flags` reads the value, an empty one is no value.
            "cursorlineopt" => {
                self.cursorlineopt = culopt_flags(value)
                    .filter(|_| !value.is_empty())
                    .map(|_| value.to_string())
                    .ok_or_else(invalid)?
            }
            // `did_set_winhighlight`: `parse_winhl_opt`, pairs of group names, the second one may be empty.
            // A group name `syn_check_group` refuses gives its error first, then `E474`.
            "winhighlight" => match winhl_check(value, &mut self.new_groups) {
                Ok(true) => self.winhighlight = value.to_string(),
                Ok(false) => return Err(invalid()),
                Err(m) => {
                    self.first_error = Some(m);
                    return Err(invalid());
                }
            },
            "breakindentopt" => {
                opt_strings_check(value, SCHEMA_BRIOPT)?;
                self.breakindentopt = value.to_string();
            }
            "breakat" => self.breakat = value.to_string(),
            "rightleftcmd" => {
                self.rightleftcmd = if value.is_empty() {
                    Ok(())
                } else {
                    opt_strings_flags(value, &["search"], false)
                }
                .map(|()| value.to_string())?
            }
            "pummaxwidth" => self.pummaxwidth = value.parse().map_err(|_| invalid())?,
            // `check_num_option_bounds`: 'pumblend' is kept between 0 and 100.
            "pumblend" => {
                self.pumblend = value.parse::<i64>().map_err(|_| invalid())?.clamp(0, 100)
            }
            "pumborder" => {
                parse_border(value).ok_or_else(invalid)?;
                self.pumborder = value.to_string();
            }
            // `did_set_completeitemalign`: "abbr", "kind" and "menu", once each.
            "completeitemalign" => {
                let mut flags = 0;
                let mut seen = [false; 3];
                let mut count = 0;
                for part in value.split(',').filter(|p| !p.is_empty()) {
                    let i = ["abbr", "kind", "menu"]
                        .iter()
                        .position(|n| *n == part)
                        .ok_or_else(invalid)?;
                    if count >= 3 || seen[i] {
                        return Err(invalid());
                    }
                    (seen[i], count, flags) = (true, count + 1, flags * 10 + i as u32);
                }
                if count != 3 {
                    return Err(invalid());
                }
                (self.completeitemalign, self.cia_flags) = (value.to_string(), flags);
            }
            "cmdwinheight" => self.cmdwinheight = value.parse().map_err(|_| invalid())?,
            "previewheight" => self.previewheight = value.parse().map_err(|_| invalid())?,
            "inccommand" => {
                self.inccommand = opt_strings_flags(value, &["nosplit", "split", ""], false)
                    .map(|()| value.to_string())?
            }
            "redrawtime" => self.redrawtime = value.parse().map_err(|_| invalid())?,
            "cmdheight" => self.cmdheight = value.parse().map_err(|_| invalid())?,
            "lines" => self.lines = value.parse().map_err(|_| invalid())?,
            "columns" => self.columns = value.parse().map_err(|_| invalid())?,
            "busy" => self.busy = value.parse().map_err(|_| invalid())?,
            // `opt_bt_values`; `terminal` is for a buffer that is one (`did_set_buftype`), and rim has none.
            "buftype" => {
                opt_strings_flags(
                    value,
                    &[
                        "", "acwrite", "help", "nofile", "nowrite", "quickfix", "terminal",
                        "prompt",
                    ],
                    false,
                )?;
                if value.starts_with('t') {
                    return Err(invalid());
                }
                self.buftype = value.to_string();
            }
            "laststatus" => self.laststatus = value.parse().map_err(|_| invalid())?,
            "showtabline" => self.showtabline = value.parse().map_err(|_| invalid())?,
            "tabpagemax" => self.tabpagemax = value.parse().map_err(|_| invalid())?,
            // `did_set_tabline`: `check_stl_option`, unless the value starts with "%!".
            "tabline" => {
                if !value.starts_with("%!")
                    && let Some(m) = super::stl::check_stl_option(value)
                {
                    return Err(m.into());
                }
                self.tabline = value.to_string();
            }
            "tabclose" => {
                self.tabclose = opt_strings_flags(value, &["left", "uselast"], true)
                    .map(|()| value.to_string())?
            }
            _ => return Err(invalid()),
        }
        Ok(())
    }

    /// `showoptions`: every option (`all`) or the ones that are not at their default, in the order of Neovim's table (by name),
    /// as `:set`, `:setlocal` and `:setglobal` list them. `:setlocal` and `:setglobal` skip the options that have no local value.
    fn showoptions(&mut self, all: bool, ctx: &SetCtx, global: Option<&Options>) -> String {
        use unicode_width::UnicodeWidthStr;
        let title = match ctx.scope {
            Scope::Global => "--- Global option values ---",
            Scope::Local => "--- Local option values ---",
            Scope::Both => "--- Options ---",
        };
        let mut names: Vec<&str> = NAMES.iter().map(|n| n.0).collect();
        names.sort_unstable();
        let mut src = if ctx.scope == Scope::Global {
            global.cloned().unwrap_or_else(|| self.clone())
        } else {
            self.clone()
        };
        if ctx.scope == Scope::Local {
            src.fillchars = src.local_fillchars.clone();
            // An unset local value is listed empty when the default is not (`listchars=`, `statusline=`).
            src.listchars = src.local_listchars.clone();
            src.showbreak = src.local_showbreak.clone();
            src.ve = src.local_ve.clone();
            src.gl_show_local();
            src.statusline = src.local_statusline.clone();
            src.winbar = src.local_winbar.clone();
        }
        let default = Options::default();
        let mut items = Vec::new();
        for n in names {
            // `message_filtered(opt->fullname)`
            if ctx
                .filter
                .as_ref()
                .is_some_and(|(re, force)| re.is_match(n) == *force)
            {
                continue;
            }
            // `optval_default`: an unset local value is never the default: a window value of 'scrolloff', 'sidescrolloff' or
            // 'scrolloffpad' is listed as -1, a global-local flag as `--name`.
            let unset = if ctx.scope != Scope::Local {
                None
            } else if let Some(i) = ["scrolloff", "sidescrolloff", "scrolloffpad"]
                .iter()
                .position(|x| *x == n)
            {
                src.local_win_nums[i].is_none().then(|| format!("  {n}=-1"))
            } else {
                match n {
                    "autocomplete" => src.local_autocomplete.is_none().then(|| format!("--{n}")),
                    "autoread" => src.local_autoread.is_none().then(|| format!("--{n}")),
                    _ => None,
                }
            };
            // The default of 'scroll' is 0 (`win_default_scroll` sets the window value, not the global one), so any window lists it.
            let is_default = if n == "scroll" && ctx.scope != Scope::Global {
                src.scroll == 0
            } else {
                src.show(n) == default.show(n)
            };
            if ctx.scope != Scope::Both && !has_local_value(n)
                || (!all && unset.is_none() && is_default)
            {
                continue;
            }
            let flag = src.flag(n).is_some();
            let text = unset.unwrap_or_else(|| src.showoneopt(n));
            // A flag always fits; the others take their name, the value and one more.
            let len = if flag {
                1
            } else {
                n.len() + text.split_once('=').map_or(0, |(_, v)| v.width()) + 1
            };
            items.push((text, len));
        }
        layout_options(title, &items, ctx.cols)
    }

    /// `showoneopt`: `  name=value`, `  name` for a flag that is on, `noname` for one that is off.
    fn showoneopt(&mut self, name: &str) -> String {
        let mut text = self.show(name);
        // `option_value2string`: the value of an option that expands names is shown with `~` for the home directory.
        if meta(name).expand
            && let Some((n, v)) = text.split_once('=')
        {
            text = format!(
                "{n}={}",
                super::short_name(v, &std::env::var("HOME").unwrap_or_default())
            );
        }
        // `msg_outtrans`: every control char is shown as `^X`, a Tab too.
        let text: String = text
            .chars()
            .map(|c| {
                if c == '\t' {
                    "^I".to_string()
                } else {
                    super::graphemes::transchar(c).unwrap_or_else(|| c.to_string())
                }
            })
            .collect();
        if self.flag(name).is_some() && text.starts_with("no") {
            text
        } else {
            format!("  {text}")
        }
    }

    /// `validate_num_option` for the number options: the message when `n` is out of range.
    fn validate_num(&self, name: &str, n: i64) -> Result<i64, &'static str> {
        const POSITIVE: &str = "E487: Argument must be positive";
        const E_SCROLL: &str = "E49: Invalid scroll size";
        const WINHEIGHT: &str = "E591: 'winheight' cannot be smaller than 'winminheight'";
        const WINWIDTH: &str = "E592: 'winwidth' cannot be smaller than 'winminwidth'";
        // Many number options assume their value is in the signed int range.
        if n < i64::from(i32::MIN) || n > i64::from(i32::MAX) {
            return Err("E474: Invalid argument");
        }
        let (win_h, win_w) = (self.winheight as i64, self.winwidth as i64);
        let (min_h, min_w) = (self.winminheight as i64, self.winminwidth as i64);
        match name {
            "report" | "shiftwidth" | "scrolloff" | "sidescroll" if n < 0 => Err(POSITIVE),
            "helpheight" | "writedelay" if n < 0 => Err(POSITIVE),
            // `MAX_MCO`: the value is fixed.
            "maxcombine" => Ok(6),
            "regexpengine" if !(0..=2).contains(&n) => Err("E474: Invalid argument"),
            "sidescrolloff" | "updatetime" | "updatecount" if n < 0 => Err(POSITIVE),
            "scrolloffpad" if n < 0 => Err("E474: Invalid argument"),
            "scrolljump" if n < -100 || n >= self.term_rows as i64 => Err(E_SCROLL),
            "scroll" if n == 0 => Ok((self.win_height as i64 / 2).max(1)),
            "scroll" if n < 0 || (n > self.win_height as i64 && self.win_height > 0) => {
                Err(E_SCROLL)
            }
            "winheight" if n < 1 => Err(POSITIVE),
            "winheight" if min_h > n => Err(WINHEIGHT),
            "winminheight" if n < 0 => Err(POSITIVE),
            "winminheight" if n > win_h => Err(WINHEIGHT),
            "winwidth" if n < 1 => Err(POSITIVE),
            "winwidth" if min_w > n => Err(WINWIDTH),
            "winminwidth" if n < 0 => Err(POSITIVE),
            "winminwidth" if n > win_w => Err(WINWIDTH),
            "cmdwinheight" if n < 1 => Err(POSITIVE),
            "cmdheight" if n < 0 => Err(POSITIVE),
            "conceallevel" if n < 0 => Err(POSITIVE),
            "textwidth" if n < 0 => Err(POSITIVE),
            "conceallevel" if n > 3 => Err("E474: Invalid argument"),
            "numberwidth" if n < 1 => Err(POSITIVE),
            "numberwidth" if n > 20 => Err("E474: Invalid argument"),
            "tabstop" if n < 1 => Err(POSITIVE),
            "tabstop" if n > 9999 => Err("E474: Invalid argument"),
            // `MAX_SEARCH_COUNT`.
            "maxsearchcount" if n < 1 => Err(POSITIVE),
            "maxsearchcount" if n > 9999 => Err("E474: Invalid argument"),
            "history" if n < 0 => Err(POSITIVE),
            "history" if n > 10000 => Err("E474: Invalid argument"),
            "chistory" | "lhistory" if n < 1 => {
                Err("E1542: Cannot have a negative or zero number of quickfix/location lists")
            }
            "chistory" | "lhistory" if n > 100 => {
                Err("E1543: Cannot have more than a hundred quickfix/location lists")
            }
            _ => Ok(n),
        }
    }

    /// `do_one_set_option`: one argument of `:set`, `s` from its first character. The text it shows goes to `shown`. Returns
    /// where `do_set` goes on from (`*argp`) and the error message (the argument is added by the caller).
    fn set_one(
        &mut self,
        s: &str,
        shown: &mut Vec<String>,
        global: Option<&Options>,
        scope: Scope,
        sandbox: bool,
        modeline: bool,
    ) -> (usize, Result<(), Cow<'static, str>>) {
        const E_INVARG: &str = "E474: Invalid argument";
        const E_TRAILING: &str = "E488: Trailing characters";
        let at = |i: usize| s.as_bytes().get(i).copied().unwrap_or(0);
        let white = |c: u8| c == b' ' || c == b'\t';
        // `get_option_prefix`.
        let (prefix, mut argp) = if s.starts_with("no") {
            (Prefix::No, 2)
        } else if s.starts_with("inv") {
            (Prefix::Inv, 3)
        } else {
            (Prefix::None, 0)
        };
        // `find_option_end`: a TTY option is skipped without a word, what is not a name is `E518`.
        if find_tty_option_end(&s[argp..]).is_some() {
            return (argp, Ok(()));
        }
        let name_len = s[argp..]
            .bytes()
            .take_while(u8::is_ascii_alphabetic)
            .count();
        let Some(name) = long(&s[argp..argp + name_len]).filter(|_| name_len > 0) else {
            return (argp, Err("E518: Unknown option".into()));
        };
        let option_end = argp + name_len;
        let afterchar = at(option_end);
        // Skip white space, allow ":set ai  ?".
        let mut p = option_end;
        while white(at(p)) {
            p += 1;
        }
        // `get_op`.
        let op = match (at(p), at(p + 1)) {
            (b'+', b'=') => Op::Add,
            (b'^', b'=') => Op::Prepend,
            (b'-', b'=') => Op::Remove,
            _ => Op::None,
        };
        if op != Op::None {
            p += 1;
        }
        let nextchar = at(p);
        let is_flag = self.flag(name).is_some();
        // `validate_opt_idx`: only a flag has a prefix.
        if !is_flag && prefix != Prefix::None {
            return (argp, Err(E_INVARG.into()));
        }
        // `validate_opt_idx`: some options cannot be changed from a modeline.
        if modeline && is_secure(name) {
            return (argp, Err("E520: Not allowed in a modeline".into()));
        }
        if modeline && MODELINE_EXPR.contains(&name) && !self.modelineexpr {
            return (
                argp,
                Err("E992: Not allowed in a modeline when 'modelineexpr' is off".into()),
            );
        }
        // In diff mode some options are overruled. This avoids that 'foldmethod' becomes "marker" instead of "diff" and that "wrap"
        // gets set.
        if modeline && self.diff && matches!(name, "foldmethod" | "wrap") {
            return (argp, Ok(()));
        }
        // `validate_opt_idx`: a secure option is not even shown in the sandbox.
        if sandbox && is_secure(name) {
            return (argp, Err("E48: Not allowed in sandbox".into()));
        }
        let one_of = |set: &str| nextchar != 0 && set.as_bytes().contains(&nextchar);
        if one_of("?=:!&<") {
            argp = p;
            if nextchar == b'&' && at(argp + 1) == b'v' && at(argp + 2) == b'i' {
                // "opt&vim": set to the Vim default; "opt&vi": the Vi default (the same here).
                argp += if at(argp + 3) == b'm' { 3 } else { 2 };
            }
            if one_of("?!&<") && at(argp + 1) != 0 && !white(at(argp + 1)) {
                return (argp, Err(E_TRAILING.into()));
            }
        }
        // Print the value. Allow '=' and ':' as MS-DOS command.com allows only one '=' character per "set" command line.
        if nextchar == b'?' || (prefix == Prefix::None && !one_of("=:&<") && !is_flag) {
            // `:setglobal` shows the global value of an option that has a local one too.
            match global {
                Some(g) if scope == Scope::Global && has_local_value(name) => {
                    shown.push(g.clone().showoneopt(name))
                }
                // The local value of a global-local option: empty until it is set.
                // `:setlocal so?` of a window without its own value: the unset value.
                _ if scope == Scope::Local
                    && let Some(i) = ["scrolloff", "sidescrolloff", "scrolloffpad"]
                        .iter()
                        .position(|n| *n == name)
                    && self.local_win_nums[i].is_none() =>
                {
                    shown.push(format!("  {name}=-1"));
                }
                _ if scope == Scope::Local
                    && (GLOBAL_LOCAL.contains(&name)
                        || name == "showbreak"
                        || name == "virtualedit"
                        || name == "winbar") =>
                {
                    let mut local = self.clone();
                    local.gl_show_local();
                    local.showbreak = local.local_showbreak.clone();
                    local.ve = local.local_ve.clone();
                    local.winbar = local.local_winbar.clone();
                    shown.push(local.showoneopt(name));
                }
                _ => shown.push(self.showoneopt(name)),
            }
            if nextchar != b'?' && nextchar != 0 && !white(afterchar) {
                return (argp, Err(E_TRAILING.into()));
            }
            return (argp, Ok(()));
        }
        if is_flag {
            if one_of("=:") {
                return (argp, Err(E_INVARG.into()));
            }
            if !one_of("!&<") && nextchar != 0 && !white(afterchar) {
                return (argp, Err(E_TRAILING.into()));
            }
        } else if !one_of("=:&<") {
            return (argp, Err(E_INVARG.into()));
        }
        // `get_option_newval`.
        let default = Options::default();
        if matches!(nextchar, b'&' | b'<') {
            // `opt&`: the default value; `opt<`: the global value.
            let mut from = if nextchar == b'<' {
                global.unwrap_or(&default).clone()
            } else {
                default.clone()
            };
            if is_flag {
                self.set_flag(name, *from.flag(name).expect("a flag"));
                return (argp, Ok(()));
            }
            if self.is_number(name) {
                let n = from.num_value(name);
                return (argp, self.set_checked(name, n));
            }
            let v = from.show(name);
            let value = v.split_once('=').map_or("", |x| x.1).to_string();
            return (argp, self.set_value(name, &value));
        }
        if is_flag {
            // `:set modified!` flips what `&modified` says, `:set invmodified` the raw flag.
            if let Some(OptDef::Bool(b)) = hidden(name) {
                let new = if nextchar == b'!' || prefix == Prefix::Inv {
                    !b
                } else {
                    prefix != Prefix::No
                };
                return (
                    argp,
                    if new == *b {
                        Ok(())
                    } else {
                        Err(E_UNSUPPORTED.into())
                    },
                );
            }
            let cur = if name == "modified" && nextchar == b'!' {
                self.dirty
            } else {
                *self.flag(name).expect("a flag")
            };
            self.set_flag(
                name,
                if nextchar == b'!' || prefix == Prefix::Inv {
                    !cur
                } else {
                    prefix != Prefix::No
                },
            );
            // `did_set_emoji`: `check_chars_options` with the new widths; the old value back on an error.
            if name == "emoji"
                && let Err(e) = self.check_chars_with(self.ambiwidth == "double", self.emoji)
            {
                self.emoji = cur;
                return (argp, Err(e));
            }
            // `did_set_previewwindow`: there can be only one window with 'previewwindow' set.
            if name == "previewwindow"
                && scope != Scope::Global
                && self.previewwindow
                && self.pvw_elsewhere
            {
                self.previewwindow = false;
                return (argp, Err("E590: A preview window already exists".into()));
            }
            return (argp, Ok(()));
        }
        let value = &s[p + 1..];
        // A number option: a key for 'wildchar' and 'wildcharm', else `[-]digits` (also octal and hex) ending at a blank.
        if self.is_number(name) {
            const E_NUMBER: &str = "E521: Number required after =";
            let vb = value.as_bytes();
            let first = vb.first().copied().unwrap_or(0);
            let is_wc = matches!(name, "wildchar" | "wildcharm");
            let n = if is_wc
                && (first == b'<'
                    || first == b'^'
                    || (first != 0
                        && vb.get(1).is_none_or(|&c| white(c))
                        && !first.is_ascii_digit()))
            {
                let key = string_to_key(value.split([' ', '\t']).next().unwrap_or(""));
                if key == 0 {
                    return (argp, Err(E_INVARG.into()));
                }
                key
            } else if first == b'-' || first.is_ascii_digit() {
                let (n, len) = super::script::vim_str2nr_all(value);
                if len == 0 || (len < vb.len() && !white(vb[len])) {
                    return (argp, Err(E_NUMBER.into()));
                }
                n
            } else {
                return (argp, Err(E_NUMBER.into()));
            };
            let old = self.num_value(name);
            let n = match op {
                Op::Add => old.wrapping_add(n),
                Op::Prepend => old.wrapping_mul(n),
                Op::Remove => old.wrapping_sub(n),
                Op::None => n,
            };
            return (argp, self.set_checked(name, n));
        }
        let old = self
            .show(name)
            .split_once('=')
            .map(|x| x.1.to_string())
            .unwrap_or_default();
        // An empty value given to the global 'keywordprg' is ":help" (`varp == &p_kp`: `:set` reaches the global
        // value when the buffer has no local one).
        let help = name == "keywordprg"
            && (scope == Scope::Global
                || (scope == Scope::Both && self.local_keywordprg.is_empty()))
            && matches!(value.as_bytes().first(), None | Some(b' '));
        let (new, used) =
            stropt_get_newval(meta(name), &old, if help { ":help" } else { value }, op);
        argp = p + 1 + if help { 0 } else { used };
        // `did_set_tagcase`: an empty global value goes through `opt_strings_flags`, which refuses it.
        if name == "tagcase" && new.is_empty() && scope != Scope::Local {
            return (argp, opt_strings_flags("", TAGCASE_VALUES, false));
        }
        (argp, self.set_value(name, &new))
    }

    /// `set_all` for callers that want the text or the error.
    #[cfg(test)]
    pub fn set(&mut self, args: &str) -> Result<String, String> {
        match self.set_all(args) {
            (text, None) => Ok(text),
            (text, Some(e)) => Err(if text.is_empty() {
                e
            } else {
                format!("{text}\n{e}")
            }),
        }
    }

    /// Applies the arguments of `:set`: the text to show (queried values) and the error that stopped it, if any.
    #[cfg(test)]
    pub fn set_all(&mut self, args: &str) -> (String, Option<String>) {
        self.set_all_from(args, None, SetCtx::default())
    }

    /// `do_set`: applies the arguments of `:set`: the text to show (queried values) and the error that stopped it, if any.
    pub fn set_all_from(
        &mut self,
        args: &str,
        global: Option<&Options>,
        ctx: SetCtx,
    ) -> (String, Option<String>) {
        let mut shown = Vec::new();
        let args = args.trim_start_matches([' ', '\t']);
        let white = |c: u8| c == b' ' || c == b'\t';
        if args.is_empty() {
            shown.push(self.showoptions(false, &ctx, global));
        }
        let b = args.as_bytes();
        let skipwhite = |mut i: usize| {
            while i < b.len() && white(b[i]) {
                i += 1;
            }
            i
        };
        let mut arg = 0;
        while arg < b.len() {
            if !ctx.modeline
                && args[arg..].starts_with("all")
                && !b.get(arg + 3).is_some_and(u8::is_ascii_alphabetic)
            {
                // ":set all" shows every option, ":set all&" sets them to their default value.
                arg += 3;
                if b.get(arg) == Some(&b'&') {
                    arg += 1;
                    self.reset_all();
                } else {
                    shown.push(self.showoptions(true, &ctx, global));
                }
            } else {
                let startarg = arg;
                let (argp, res) = self.set_one(
                    &args[arg..],
                    &mut shown,
                    global,
                    ctx.scope,
                    ctx.sandbox,
                    ctx.modeline,
                );
                arg += argp;
                // Advance: skip to a blank, taking care of backslashes, and skip the blanks; and one "=val" argument.
                for _ in 0..2 {
                    arg = skip_to_white_esc(b, arg);
                    arg = skipwhite(arg);
                    if b.get(arg) != Some(&b'=') {
                        break;
                    }
                }
                // `set_option`: a value set from a modeline or in the sandbox is marked insecure.
                let word = &args[startarg..];
                if res.is_ok()
                    && matches!(
                        set_word_option(word),
                        Some("includeexpr" | "formatexpr" | "indentexpr")
                    )
                {
                    let n = word
                        .find(|c: char| !(c.is_ascii_alphanumeric() || c == '_'))
                        .unwrap_or(word.len());
                    if word[n..].starts_with(['=', ':', '+', '-', '^', '&', '<']) {
                        match set_word_option(word) {
                            Some("includeexpr") => {
                                self.includeexpr_insecure = ctx.modeline || ctx.sandbox
                            }
                            Some("formatexpr") => {
                                self.formatexpr_insecure = ctx.modeline || ctx.sandbox
                            }
                            _ => self.indentexpr_insecure = ctx.modeline || ctx.sandbox,
                        }
                    }
                }
                if let Err(m) = res {
                    // The message is followed by the argument as it was typed, with the blanks that follow it.
                    return (
                        shown.join("\n"),
                        Some(format!("{m}: {}", &args[startarg..arg])),
                    );
                }
            }
            arg = skipwhite(arg);
        }
        (shown.join("\n"), None)
    }
}

/// Which values `:set`, `:setlocal` and `:setglobal` work on and list (`OPT_LOCAL`, `OPT_GLOBAL`).
#[derive(Clone, Copy, Default, PartialEq)]
pub(super) enum Scope {
    #[default]
    Both,
    Local,
    Global,
}

/// What `do_set` needs besides the options: a modeline is being applied (`OPT_MODELINE`: `all` is no word then), the width
/// of the screen (`Columns`, for the lists), the scope and the pattern of `:filter` (`message_filtered`, for the lists).
#[derive(Clone)]
pub(super) struct SetCtx {
    pub modeline: bool,
    pub cols: usize,
    pub scope: Scope,
    pub filter: Option<(regex::Regex, bool)>,
    /// `sandbox != 0`: the secure options are refused.
    pub sandbox: bool,
}

impl Default for SetCtx {
    fn default() -> Self {
        Self {
            modeline: false,
            cols: 80,
            scope: Scope::Both,
            filter: None,
            sandbox: false,
        }
    }
}

/// `set_init_default_cdpath`: ",," unless `$CDPATH` is set, then the current directory and its directories (a blank or a comma in
/// them escaped).
fn default_cdpath() -> String {
    let Some(env) = std::env::var_os("CDPATH")
        .map(|v| v.to_string_lossy().into_owned())
        .filter(|v| !v.is_empty())
    else {
        return ",,".into();
    };
    let mut out = String::from(",");
    for c in env.chars() {
        if c == ':' {
            out.push(',');
        } else {
            if c == ' ' || c == ',' {
                out.push('\\');
            }
            out.push(c);
        }
    }
    out
}

/// `kOptFlagMLE` (`modelineexpr = true` in `options.lua`): a modeline sets them only with 'modelineexpr'.
const MODELINE_EXPR: &[&str] = &[
    "complete",
    "foldexpr",
    "foldtext",
    "formatexpr",
    "guitablabel",
    "guitabtooltip",
    "iconstring",
    "includeexpr",
    "indentexpr",
    "rulerformat",
    "statusline",
    "tabline",
    "titlestring",
    "winbar",
];

/// `kOptFlagSecure` (`secure = true` in `options.lua`): the option cannot be changed in the sandbox or from a modeline.
pub(super) fn is_secure(name: &str) -> bool {
    const SECURE: &[&str] = &[
        "backupdir",
        "cdhome",
        "cdpath",
        "charconvert",
        "completefunc",
        "diffexpr",
        "directory",
        "equalprg",
        "errorfile",
        "exrc",
        "findfunc",
        "formatprg",
        "fsync",
        "grepprg",
        "helpfile",
        "keywordprg",
        "langmap",
        "makeef",
        "makeprg",
        "mkspellmem",
        "modelineexpr",
        "omnifunc",
        "operatorfunc",
        "packpath",
        "patchexpr",
        "pyxversion",
        "quickfixtextfunc",
        "runtimepath",
        "secure",
        "shada",
        "shadafile",
        "shell",
        "shellcmdflag",
        "shellpipe",
        "shellquote",
        "shellredir",
        "shellxescape",
        "shellxquote",
        "spellfile",
        "spelloptions",
        "spellsuggest",
        "statuscolumn",
        "tagfunc",
        "thesaurusfunc",
        "titleold",
        "undodir",
        "verbosefile",
        "viewdir",
    ];
    long(name).is_some_and(|n| SECURE.contains(&n))
}

/// The values of a buffer, or the global ones, that 'paste' turns off and gives back (`b_p_*_nopaste`, `p_*_nopaste`);
/// `vsts` is none for an empty 'varsofttabstop'.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Nopaste {
    tw: i64,
    wm: i64,
    sts: i64,
    ai: bool,
    et: bool,
    vsts: Option<String>,
}

impl Options {
    /// `did_set_paste` switching on: what it turns off is saved.
    pub(super) fn paste_save(&mut self) {
        self.nopaste = Nopaste {
            tw: self.textwidth,
            wm: self.wrapmargin,
            sts: self.softtabstop,
            ai: self.autoindent,
            et: self.expandtab,
            vsts: Some(self.varsofttabstop.clone()).filter(|v| !v.is_empty()),
        };
    }

    /// `did_set_paste` on (also when it was on): no 'textwidth', 'wrapmargin', 'softtabstop', 'autoindent', 'expandtab',
    /// 'varsofttabstop'.
    pub(super) fn paste_zero(&mut self) {
        (self.textwidth, self.wrapmargin, self.softtabstop) = (0, 0, 0);
        (self.autoindent, self.expandtab) = (false, false);
        self.varsofttabstop.clear();
        self.vsts_array.clear();
    }

    /// `did_set_paste` switching off: the saved values come back.
    pub(super) fn paste_restore(&mut self) {
        let n = self.nopaste.clone();
        (self.textwidth, self.wrapmargin, self.softtabstop) = (n.tw, n.wm, n.sts);
        (self.autoindent, self.expandtab) = (n.ai, n.et);
        self.varsofttabstop.clear();
        self.vsts_array.clear();
        if let Some(v) = n.vsts {
            // (`tabstop_set` of a value that was valid.)
            let _ = self.set_value_inner("varsofttabstop", &v);
        }
    }
}

/// Whether an option has a value of its own in a buffer or a window (`scope` of `options.lua` has `buf` or `win`).
fn has_local_value(name: &str) -> bool {
    matches!(
        name,
        "number"
            | "relativenumber"
            | "numberwidth"
            | "cursorline"
            | "cursorlineopt"
            | "cursorcolumn"
            | "colorcolumn"
            | "wrap"
            | "winfixheight"
            | "previewwindow"
            | "winfixwidth"
            | "winfixbuf"
            | "winpinned"
            | "scrolloffpad"
            | "scrollbind"
            | "cursorbind"
            | "diff"
            | "rightleft"
            | "rightleftcmd"
            | "linebreak"
            | "arabic"
            | "breakindent"
            | "breakindentopt"
            | "conceallevel"
            | "concealcursor"
            | "winhighlight"
            | "foldenable"
            | "foldlevel"
            | "foldmethod"
            | "foldminlines"
            | "foldnestmax"
            | "foldmarker"
            | "foldignore"
            | "foldexpr"
            | "foldtext"
            | "foldcolumn"
            | "signcolumn"
            | "statuscolumn"
            | "eventignorewin"
            | "list"
            | "smoothscroll"
            | "fillchars"
            | "listchars"
            | "scrolloff"
            | "sidescrolloff"
            | "scroll"
            | "tabstop"
            | "synmaxcol"
            | "vartabstop"
            | "modifiable"
            | "readonly"
            | "bufhidden"
            | "softtabstop"
            | "textwidth"
            | "undolevels"
            | "varsofttabstop"
            | "expandtab"
            | "shiftwidth"
            | "filetype"
            | "commentstring"
            | "completefunc"
            | "omnifunc"
            | "comments"
            | "formatoptions"
            | "quoteescape"
            | "formatlistpat"
            | "matchpairs"
            | "nrformats"
            | "keymap"
            | "buftype"
            | "modeline"
            | "endofline"
            | "fixendofline"
            | "binary"
            | "modified"
            | "buflisted"
            | "fileformat"
            | "busy"
            | "swapfile"
            | "statusline"
            | "winbar"
            | "showbreak"
            | "virtualedit"
            | "iminsert"
            | "imsearch"
            | "suffixesadd"
            | "includeexpr"
            | "formatexpr"
            | "formatprg"
            | "equalprg"
            | "keywordprg"
            | "indentexpr"
            | "indentkeys"
            | "autoindent"
            | "smartindent"
            | "copyindent"
            | "preserveindent"
            | "cindent"
            | "cinkeys"
            | "cinoptions"
            | "cinwords"
            | "cinscopedecls"
            | "tags"
            | "tagcase"
            | "tagfunc"
            | "autocomplete"
            | "autoread"
            | "path"
            | "dictionary"
            | "thesaurus"
            | "thesaurusfunc"
            | "findfunc"
            | "iskeyword"
            | "complete"
            | "completeopt"
            | "infercase"
            | "follow"
            | "errorformat"
            | "grepformat"
            | "grepprg"
            | "makeprg"
            | "makeencoding"
            | "lhistory"
            | "diffanchors"
    )
}

/// `showoptions` after its loop: `items` (what `showoneopt` writes and the length that decides the run) in columns of 20 for the
/// short ones, one per row for the long ones, each run in rows that go down first.
fn layout_options(title: &str, items: &[(String, usize)], cols: usize) -> String {
    use unicode_width::UnicodeWidthStr;
    const INC: usize = 20;
    const GAP: usize = 3;
    let mut out = format!("\n{title}");
    for run in 1..=2 {
        let sel: Vec<&str> = items
            .iter()
            .filter(|(_, l)| (*l <= INC - GAP) == (run == 1))
            .map(|(t, _)| t.as_str())
            .collect();
        let rows = if run == 1 {
            sel.len().div_ceil(((cols + GAP - 3) / INC).max(1))
        } else {
            sel.len()
        };
        for row in 0..rows {
            out.push('\n');
            let (mut col, mut at) = (0, 0);
            for text in sel.iter().skip(row).step_by(rows) {
                // `msg_advance`: pad to the column of the item.
                let want = col.min(cols.saturating_sub(1));
                out.push_str(&" ".repeat(want.saturating_sub(at)));
                at = at.max(want);
                out.push_str(text);
                at += text.width();
                col += INC;
            }
        }
    }
    out
}

/// `opt_tc_values`.
const TAGCASE_VALUES: &[&str] = &["followic", "ignore", "match", "followscs", "smart"];

/// `opt_strings_flags`: `val` is one of `values` (an empty one only when `values` has it), or with `list` items of them (a
/// comma after the last one is fine, an empty item is not). The error names the item that is none of them and lists them all.
fn opt_strings_flags(val: &str, values: &[&str], list: bool) -> Result<(), Cow<'static, str>> {
    let mut val = val;
    let mut iter_one = val.is_empty() && !list;
    while !val.is_empty() || iter_one {
        let Some(len) = values
            .iter()
            .find(|v| {
                val.starts_with(**v)
                    && ((list && val[v.len()..].starts_with(',')) || val.len() == v.len())
            })
            .map(|v| v.len())
        else {
            return Err(opt_values_err(
                "E474: Invalid value '",
                "', expected one of:",
                &val[..val.find(',').unwrap_or(val.len())],
                values,
            ));
        };
        val = &val[len + usize::from(val[len..].starts_with(',')).min(val.len() - len)..];
        if std::mem::take(&mut iter_one) {
            break;
        }
    }
    Ok(())
}

/// `ERR_BUFLEN`: an option error is cut at 255 bytes (`vim_snprintf`).
fn errbuf(mut s: String) -> Cow<'static, str> {
    if s.len() > 255 {
        let mut n = 255;
        while !s.is_char_boundary(n) {
            n -= 1;
        }
        s.truncate(n);
    }
    s.into()
}

/// The item of an option error: at most 63 bytes (`itembuf[64]`, `keybuf[64]`).
fn item63(item: &str) -> &str {
    let mut n = item.len().min(63);
    while !item.is_char_boundary(n) {
        n -= 1;
    }
    &item[..n]
}

/// `opt_values_err`: the message with the item, then the values, separated by commas.
fn opt_values_err(head: &str, tail: &str, item: &str, values: &[&str]) -> Cow<'static, str> {
    errbuf(format!(
        "{head}{}{tail} {}",
        item63(item),
        values.join(", ")
    ))
}

/// A key of a dict option and what its value is (`OptSchemaItem`, `schema.dict` of `options.lua`).
#[derive(Clone, Copy)]
enum Sk {
    Flag,
    Num,
    SNum,
    Str,
    Enum(&'static [&'static str]),
}

const SCHEMA_BRIOPT: &[(&str, Sk)] = &[
    ("shift", Sk::SNum),
    ("min", Sk::Num),
    ("sbr", Sk::Flag),
    ("list", Sk::SNum),
    ("column", Sk::SNum),
];
const SCHEMA_DIP: &[(&str, Sk)] = &[
    ("filler", Sk::Flag),
    ("anchor", Sk::Flag),
    ("context", Sk::Num),
    ("iblank", Sk::Flag),
    ("icase", Sk::Flag),
    ("iwhite", Sk::Flag),
    ("iwhiteall", Sk::Flag),
    ("iwhiteeol", Sk::Flag),
    ("horizontal", Sk::Flag),
    ("vertical", Sk::Flag),
    ("closeoff", Sk::Flag),
    ("hiddenoff", Sk::Flag),
    ("foldcolumn", Sk::Num),
    ("followwrap", Sk::Flag),
    ("internal", Sk::Flag),
    ("indent-heuristic", Sk::Flag),
    (
        "algorithm",
        Sk::Enum(&["myers", "minimal", "patience", "histogram"]),
    ),
    ("inline", Sk::Enum(&["none", "simple", "char", "word"])),
    ("linematch", Sk::Num),
];
const SCHEMA_MOPT: &[(&str, Sk)] = &[
    ("hit-enter", Sk::Flag),
    ("history", Sk::Num),
    ("maxheight", Sk::Num),
    ("pager", Sk::Str),
    ("progress", Sk::Enum(&["", "c"])),
    ("timeout", Sk::Num),
    ("wait", Sk::Num),
];
const SCHEMA_MOUSESCROLL: &[(&str, Sk)] = &[("hor", Sk::Num), ("ver", Sk::Num)];

/// `option_next_keyval` over a whole value: each part up to a comma, split at its first colon (a part with none has no value).
pub(super) fn keyvals(v: &str) -> impl Iterator<Item = (&str, Option<&str>)> {
    // ("a," has one part, "," one empty one: `option_next_keyval` stops at the end of the string.)
    let parts = (!v.is_empty()).then(|| v.strip_suffix(',').unwrap_or(v).split(','));
    parts
        .into_iter()
        .flatten()
        .map(|p| match p.split_once(':') {
            Some((k, val)) => (k, Some(val)),
            None => (p, None),
        })
}

/// The value of `key` in a dict option, the last one given (`opt_keyset`: a repeated key is "last wins"); `Some(None)` for a flag.
pub(super) fn opt_key<'a>(v: &'a str, key: &str) -> Option<Option<&'a str>> {
    keyvals(v)
        .filter(|(k, _)| *k == key)
        .last()
        .map(|(_, val)| val)
}

/// The number of `key` in a validated dict option (`getdigits_int`).
pub(super) fn opt_key_num(v: &str, key: &str) -> Option<i64> {
    opt_key(v, key).flatten().and_then(|n| n.parse().ok())
}

/// The schema of 'diffopt' takes `v`.
pub(super) fn diffopt_schema_ok(v: &str) -> bool {
    opt_strings_check(v, SCHEMA_DIP).is_ok()
}

/// `opt_strings_check`: each part of a dict option is a key of its schema, with the value the key takes.
fn opt_strings_check(val: &str, schema: &[(&str, Sk)]) -> Result<(), Cow<'static, str>> {
    let err = |fmt: &str, key: &str| errbuf(fmt.replacen("%s", item63(key), 1));
    for (key, v) in keyvals(val) {
        if key.is_empty() && v.is_none() {
            continue; // tolerate empty parts, e.g. "a,,b"
        }
        let Some((_, kind)) = schema.iter().find(|(n, _)| *n == key) else {
            return Err(err("E474: Unknown item '%s'", key));
        };
        match *kind {
            Sk::Flag if v.is_some() => return Err(err("E474: '%s' does not take a value", key)),
            Sk::Flag => {}
            Sk::Num | Sk::SNum => {
                // snum allows a leading '-'; both require at least one digit and nothing else.
                let d = match (kind, v) {
                    (Sk::SNum, Some(v)) => v.strip_prefix('-').unwrap_or(v),
                    (_, v) => v.unwrap_or(""),
                };
                if d.is_empty() || !d.bytes().all(|c| c.is_ascii_digit()) {
                    return Err(err("E474: '%s' requires a number", key));
                }
                // The value must fit the `int` it is parsed into.
                if v.unwrap_or("").parse::<i32>().is_err() {
                    return Err(err("E474: '%s' number is out of range", key));
                }
            }
            Sk::Enum(values) => {
                if !v.is_some_and(|v| values.contains(&v)) {
                    return Err(opt_values_err("E474: '", "' must be one of:", key, values));
                }
            }
            Sk::Str => match v {
                None => return Err(err("E474: '%s' requires a value", key)),
                Some(v) if v.len() >= 256 => return Err(err("E474: '%s' value is too long", key)),
                Some(_) => {}
            },
        }
    }
    Ok(())
}

/// `did_set_complete`: each item starts with a char of `.wbuksid]tUfFo`; one that is not `k`, `s` or `F` is that char alone, or
/// followed by `^` and digits. (The functions of `F` and `o` are not looked up: `set_cpt_callbacks`.)
fn did_set_complete(value: &str) -> Result<(), Cow<'static, str>> {
    let c: Vec<char> = value.chars().collect();
    let mut p = 0;
    while p < c.len() {
        // An escaped comma drops the backslash and the comma, the escape stays for the char after it (as the C loop does).
        let (mut item, mut escape) = (Vec::new(), false);
        while p < c.len() && (c[p] != ',' || escape) {
            if c[p] == '\\' && c.get(p + 1) == Some(&',') {
                escape = true;
                p += 1;
            } else {
                escape = false;
                item.push(c[p]);
            }
            p += 1;
        }
        let first = item.first().copied().unwrap_or('\0');
        if first == '\0' || !".wbuksid]tUfFo".contains(first) {
            return Err(format!(
                "E539: Illegal character <{}>",
                if first == '\0' {
                    "^@".into()
                } else {
                    first.to_string()
                }
            )
            .into());
        }
        let mut before = None;
        if !"ksF".contains(first) && item.len() > 1 && item[1] != '^' {
            before = Some(first);
        } else if let Some(i) = item.iter().position(|&x| x == '^') {
            // A number after `^`.
            let t = &item[i + 1..];
            if t.is_empty() || t.iter().any(|x| !x.is_ascii_digit()) {
                before = Some('^');
            }
        }
        if let Some(b) = before {
            return Err(format!("E535: Illegal character after <{b}>").into());
        }
        while p < c.len() && matches!(c[p], ',' | ' ') {
            p += 1;
        }
    }
    Ok(())
}

/// The values of 'sessionoptions' and 'viewoptions' (`options.lua`).
const SESSION_VALUES: &[&str] = &[
    "buffers",
    "winpos",
    "resize",
    "winsize",
    "localoptions",
    "options",
    "help",
    "blank",
    "globals",
    "slash",
    "unix",
    "sesdir",
    "curdir",
    "folds",
    "cursor",
    "tabpages",
    "terminal",
    "skiprtp",
];

/// The default of 'viewdir': `stdpath('state')/view//`, with the state directory of rim (Neovim's is `nvim`).
fn default_viewdir() -> String {
    default_state_dir("view")
}

/// `did_set_shada`: each part is a known char with its number, or a name (`r`, `n`); a `'` part is required.
fn check_shada(v: &str) -> Result<(), Cow<'static, str>> {
    let b = v.as_bytes();
    let mut i = 0;
    while i < b.len() {
        let c = b[i];
        if !b"!\"%'/:<@cfhnrs".contains(&c) {
            return Err(format!("E539: Illegal character <{}>", c as char).into());
        }
        if c == b'n' {
            break;
        } else if c == b'r' {
            i += 1;
            while i < b.len() && b[i] != b',' {
                i += 1;
            }
        } else if c == b'!' || c == b'h' || c == b'c' {
            i += 1;
        } else {
            i += 1;
            let start = i;
            while i < b.len() && b[i].is_ascii_digit() {
                i += 1;
            }
            if c != b'%' && i == start {
                return Err(format!("E526: Missing number after <{}>", c as char).into());
            }
        }
        if i < b.len() && b[i] == b',' {
            i += 1;
        } else if i < b.len() {
            return Err("E527: Missing comma".into());
        }
    }
    if !v.is_empty() && shada_parameter(v, b'\'').is_none_or(|n| n < 0) {
        return Err("E528: Must specify a ' value".into());
    }
    Ok(())
}

/// `find_shada_parameter`: the text after the part `ty` of 'shada', none when it has no such part (`n` is always the last one).
pub(super) fn find_shada_parameter(shada: &str, ty: u8) -> Option<&str> {
    let mut i = 0;
    let b = shada.as_bytes();
    while i < b.len() {
        if b[i] == ty {
            return Some(&shada[i + 1..]);
        }
        if b[i] == b'n' {
            break;
        }
        i = i + shada[i..].find(',')?;
        i += 1;
    }
    None
}

/// `get_shada_parameter`: the number after the part `ty`, -1 when it has none (none when there is no such part).
pub(super) fn shada_parameter(shada: &str, ty: u8) -> Option<i64> {
    let p = find_shada_parameter(shada, ty)?;
    let digits = p.bytes().take_while(u8::is_ascii_digit).count();
    Some(if digits == 0 {
        -1
    } else {
        p[..digits].parse().unwrap_or(i64::MAX)
    })
}

/// `stdpath('state')/<name>//`, the default of 'viewdir' and 'undodir'.
fn default_state_dir(name: &str) -> String {
    let state = std::env::var("XDG_STATE_HOME")
        .ok()
        .filter(|d| !d.is_empty())
        .or_else(|| {
            std::env::var("HOME")
                .ok()
                .map(|h| format!("{h}/.local/state"))
        })
        .unwrap_or_default();
    format!("{state}/rim/{name}//")
}

/// `check_signcolumn` without a window: the value is one of `opt_scl_values`, or `auto:<min>-<max>`.
fn signcolumn_valid(v: &str) -> bool {
    let words = [
        "yes", "no", "auto", "auto:1", "auto:2", "auto:3", "auto:4", "auto:5", "auto:6", "auto:7",
        "auto:8", "auto:9", "yes:1", "yes:2", "yes:3", "yes:4", "yes:5", "yes:6", "yes:7", "yes:8",
        "yes:9", "number",
    ];
    if opt_strings_flags(v, &words, false).is_ok() {
        return !v.is_empty();
    }
    let b = v.as_bytes();
    if !v.starts_with("auto:")
        || b.len() != 8
        || !b[5].is_ascii_digit()
        || b[6] != b'-'
        || !b[7].is_ascii_digit()
    {
        return false;
    }
    let (min, max) = (i32::from(b[5] - b'0'), i32::from(b[7] - b'0'));
    !(min < 1 || max < 2 || min > 8 || min >= max)
}

/// `vim_isprintc` of a key number.
fn key_is_printable(n: i64) -> bool {
    match u32::try_from(n).ok().and_then(char::from_u32) {
        Some(c) if (' '..='~').contains(&c) => true,
        // A char of 0x80 to 0xFF is not printable by itself in UTF-8; a larger one is when `utf_printable` says so.
        Some(c) if u32::from(c) >= 0x100 => super::graphemes::transchar(c).is_none(),
        _ => false,
    }
}

/// 'selection': `p_sel` is `i`, `e` or `o`.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub enum Selection {
    #[default]
    Inclusive,
    Exclusive,
    Old,
}

impl Selection {
    fn parse(v: &str) -> Option<Selection> {
        match v {
            "inclusive" => Some(Selection::Inclusive),
            "exclusive" => Some(Selection::Exclusive),
            "old" => Some(Selection::Old),
            _ => None,
        }
    }

    fn name(self) -> &'static str {
        match self {
            Selection::Inclusive => "inclusive",
            Selection::Exclusive => "exclusive",
            Selection::Old => "old",
        }
    }
}

/// What `options.lua` says about the value of a string option, for `stropt_get_newval`.
#[derive(Clone, Copy, Default)]
pub(super) struct Meta {
    /// `P_COMMA`: a comma separated list; `P_ONECOMMA`: one that cannot have two commas in a row (implies `comma`).
    pub(super) comma: bool,
    onecomma: bool,
    /// `P_COLON`: items of the form `key:value`.
    colon: bool,
    /// `P_NODUP`: an item is never in the list twice.
    nodup: bool,
    /// `P_FLAGLIST`: a list of one-character flags.
    flaglist: bool,
    /// `P_EXPAND`: environment variables and `~` are expanded.
    pub(super) expand: bool,
}

/// The `list = ..`, `deny_duplicates` and `expand` of an option in `options.lua`.
pub(super) fn meta(name: &str) -> Meta {
    let m = Meta::default();
    match name {
        "vartabstop" | "varsofttabstop" | "mousescroll" => Meta { comma: true, ..m },
        "foldmarker" => Meta {
            comma: true,
            onecomma: true,
            nodup: true,
            ..m
        },
        "foldopen" | "foldclose" | "display" => Meta {
            comma: true,
            onecomma: true,
            nodup: true,
            ..m
        },
        "fillchars" | "listchars" => Meta {
            comma: true,
            onecomma: true,
            colon: true,
            nodup: true,
            ..m
        },
        "isfname" | "isident" | "iskeyword" => Meta {
            comma: true,
            nodup: true,
            ..m
        },
        "shell" => Meta { expand: true, ..m },
        "verbosefile" => Meta { expand: true, ..m },
        "runtimepath" => Meta {
            comma: true,
            onecomma: true,
            nodup: true,
            expand: true,
            ..m
        },
        "viewdir" => Meta { expand: true, ..m },
        "undodir" | "directory" => Meta {
            comma: true,
            onecomma: true,
            nodup: true,
            expand: true,
            ..m
        },
        "shada" => Meta {
            comma: true,
            onecomma: true,
            nodup: true,
            ..m
        },
        "shadafile" => Meta { expand: true, ..m },
        "viewoptions" | "sessionoptions" => Meta {
            comma: true,
            onecomma: true,
            nodup: true,
            ..m
        },
        "path" | "cdpath" => Meta {
            comma: true,
            nodup: true,
            expand: true,
            ..m
        },
        "tags" => Meta {
            comma: true,
            onecomma: true,
            nodup: true,
            expand: true,
            ..m
        },
        "errorformat" | "grepformat" => Meta {
            comma: true,
            onecomma: true,
            nodup: true,
            ..m
        },
        "grepprg" | "makeprg" | "makeef" | "errorfile" | "keywordprg" => Meta { expand: true, ..m },
        "dictionary" | "thesaurus" => Meta {
            comma: true,
            onecomma: true,
            nodup: true,
            expand: true,
            ..m
        },
        "complete" | "completeopt" | "cinkeys" | "cinoptions" | "cinwords" | "cinscopedecls" => {
            Meta {
                comma: true,
                onecomma: true,
                nodup: true,
                ..m
            }
        }
        "virtualedit" => Meta {
            comma: true,
            onecomma: true,
            nodup: true,
            ..m
        },
        "suffixesadd" => Meta {
            comma: true,
            onecomma: true,
            nodup: true,
            ..m
        },
        "diffanchors" => Meta {
            comma: true,
            onecomma: true,
            ..m
        },
        "diffopt" => Meta {
            comma: true,
            onecomma: true,
            colon: true,
            nodup: true,
            ..m
        },
        "suffixes" | "casemap" | "wildoptions" | "jumpoptions" | "switchbuf" | "scrollopt"
        | "wildignore" | "eventignore" | "eventignorewin" => Meta {
            comma: true,
            onecomma: true,
            nodup: true,
            ..m
        },
        "messagesopt" => Meta {
            comma: true,
            onecomma: true,
            colon: true,
            nodup: true,
            ..m
        },
        "guicursor" => Meta {
            comma: true,
            onecomma: true,
            colon: true,
            nodup: true,
            ..m
        },
        "wildmode" => Meta {
            comma: true,
            onecomma: true,
            colon: true,
            ..m
        },
        "shortmess" | "mouse" | "cpoptions" | "breakat" | "concealcursor" => Meta {
            flaglist: true,
            ..m
        },
        "breakindentopt" => Meta {
            comma: true,
            onecomma: true,
            colon: true,
            nodup: true,
            ..m
        },
        "cursorlineopt" => Meta {
            comma: true,
            onecomma: true,
            nodup: true,
            ..m
        },
        "winhighlight" => Meta {
            comma: true,
            onecomma: true,
            colon: true,
            nodup: true,
            ..m
        },
        "whichwrap" => Meta {
            comma: true,
            flaglist: true,
            ..m
        },
        "comments" => Meta {
            comma: true,
            onecomma: true,
            nodup: true,
            ..m
        },
        "formatoptions" => Meta {
            flaglist: true,
            ..m
        },
        "matchpairs" | "nrformats" => Meta {
            comma: true,
            onecomma: true,
            nodup: true,
            ..m
        },
        "debug" => Meta { comma: true, ..m },
        "belloff" => Meta {
            comma: true,
            onecomma: true,
            nodup: true,
            ..m
        },
        "tabclose" => Meta {
            comma: true,
            onecomma: true,
            nodup: true,
            ..m
        },
        "backspace" => Meta {
            comma: true,
            onecomma: true,
            nodup: true,
            ..m
        },
        _ => m,
    }
}

/// The flag values of 'virtualedit' (`OptVeFlags` of Neovim: the bits `opt_strings_flags` gives `block, insert, all, onemore, none, NONE`).
pub(super) const VE_BLOCK: u8 = 1;
pub(super) const VE_INSERT: u8 = 2;
pub(super) const VE_ALL: u8 = 4;
pub(super) const VE_ONEMORE: u8 = 8;
const VE_NONE: u8 = 16;
const VE_NONE_U: u8 = 32;
/// `kOptVeFlagBlock` and `kOptVeFlagInsert` of Neovim: each tests its own bit or `all`.
pub(super) const VE_BLOCK_MASK: u8 = 0x05;
pub(super) const VE_INSERT_MASK: u8 = 0x06;

/// `opt_strings_flags(value, opt_ve_values, flags, true)`: names separated by commas (a trailing comma is allowed).
fn opt_ve_flags(value: &str) -> Option<u8> {
    let mut flags = 0u8;
    if value.is_empty() {
        return Some(0);
    }
    let parts: Vec<&str> = value.split(',').collect();
    for (i, part) in parts.iter().enumerate() {
        if part.is_empty() {
            if i + 1 == parts.len() {
                break;
            }
            return None;
        }
        let (bit, _) = [
            (VE_BLOCK, "block"),
            (VE_INSERT, "insert"),
            (VE_ALL, "all"),
            (VE_ONEMORE, "onemore"),
            (VE_NONE, "none"),
            (VE_NONE_U, "NONE"),
        ]
        .into_iter()
        .find(|(_, w)| w == part)?;
        flags |= bit;
    }
    Some(flags)
}

/// `get_ve_flags`: the flags of the window's own value, else of the global one, without the "none" bits.
pub(super) fn ve_flags(local: &str, global: &str) -> u8 {
    let s = if local.is_empty() { global } else { local };
    opt_ve_flags(s).unwrap_or(0) & !(VE_NONE | VE_NONE_U)
}

/// `skiptowhite_esc`: the next blank, a backslash (or `Ctrl-V`) takes the char after it.
pub(super) fn skip_to_white_esc(b: &[u8], mut i: usize) -> usize {
    while i < b.len() && b[i] != b' ' && b[i] != b'\t' {
        if (b[i] == b'\\' || b[i] == 0x16) && i + 1 < b.len() {
            i += 1;
        }
        i += 1;
    }
    i.min(b.len())
}

/// `option_is_window_local`: the options of `options.lua` whose only scope is the window.
pub(super) fn is_window_local(name: &str) -> bool {
    const WIN: &[&str] = &[
        "arabic",
        "breakindent",
        "breakindentopt",
        "colorcolumn",
        "concealcursor",
        "conceallevel",
        "cursorbind",
        "cursorcolumn",
        "cursorline",
        "cursorlineopt",
        "diff",
        "eventignorewin",
        "foldcolumn",
        "foldenable",
        "foldexpr",
        "foldignore",
        "foldlevel",
        "foldmarker",
        "foldmethod",
        "foldminlines",
        "foldnestmax",
        "foldtext",
        "lhistory",
        "linebreak",
        "list",
        "number",
        "numberwidth",
        "previewwindow",
        "relativenumber",
        "rightleft",
        "rightleftcmd",
        "scroll",
        "scrollbind",
        "signcolumn",
        "smoothscroll",
        "spell",
        "statuscolumn",
        "winblend",
        "winfixbuf",
        "winfixheight",
        "winfixwidth",
        "winhighlight",
        "winpinned",
        "wrap",
    ];
    WIN.contains(&name)
}

/// The long name of the option an argument of `:set` sets (`nowrap`, `invlist`, `ts=4`), if it is one.
pub(super) fn set_word_option(word: &str) -> Option<&'static str> {
    let n = &word[..word
        .find(|c: char| !(c.is_ascii_alphanumeric() || c == '_'))
        .unwrap_or(word.len())];
    long(n)
        .or_else(|| n.strip_prefix("no").and_then(long))
        .or_else(|| n.strip_prefix("inv").and_then(long))
}

/// The arguments of a `:set` line, each one an option `do_set` sets before it reads the next (`OptionSet` runs between them),
/// as `do_set` steps over them: up to a blank, taking a blank after a backslash, and one more word after a `=` that follows
/// blanks.
pub(super) fn set_words(args: &str, modeline: bool) -> Vec<&str> {
    let b = args.as_bytes();
    let white = |c: u8| c == b' ' || c == b'\t';
    let skipwhite = |mut i: usize| {
        while i < b.len() && white(b[i]) {
            i += 1;
        }
        i
    };
    let mut out = Vec::new();
    let mut arg = skipwhite(0);
    while arg < b.len() {
        let start = arg;
        if !modeline
            && args[arg..].starts_with("all")
            && !b.get(arg + 3).is_some_and(u8::is_ascii_alphabetic)
        {
            arg = skipwhite(arg + 3 + usize::from(b.get(arg + 3) == Some(&b'&')));
        } else {
            // `do_one_set_option` leaves the pointer on what follows a known name and blanks (`:set ai  ?`).
            let name = arg
                + [2, 3]
                    .into_iter()
                    .find(|&n| args[arg..].starts_with(["no", "inv"][n - 2]))
                    .unwrap_or(0);
            let end = name
                + b[name..]
                    .iter()
                    .take_while(|c| c.is_ascii_alphabetic())
                    .count();
            if long(&args[name..end]).is_some() {
                let mut p = skipwhite(end);
                if matches!(b.get(p), Some(b'+' | b'^' | b'-')) && b.get(p + 1) == Some(&b'=') {
                    p += 1;
                }
                if b.get(p).is_some_and(|c| b"?=:!&<".contains(c)) {
                    arg = p;
                }
            }
            for _ in 0..2 {
                arg = skip_to_white_esc(b, arg);
                arg = skipwhite(arg);
                if b.get(arg) != Some(&b'=') {
                    break;
                }
            }
        }
        // The blanks after it stay: an error quotes them.
        out.push(&args[start..arg]);
    }
    out
}

/// `is_tty_option`: `name` is all a TTY option (`t_Co`, `term`, `ttytype`, `t_` and two chars).
pub fn is_tty_option(name: &str) -> bool {
    find_tty_option_end(name) == Some(name.len())
}

/// `find_tty_option_end`: where the name of a TTY option or keycode option (`t_Co`, `<t_Co>`, `<Esc>`, `term`) ends.
fn find_tty_option_end(arg: &str) -> Option<usize> {
    if arg == "term" || arg == "ttytype" {
        return Some(arg.len());
    }
    let b = arg.as_bytes();
    let g = |i: usize| b.get(i).copied().unwrap_or(0);
    let delimit = g(0) == b'<';
    let mut p = usize::from(delimit);
    if g(p) == b't' && g(p + 1) == b'_' && g(p + 2) != 0 && g(p + 3) != 0 {
        p += 4;
    } else if delimit {
        while g(p) != 0 && g(p) != b'>' {
            p += 1;
        }
    }
    if delimit {
        if g(p) != b'>' {
            return None;
        }
        p += 1;
    }
    (p != 0).then_some(p)
}

/// `K_ZERO`, `K_KENTER` as Neovim numbers them (`-(a + (b << 8))`).
const K_ZERO: i64 = -22783;
const K_KENTER: i64 = -16715;

/// `string_to_key`: a key name, a control char or a char as the value of 'wildchar' (0: not a key).
pub(super) fn string_to_key(arg: &str) -> i64 {
    let b = arg.as_bytes();
    if b.first() == Some(&b'<') && b.len() > 1 {
        return super::script::option_key(arg).map_or(0, |(n, _)| n);
    }
    if b.first() == Some(&b'^') && b.len() > 1 {
        let key = i64::from(b[1].to_ascii_uppercase() ^ 0x40);
        return if key == 0 { K_ZERO } else { key };
    }
    b.first().map_or(0, |&c| i64::from(c))
}

/// `option_value2string` of 'wildchar' and 'wildcharm': the key name when it has one (`get_special_key_name`), else the char
/// as `transchar` writes it.
fn key_name(n: i64) -> String {
    if super::script::key_has_name(n) {
        return super::script::special_key_name(n);
    }
    match n {
        0 => "0".into(),
        // `transchar`: a control char is `^X`, one of 0x80 to 0xFF or past it is `<ea>` or `<0438>` in UTF-8.
        n => match u8::try_from(n) {
            Ok(c) if (b' '..=b'~').contains(&c) => char::from(c).to_string(),
            Ok(c) if c < b' ' || c == 0x7f => format!("^{}", char::from(c ^ 0x40)),
            _ if n > 0xffff => format!("<{n:06x}>"),
            _ if n > 0xff => format!("<{n:04x}>"),
            _ => format!("<{n:02x}>"),
        },
    }
}

/// `find_dup_item`: where `new` is an item of `orig` (whole items for a comma list), if it is.
fn find_dup_item(orig: &str, new: &str, comma: bool) -> Option<usize> {
    let (ob, nb) = (orig.as_bytes(), new.as_bytes());
    let mut bs = 0;
    for s in 0..ob.len() {
        if (!comma || s == 0 || (ob[s - 1] == b',' && bs & 1 == 0))
            && ob[s..].starts_with(nb)
            && (!comma || ob.get(s + nb.len()).is_none_or(|&c| c == b','))
        {
            return Some(s);
        }
        // Count backslashes. Only a comma with an even number of backslashes or a single backslash preceded by a comma before it is
        // recognized as a separator.
        if (s > 1 && ob[s - 1] == b'\\' && ob[s - 2] != b',') || (s == 1 && ob[s - 1] == b'\\') {
            bs += 1;
        } else {
            bs = 0;
        }
    }
    None
}

/// `find_key_item`: the item of `src` that starts with `key` (up to and with its colon): where it is and how long.
fn find_key_item(src: &str, key: &str) -> Option<(usize, usize)> {
    let b = src.as_bytes();
    (0..b.len())
        .find(|&p| (p == 0 || b[p - 1] == b',') && b[p..].starts_with(key.as_bytes()))
        .map(|p| (p, src[p..].find(',').unwrap_or(src.len() - p)))
}

/// `remove_comma_item`: the item and the comma after it, or before it for the last one.
fn remove_comma_item(s: &mut String, item: usize, len: usize) {
    if s.as_bytes().get(item + len) == Some(&b',') {
        s.replace_range(item..item + len + 1, "");
    } else if item > 0 && s.as_bytes()[item - 1] == b',' {
        s.replace_range(item - 1..item + len, "");
    } else {
        s.truncate(item);
    }
}

/// `remove_key_item`: every item with the key, except the one at `skip`.
fn remove_key_item(s: &mut String, key: &str, skip: Option<usize>) {
    while let Some((mut found, mut len)) = find_key_item(s, key) {
        if Some(found) == skip {
            let mut next = found + len;
            if s.as_bytes().get(next) == Some(&b',') {
                next += 1;
            }
            match find_key_item(&s[next..], key) {
                Some((f, l)) => (found, len) = (next + f, l),
                None => break,
            }
        }
        remove_comma_item(s, found, len);
    }
}

fn append_item(s: &mut String, item: &str) {
    if !s.is_empty() {
        s.push(',');
    }
    s.push_str(item);
}

fn prepend_item(s: &mut String, item: &str) {
    s.insert_str(
        0,
        &if s.is_empty() {
            item.to_string()
        } else {
            format!("{item},")
        },
    );
}

/// `stropt_handle_keymatch`: the items of `new` one by one, a `key:value` one replacing the item of `orig` with its key. False
/// when `new` is one plain item (the caller does the usual add or remove).
fn stropt_handle_keymatch(orig: &str, new: &mut String, op: Op) -> bool {
    if !new.contains([':', ',']) {
        return false;
    }
    let copy = std::mem::replace(new, orig.to_string());
    for item in copy.split(',').filter(|i| !i.is_empty()) {
        let add = |new: &mut String| {
            if op == Op::Prepend {
                prepend_item(new, item)
            } else {
                append_item(new, item)
            }
        };
        if let Some(colon) = item.find(':') {
            let key = &item[..=colon];
            match op {
                Op::Add | Op::Prepend => match find_key_item(new, key) {
                    // An exact duplicate stays where it is, the other items with its key go.
                    Some((found, len)) if len == item.len() && &new[found..found + len] == item => {
                        remove_key_item(new, key, Some(found))
                    }
                    Some(_) => {
                        remove_key_item(new, key, None);
                        add(new);
                    }
                    None => add(new),
                },
                Op::Remove => remove_key_item(new, key, None),
                Op::None => {}
            }
        } else {
            let found = find_dup_item(new, item, true);
            match (op, found) {
                (Op::Add | Op::Prepend, None) => add(new),
                (Op::Remove, Some(f)) => remove_comma_item(new, f, item.len()),
                _ => {}
            }
        }
    }
    true
}

/// `stropt_remove_dupflags`: of a flag that appears more than once only the last one stays.
fn stropt_remove_dupflags(new: &str, m: Meta) -> String {
    let mut v = new.as_bytes().to_vec();
    let mut i = 0;
    while i < v.len() {
        // `flags & kOptFlagOneComma` is also true for a plain comma list.
        if m.comma {
            if v[i] != b',' && v.get(i + 1) == Some(&b',') && v[i + 2..].contains(&v[i]) {
                v.drain(i..i + 2);
                continue;
            }
        } else if v[i + 1..].contains(&v[i]) {
            v.remove(i);
            continue;
        }
        i += 1;
    }
    String::from_utf8_lossy(&v).into_owned()
}

/// `stropt_get_newval`: the value `:set name=value`, `+=`, `^=` or `-=` gives, and how much of `value` it took (up to a
/// blank, a backslash takes the char after it).
fn stropt_get_newval(m: Meta, orig: &str, value: &str, mut op: Op) -> (String, usize) {
    // `stropt_copy_value`.
    let (mut new, mut i) = (String::new(), 0);
    let vb = value.as_bytes();
    while i < vb.len() && vb[i] != b' ' && vb[i] != b'\t' {
        if vb[i] == b'\\' && i + 1 < vb.len() {
            i += 1;
        }
        let c = value[i..].chars().next().expect("a char");
        new.push(c);
        i += c.len_utf8();
    }
    let used = i;
    // `stropt_expand_envvar`: not when adding without a comma.
    if m.expand && (op == Op::None || m.comma) {
        new = super::script::expand_env_opt(&new, false, false, true);
    }
    if m.comma && m.colon && op != Op::None && stropt_handle_keymatch(orig, &mut new, op) {
        // fully handled
    } else {
        // Locate `new` in `orig` when removing it and when adding to avoid duplicates.
        let mut at = None;
        if op == Op::Remove || m.nodup {
            at = find_dup_item(orig, &new, m.comma);
            // Do not add if already there.
            if matches!(op, Op::Add | Op::Prepend) && at.is_some() {
                op = Op::None;
                new = orig.to_string();
            }
        }
        match op {
            Op::Add | Op::Prepend => {
                // Concatenate the two strings; add a ',' if needed.
                let comma = m.comma && !orig.is_empty() && !new.is_empty();
                let sep = if comma { "," } else { "" };
                if op == Op::Add {
                    let mut len = orig.len();
                    // Strip a trailing comma, would get 2.
                    if comma
                        && len > 1
                        && m.onecomma
                        && orig.ends_with(',')
                        && orig.as_bytes()[len - 2] != b'\\'
                    {
                        len -= 1;
                    }
                    new = format!("{}{sep}{new}", &orig[..len]);
                } else {
                    new = format!("{new}{sep}{orig}");
                }
            }
            Op::Remove => {
                // `stropt_remove_val`: with the comma after it, or before it when it is not the first.
                let (mut start, mut len) = (at.unwrap_or(orig.len()), new.len());
                new = orig.to_string();
                if start < orig.len() {
                    if m.comma {
                        if start == 0 {
                            len += usize::from(orig.as_bytes().get(len) == Some(&b','));
                        } else {
                            start -= 1;
                            len += 1;
                        }
                    }
                    new.replace_range(start..(start + len).min(orig.len()), "");
                }
            }
            Op::None => {}
        }
    }
    if m.flaglist {
        new = stropt_remove_dupflags(&new, m);
    }
    (new, used)
}

/// The window-local options (`scope = { 'win' }` in `options.lua`) of a window, and its local `scrolloff` (global-local:
/// `None` follows the global value, `-1` in Neovim). `Options` keeps the fields of the same names only as a scratch area
/// for `set_one`, `show` and `lookup`: `Editor::win_in` fills them from the window, `Editor::win_out` takes them back.
#[derive(Clone, PartialEq, Debug)]
pub struct WinOpts {
    pub number: bool,
    pub relativenumber: bool,
    pub numberwidth: usize,
    pub cursorline: bool,
    pub cursorcolumn: bool,
    pub colorcolumn: String,
    pub wrap: bool,
    pub list: bool,
    pub smoothscroll: bool,
    pub scrollbind: bool,
    pub cursorbind: bool,
    pub diff: bool,
    /// What `diff_win_options` saved for `ex_diffoff` (`w_p_diff_saved`, `w_p_scb_save`...).
    pub diff_save: super::diff::DiffSave,
    pub winfixheight: bool,
    pub winfixwidth: bool,
    pub winfixbuf: bool,
    pub winpinned: bool,
    pub previewwindow: bool,
    pub rightleft: bool,
    pub rightleftcmd: String,
    pub linebreak: bool,
    pub arabic: bool,
    pub breakindent: bool,
    pub breakindentopt: String,
    pub conceallevel: usize,
    pub concealcursor: String,
    pub cursorlineopt: String,
    pub winhighlight: String,
    /// `parse_winhl_opt` invalidated the items of the window's namespace (`hl_valid++`) and then refused the value: the value stays and
    /// changes nothing until one is taken.
    pub winhl_dead: bool,
    pub scrolloff: Option<usize>,
    /// `'sidescrolloff'`, global-local as `'scrolloff'`.
    pub sidescrolloff: Option<usize>,
    /// `'scrolloffpad'`, global-local as `'scrolloff'`.
    pub scrolloffpad: Option<usize>,
    /// `'scroll'`: the lines `Ctrl+D` and `Ctrl+U` scroll; half the window height when its height changes.
    pub scroll: usize,
    /// `'fillchars'` of the window (`w_p_fcs`), global-local: empty follows the global value.
    pub fillchars: String,
    /// `'listchars'` of the window (`w_p_lcs`), global-local likewise.
    pub listchars: String,
    /// 'statusline' of the window (`w_p_stl`), global-local: empty follows the global value.
    pub statusline: String,
    /// 'winbar' of the window (`w_p_wbr`), global-local like 'statusline'.
    pub winbar: String,
    /// 'showbreak' of the window (`w_p_sbr`), global-local: empty follows the global value, `NONE` is none.
    pub showbreak: String,
    /// 'virtualedit' of the window (`w_p_ve`), global-local: empty follows the global value.
    pub ve: String,
    /// The fold options (`wo_fen`...).
    pub fold: FoldOpts,
}

impl Default for WinOpts {
    fn default() -> Self {
        let o = Options::start();
        Self {
            number: o.number,
            relativenumber: o.relativenumber,
            numberwidth: o.numberwidth,
            cursorline: o.cursorline,
            cursorcolumn: o.cursorcolumn,
            colorcolumn: o.colorcolumn.clone(),
            wrap: o.wrap,
            list: o.list,
            smoothscroll: o.smoothscroll,
            scrollbind: o.scrollbind,
            cursorbind: o.cursorbind,
            diff: o.diff,
            diff_save: Default::default(),
            winfixheight: o.winfixheight,
            winfixwidth: o.winfixwidth,
            winfixbuf: o.winfixbuf,
            winpinned: o.winpinned,
            previewwindow: o.previewwindow,
            rightleft: o.rightleft,
            rightleftcmd: o.rightleftcmd.clone(),
            linebreak: o.linebreak,
            arabic: o.arabic,
            breakindent: o.breakindent,
            breakindentopt: o.breakindentopt.clone(),
            conceallevel: o.conceallevel,
            concealcursor: o.concealcursor.clone(),
            cursorlineopt: o.cursorlineopt.clone(),
            winhighlight: o.winhighlight.clone(),
            winhl_dead: o.winhl_dead,
            scrolloff: None,
            sidescrolloff: None,
            scrolloffpad: None,
            scroll: o.scroll,
            fillchars: String::new(),
            listchars: String::new(),
            statusline: String::new(),
            winbar: String::new(),
            showbreak: String::new(),
            ve: String::new(),
            fold: o.fold.clone(),
        }
    }
}

impl WinOpts {
    /// `w_p_culopt_flags`.
    pub fn culopt(&self) -> u8 {
        culopt_flags(&self.cursorlineopt).unwrap_or(0)
    }

    /// 'cursorline' highlights the text of the cursor line (`w_p_culopt_flags != kOptCuloptFlagNumber`).
    pub fn cul_text(&self) -> bool {
        self.cursorline && self.culopt() != CULOPT_NUMBER
    }

    /// `use_cursor_line_highlight`: 'cursorline' highlights the number, sign and fold columns of the cursor line.
    pub fn cul_number(&self) -> bool {
        self.cursorline && self.culopt() & CULOPT_NUMBER != 0
    }

    /// The scratch fields of `o` as window values; `scrolloff` is not read (see `Editor::win_out`).
    pub fn load(o: &Options, scrolloff: Option<usize>, sidescrolloff: Option<usize>) -> Self {
        Self {
            number: o.number,
            relativenumber: o.relativenumber,
            numberwidth: o.numberwidth,
            cursorline: o.cursorline,
            cursorcolumn: o.cursorcolumn,
            colorcolumn: o.colorcolumn.clone(),
            wrap: o.wrap,
            list: o.list,
            smoothscroll: o.smoothscroll,
            scrollbind: o.scrollbind,
            cursorbind: o.cursorbind,
            diff: o.diff,
            diff_save: Default::default(),
            winfixheight: o.winfixheight,
            winfixwidth: o.winfixwidth,
            winfixbuf: o.winfixbuf,
            winpinned: o.winpinned,
            previewwindow: o.previewwindow,
            rightleft: o.rightleft,
            rightleftcmd: o.rightleftcmd.clone(),
            linebreak: o.linebreak,
            arabic: o.arabic,
            breakindent: o.breakindent,
            breakindentopt: o.breakindentopt.clone(),
            conceallevel: o.conceallevel,
            concealcursor: o.concealcursor.clone(),
            cursorlineopt: o.cursorlineopt.clone(),
            winhighlight: o.winhighlight.clone(),
            winhl_dead: o.winhl_dead,
            scrolloff,
            sidescrolloff,
            scrolloffpad: None,
            scroll: o.scroll,
            fillchars: String::new(),
            listchars: String::new(),
            statusline: String::new(),
            winbar: String::new(),
            showbreak: String::new(),
            ve: String::new(),
            fold: o.fold.clone(),
        }
    }

    /// The fields `from` has for the options in `names` (what `:set` writes to the global values of a window).
    pub fn take_named(&mut self, from: &WinOpts, names: &[&str]) {
        let has = |n: &str| names.contains(&n);
        if has("number") {
            self.number = from.number;
        }
        if has("relativenumber") {
            self.relativenumber = from.relativenumber;
        }
        if has("numberwidth") {
            self.numberwidth = from.numberwidth;
        }
        if has("scroll") {
            self.scroll = from.scroll;
        }
        if has("cursorline") {
            self.cursorline = from.cursorline;
        }
        if has("cursorcolumn") {
            self.cursorcolumn = from.cursorcolumn;
        }
        if has("colorcolumn") {
            self.colorcolumn.clone_from(&from.colorcolumn);
        }
        if has("wrap") {
            self.wrap = from.wrap;
        }
        if has("list") {
            self.list = from.list;
        }
        if has("smoothscroll") {
            self.smoothscroll = from.smoothscroll;
        }
        if has("scrollbind") {
            self.scrollbind = from.scrollbind;
        }
        if has("cursorbind") {
            self.cursorbind = from.cursorbind;
        }
        if has("diff") {
            self.diff = from.diff;
        }
        if has("winfixheight") {
            self.winfixheight = from.winfixheight;
        }
        if has("previewwindow") {
            self.previewwindow = from.previewwindow;
        }
        for (n, copy) in [
            (
                "foldenable",
                &(|a: &mut FoldOpts, b: &FoldOpts| a.enable = b.enable)
                    as &dyn Fn(&mut FoldOpts, &FoldOpts),
            ),
            ("foldlevel", &|a, b| a.level = b.level),
            ("foldmethod", &|a, b| a.method = b.method.clone()),
            ("foldminlines", &|a, b| a.minlines = b.minlines),
            ("foldnestmax", &|a, b| a.nestmax = b.nestmax),
            ("foldmarker", &|a, b| a.marker = b.marker.clone()),
            ("foldignore", &|a, b| a.ignore = b.ignore.clone()),
            ("foldexpr", &|a, b| a.expr = b.expr.clone()),
            ("foldtext", &|a, b| a.text = b.text.clone()),
            ("foldcolumn", &|a, b| a.column = b.column.clone()),
            ("signcolumn", &|a, b| a.signcolumn = b.signcolumn.clone()),
            ("statuscolumn", &|a, b| {
                a.statuscolumn = b.statuscolumn.clone()
            }),
            ("eventignorewin", &|a, b| {
                a.eventignorewin = b.eventignorewin.clone()
            }),
            ("lhistory", &|a, b| a.lhistory = b.lhistory),
        ] {
            if has(n) {
                copy(&mut self.fold, &from.fold);
            }
        }
        if has("winpinned") {
            self.winpinned = from.winpinned;
        }
        if has("winfixbuf") {
            self.winfixbuf = from.winfixbuf;
        }
        if has("winfixwidth") {
            self.winfixwidth = from.winfixwidth;
        }
        if has("rightleft") {
            self.rightleft = from.rightleft;
        }
        if has("rightleftcmd") {
            self.rightleftcmd.clone_from(&from.rightleftcmd);
        }
        if has("linebreak") {
            self.linebreak = from.linebreak;
        }
        if has("arabic") {
            self.arabic = from.arabic;
        }
        if has("breakindent") {
            self.breakindent = from.breakindent;
        }
        if has("breakindentopt") {
            self.breakindentopt.clone_from(&from.breakindentopt);
        }
        if has("conceallevel") {
            self.conceallevel = from.conceallevel;
        }
        if has("concealcursor") {
            self.concealcursor.clone_from(&from.concealcursor);
        }
        if has("cursorlineopt") {
            self.cursorlineopt.clone_from(&from.cursorlineopt);
        }
        if has("winhighlight") {
            self.winhighlight.clone_from(&from.winhighlight);
            self.winhl_dead = from.winhl_dead;
        }
    }

    /// Fills the scratch fields of `o`; `scrolloff`, `sidescrolloff` and `fillchars` are the local value or else the one of `global`.
    pub fn store(&self, o: &mut Options, global: &Options) {
        (o.number, o.relativenumber, o.cursorline, o.wrap, o.list) = (
            self.number,
            self.relativenumber,
            self.cursorline,
            self.wrap,
            self.list,
        );
        (o.cursorcolumn, o.colorcolumn) = (self.cursorcolumn, self.colorcolumn.clone());
        (o.winfixheight, o.winfixwidth, o.numberwidth) =
            (self.winfixheight, self.winfixwidth, self.numberwidth);
        (o.previewwindow, o.winfixbuf, o.winpinned) =
            (self.previewwindow, self.winfixbuf, self.winpinned);
        (o.rightleft, o.rightleftcmd) = (self.rightleft, self.rightleftcmd.clone());
        (o.linebreak, o.breakindent, o.breakindentopt) = (
            self.linebreak,
            self.breakindent,
            self.breakindentopt.clone(),
        );
        (o.conceallevel, o.concealcursor) = (self.conceallevel, self.concealcursor.clone());
        o.cursorlineopt.clone_from(&self.cursorlineopt);
        o.winhighlight.clone_from(&self.winhighlight);
        o.winhl_dead = self.winhl_dead;
        o.arabic = self.arabic;
        o.smoothscroll = self.smoothscroll;
        (o.scrollbind, o.cursorbind, o.diff) = (self.scrollbind, self.cursorbind, self.diff);
        o.scrolloff = self.scrolloff.unwrap_or(global.scrolloff);
        o.sidescrolloff = self.sidescrolloff.unwrap_or(global.sidescrolloff);
        o.scrolloffpad = self.scrolloffpad.unwrap_or(global.scrolloffpad);
        o.local_fillchars = self.fillchars.clone();
        o.local_win_nums = [self.scrolloff, self.sidescrolloff, self.scrolloffpad];
        o.fillchars = if self.fillchars.is_empty() {
            global.fillchars.clone()
        } else {
            self.fillchars.clone()
        };
        o.local_listchars = self.listchars.clone();
        o.listchars = if self.listchars.is_empty() {
            global.listchars.clone()
        } else {
            self.listchars.clone()
        };
        o.local_showbreak = self.showbreak.clone();
        o.showbreak = if self.showbreak.is_empty() {
            global.showbreak.clone()
        } else {
            self.showbreak.clone()
        };
        o.local_ve = self.ve.clone();
        o.ve = if self.ve.is_empty() {
            global.ve.clone()
        } else {
            self.ve.clone()
        };
        o.local_statusline = self.statusline.clone();
        o.statusline = if self.statusline.is_empty() {
            global.statusline.clone()
        } else {
            self.statusline.clone()
        };
        o.local_winbar = self.winbar.clone();
        o.winbar = if self.winbar.is_empty() {
            global.winbar.clone()
        } else {
            self.winbar.clone()
        };
        o.scroll = self.scroll;
        o.fold = self.fold.clone();
    }
}

/// The type of an option.
#[derive(Clone, Copy, PartialEq)]
pub enum OptKind {
    Flag,
    Number,
    Text,
}

#[derive(Clone, Copy, PartialEq)]
enum Prefix {
    None,
    No,
    Inv,
}

#[derive(Clone, Copy, PartialEq)]
enum Op {
    None,
    Add,
    Prepend,
    Remove,
}

/// The default of 'statusline' (`options.lua`). Its Lua items are worked out in Vimscript by `stl::lua_item`.
pub const DEFAULT_STATUSLINE: &str = concat!(
    "%(%#(%#StatusLineRemote# @%.30(%{ v:lua.require('vim._core.util').remote_host() }%<%) %#) %)",
    "%<",
    "%f",
    "%( %h%w%m%r%{ v:lua.require('vim._core.util').term_exitcode() }%)",
    "%= ",
    "%(%-10S %)",
    "%{ &busy > 0 ? '\u{25d0}\u{202f}' : '' }",
    "%(%{ luaeval('(package.loaded[''vim.ui''] and vim.api.nvim_get_current_win() == tonumber(vim.g.actual_curwin or -1) and vim.ui.progress_status()) or '''' ')} %)",
    "%{% luaeval('(package.loaded[''vim.diagnostic''] and next(vim.diagnostic.count(0)) and vim.diagnostic.status() .. '' '') or '''' ') %}",
    "%(%k %)",
    "%{% &ruler ? &rulerformat : '' %}",
);

/// The default 'rulerformat' (`options.lua`): what the ruler of C drew before Neovim 0.13.
pub const DEFAULT_RULERFORMAT: &str = "%18(%l,%c%V%= %P%)%<";

/// The items of 'fillchars' (`fcs_tab`).
const FCS_ITEMS: &[&str] = &[
    "stl",
    "stlnc",
    "wbr",
    "horiz",
    "horizup",
    "horizdown",
    "vert",
    "vertleft",
    "vertright",
    "verthoriz",
    "fold",
    "foldopen",
    "foldclose",
    "foldsep",
    "foldinner",
    "diff",
    "msgsep",
    "eob",
    "lastline",
    "trunc",
    "truncrl",
];

/// `get_encoded_char_adv`: the char at the start of `s` (or the one a `\x`, `\u` or `\U` escape gives), and the rest.
fn encoded_char(s: &str) -> Option<(char, &str)> {
    let b = s.as_bytes();
    if b.first() == Some(&b'\\') && matches!(b.get(1), Some(b'x' | b'u' | b'U')) {
        let n = match b[1] {
            b'x' => 2,
            b'u' => 4,
            _ => 8,
        };
        let digits: String = s[2..]
            .chars()
            .take_while(char::is_ascii_hexdigit)
            .take(n)
            .collect();
        if !digits.is_empty() {
            let c = u32::from_str_radix(&digits, 16)
                .ok()
                .and_then(char::from_u32)?;
            return Some((c, &s[2 + digits.len()..]));
        }
    }
    let c = s.chars().next()?;
    Some((c, &s[c.len_utf8()..]))
}

/// `set_chars_option` for 'fillchars' (the check round): every item is `name:char` with a char one cell wide.
pub(in crate::editor) fn check_fillchars(value: &str) -> Result<(), Cow<'static, str>> {
    let mut p = value;
    while !p.is_empty() {
        let Some(name) = FCS_ITEMS
            .iter()
            .find(|n| p.strip_prefix(**n).is_some_and(|r| r.starts_with(':')))
        else {
            return Err("E474: Invalid argument".into());
        };
        let s = &p[name.len() + 1..];
        if s.is_empty() {
            return Err(format!("E1511: Wrong number of characters for field \"{name}\"").into());
        }
        let (c, rest) = encoded_char(s).ok_or_else(|| {
            Cow::Owned(format!("E1512: Wrong character width for field \"{name}\""))
        })?;
        if super::render::cell_width(c, 1) != 1 {
            return Err(format!("E1512: Wrong character width for field \"{name}\"").into());
        }
        if !(rest.is_empty() || rest.starts_with(',')) {
            return Err(format!("E1511: Wrong number of characters for field \"{name}\"").into());
        }
        p = rest.strip_prefix(',').unwrap_or(rest);
    }
    Ok(())
}

/// 'breakindentopt' as `briopt_check` takes it apart.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Briopt {
    pub shift: i32,
    pub min: i32,
    pub sbr: bool,
    pub list: i32,
    pub column: i32,
}

impl Default for Briopt {
    fn default() -> Self {
        Self {
            shift: 0,
            min: 20,
            sbr: false,
            list: 0,
            column: 0,
        }
    }
}

/// `briopt_check`: `shift:N` (negative too), `min:N`, `sbr`, `list:N` and `column:N`, comma separated; none for a value that is not one.
pub fn briopt_check(value: &str) -> Option<Briopt> {
    opt_strings_check(value, SCHEMA_BRIOPT).ok()?;
    let n = |k: &str, d: i32| opt_key_num(value, k).map_or(d, |n| n as i32);
    Some(Briopt {
        shift: n("shift", 0),
        min: n("min", 20),
        sbr: opt_key(value, "sbr").is_some(),
        list: n("list", 0),
        column: n("column", 0),
    })
}

/// The default 'listchars'.
pub const DEFAULT_LISTCHARS: &str = "tab:> ,trail:-,nbsp:+";

/// The default of 'formatlistpat'.
pub const DEFAULT_FORMATLISTPAT: &str = "^\\s*\\d\\+[\\]:.)}\\t ]\\s*";

/// 'listchars' as `set_chars_option` takes it apart (`lcs_chars`): an item that is not named is off.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct ListChars {
    pub eol: Option<char>,
    pub ext: Option<char>,
    pub nbsp: Option<char>,
    pub prec: Option<char>,
    pub space: Option<char>,
    pub lead: Option<char>,
    pub trail: Option<char>,
    pub conceal: Option<char>,
    /// `tab:` and `leadtab:`: the first char, the middle one and the optional last one.
    pub tab: Option<(char, char, Option<char>)>,
    pub leadtab: Option<(char, char, Option<char>)>,
    pub multispace: Vec<char>,
    pub leadmultispace: Vec<char>,
}

/// `set_chars_option` for 'listchars': the value in the form `name:chars` items, every char one cell wide.
pub(in crate::editor) fn parse_listchars(value: &str) -> Result<ListChars, Cow<'static, str>> {
    const NAMES: [&str; 12] = [
        "eol",
        "extends",
        "nbsp",
        "precedes",
        "space",
        "tab",
        "leadtab",
        "lead",
        "trail",
        "conceal",
        "multispace",
        "leadmultispace",
    ];
    let width_err = |n: &str| Cow::Owned(format!("E1512: Wrong character width for field \"{n}\""));
    let count_err = |n: &str| {
        Cow::Owned(format!(
            "E1511: Wrong number of characters for field \"{n}\""
        ))
    };
    // One char one cell wide.
    let one = |s: &str, n: &str| -> Result<(char, usize), Cow<'static, str>> {
        let (c, rest) = encoded_char(s).ok_or_else(|| width_err(n))?;
        if super::render::cell_width(c, 1) != 1 {
            return Err(width_err(n));
        }
        Ok((c, s.len() - rest.len()))
    };
    let mut out = ListChars::default();
    let (mut has_tab, mut has_leadtab) = (false, false);
    let mut p = value;
    while !p.is_empty() {
        let Some(name) = NAMES
            .iter()
            .find(|n| p.strip_prefix(**n).is_some_and(|r| r.starts_with(':')))
        else {
            return Err("E474: Invalid argument".into());
        };
        let mut s = &p[name.len() + 1..];
        if matches!(*name, "multispace" | "leadmultispace") {
            let mut list = Vec::new();
            while !s.is_empty() && !s.starts_with(',') {
                let (c, n) = one(s, name)?;
                list.push(c);
                s = &s[n..];
            }
            if list.is_empty() {
                return Err(count_err(name));
            }
            // The last one named counts.
            if *name == "multispace" {
                out.multispace = list
            } else {
                out.leadmultispace = list
            }
            p = s.strip_prefix(',').unwrap_or(s);
            continue;
        }
        if s.is_empty() {
            return Err(count_err(name));
        }
        let (c1, n) = one(s, name)?;
        s = &s[n..];
        let (mut c2, mut c3) = (None, None);
        if matches!(*name, "tab" | "leadtab") {
            if s.is_empty() {
                return Err(count_err(name));
            }
            let (c, n) = one(s, name)?;
            (c2, s) = (Some(c), &s[n..]);
            if !(s.is_empty() || s.starts_with(',')) {
                let (c, n) = one(s, name)?;
                (c3, s) = (Some(c), &s[n..]);
            }
        }
        if !(s.is_empty() || s.starts_with(',')) {
            return Err(count_err(name));
        }
        match *name {
            "eol" => out.eol = Some(c1),
            "extends" => out.ext = Some(c1),
            "nbsp" => out.nbsp = Some(c1),
            "precedes" => out.prec = Some(c1),
            "space" => out.space = Some(c1),
            "lead" => out.lead = Some(c1),
            "trail" => out.trail = Some(c1),
            "conceal" => out.conceal = Some(c1),
            "tab" => {
                (out.tab, has_tab) = (Some((c1, c2.expect("tab has a second char"), c3)), true)
            }
            _ => {
                (out.leadtab, has_leadtab) =
                    (Some((c1, c2.expect("leadtab has a second char"), c3)), true)
            }
        }
        p = s.strip_prefix(',').unwrap_or(s);
    }
    if has_leadtab && !has_tab {
        return Err("E1572: 'listchars' field \"leadtab\" requires \"tab\" to be specified".into());
    }
    Ok(out)
}

/// The char the 'fillchars' value `spec` gives for `item` (the last one named), or `default`.
pub fn fillchar(spec: &str, item: &str, default: char) -> char {
    let mut found = default;
    let mut p = spec;
    while !p.is_empty() {
        let Some(name) = FCS_ITEMS
            .iter()
            .find(|n| p.strip_prefix(**n).is_some_and(|r| r.starts_with(':')))
        else {
            break;
        };
        let Some((c, rest)) = encoded_char(&p[name.len() + 1..]) else {
            break;
        };
        if *name == item {
            found = c;
        }
        p = rest.strip_prefix(',').unwrap_or(rest);
    }
    if found == default {
        fcs_def(default)
    } else {
        found
    }
}

/// `set_chars_option`: a default of 'fillchars' that is not one cell wide ('ambiwidth' `double`) gives way to its `fallback`.
pub fn fcs_def(c: char) -> char {
    if super::render::cell_width(c, 1) == 1 {
        return c;
    }
    match c {
        '─' | '┴' | '┬' | '·' => '-',
        '│' | '┤' | '├' => '|',
        '┼' => '+',
        c => c,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn the_long_name_of_an_option_is_the_one_of_the_first_entry_that_has_it() {
        let scan = |name: &str| {
            if matches!(name, "vi" | "viminfo") {
                Some("shada")
            } else {
                NAMES
                    .iter()
                    .find(|&&(l, s, _)| l == name || s == Some(name))
                    .map(|n| n.0)
            }
        };
        let names = NAMES.iter().flat_map(|&(l, s, _)| [Some(l), s]).flatten();
        for name in names.chain(["vi", "viminfo", "", "nonesuch", "nu ", "NU"]) {
            assert_eq!(long(name), scan(name), "{name:?}");
        }
    }

    /// `:set all` of Neovim 0.13.0 in 80 columns (`script/cases/set_all.nvim.txt`, recorded with `nvim --headless -u NONE` by `tools/nvim_fixtures.py`): the cells
    /// are taken apart again and `layout_options` has to give the same text back.
    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn the_option_list_has_the_layout_of_neovim() {
        use unicode_width::UnicodeWidthStr;
        let recorded = include_str!("script/cases/set_all.nvim.txt");
        let lines: Vec<&str> = recorded.lines().skip(2).collect();
        // The length that decides the run of an item: a flag is 1, the others name, value and one.
        let len = |t: &str| {
            if t.contains('=') {
                t.trim_start()
                    .split_once('=')
                    .map_or(0, |(n, v)| n.len() + v.width() + 1)
            } else {
                1
            }
        };
        let cells = |l: &str| -> Vec<String> {
            let chars: Vec<char> = l.chars().collect();
            (0..chars.len())
                .step_by(20)
                .map(|c| {
                    chars[c..(c + 20).min(chars.len())]
                        .iter()
                        .collect::<String>()
                        .trim_end()
                        .to_string()
                })
                .filter(|c| !c.is_empty())
                .collect()
        };
        // A row of the first run has the gap between its cells (or is one short item); a long item is a row of its own.
        let run1_rows = lines
            .iter()
            .take_while(|l| l.trim_start().contains("  ") || len(l.trim_end()) <= 17)
            .count();
        let mut items: Vec<(String, usize)> = Vec::new();
        let cols = 4;
        // Run 1 goes down the columns first: the item `i` is in row `i % rows`, column `i / rows`.
        let rows: Vec<Vec<String>> = lines[..run1_rows].iter().map(|l| cells(l)).collect();
        for c in 0..cols {
            for r in &rows {
                if let Some(t) = r.get(c) {
                    items.push((t.clone(), len(t)));
                }
            }
        }
        for l in &lines[run1_rows..] {
            items.push((l.to_string(), len(l)));
        }
        assert_eq!(
            layout_options("--- Options ---", &items, 80),
            recorded.trim_end_matches('\n')
        );
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn set_flags_values_and_queries() {
        let mut o = Options::default();
        assert_eq!(
            o.set("nu? rnu? cul?"),
            Ok("nonumber\nnorelativenumber\nnocursorline".into()),
            "the defaults of Neovim"
        );
        assert_eq!(o.set("nu rnu cul"), Ok(String::new()));
        assert_eq!(o.set("nonu norelativenumber"), Ok(String::new()));
        assert!(!o.number && !o.relativenumber);
        assert_eq!(o.set("nu? rnu?"), Ok("nonumber\nnorelativenumber".into()));
        assert_eq!(o.set("rnu! invcul"), Ok(String::new()));
        assert!(o.relativenumber && !o.cursorline);
        assert_eq!(o.set("ts=8 bg=light"), Ok(String::new()));
        assert_eq!((o.tabstop, o.background), (8, Background::Light));
        assert_eq!(o.set("ts"), Ok("  tabstop=8".into()));
        assert_eq!(o.set("bg?"), Ok("  background=light".into()));
        assert_eq!(o.env(), Env::LIGHT);
        assert_eq!(
            o.set("tgc tgc? bg=dark bg?"),
            Ok("  termguicolors\n  background=dark".into())
        );
        assert_eq!(
            o.env(),
            Env {
                light: false,
                gui: true
            }
        );
        // A bare `:set` lists what is not at its default (the list itself is `showoptions`).
        assert!(o.set("").unwrap().starts_with("\n--- Options ---\n"));
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn new_options_and_helpers() {
        let mut o = Options::default();
        assert_eq!(o.set("et? sw? ts? ls? list? ic? scs? hls? is? so?"), Ok("noexpandtab\n  shiftwidth=8\n  tabstop=8\n  laststatus=2\nnolist\nnoignorecase\nnosmartcase\n  hlsearch\n  incsearch\n  scrolloff=0".into()));
        assert_eq!(
            (o.sw(), o.indent(6), o.indent(9)),
            (8, "      ".into(), "\t ".into())
        );
        assert_eq!(
            o.set("noet sw=2 list ic scs nohls nois so=3"),
            Ok(String::new())
        );
        assert_eq!((o.sw(), o.indent(9), o.scrolloff), (2, "\t ".into(), 3));
        assert_eq!(
            (o.case_pattern("ab"), o.case_pattern("aB")),
            ("(?i)ab".into(), "aB".into())
        );
        o.set("noscs").unwrap();
        assert_eq!(o.case_pattern("aB"), "(?i)aB");
        assert!(o.list && !o.hlsearch && !o.incsearch);
        assert_eq!(
            o.set("ft? ft=rust ft?"),
            Ok("  filetype=\n  filetype=rust".into())
        );
        assert_eq!(o.set("ft="), Ok(String::new()));
        assert!(o.filetype.is_empty());
        assert_eq!(o.set("sw=33"), Ok(String::new()));
        assert_eq!(
            o.set("so=x"),
            Err("E521: Number required after =: so=x".into())
        );
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn set_errors() {
        let mut o = Options::default();
        for (arg, err) in [
            ("foo", "E518: Unknown option: foo"),
            ("nofoo", "E518: Unknown option: nofoo"),
            ("foo=1", "E518: Unknown option: foo=1"),
            ("foo?", "E518: Unknown option: foo?"),
            ("ts=0", "E487: Argument must be positive: ts=0"),
            ("ts=x", "E521: Number required after =: ts=x"),
            (
                "bg=blue",
                "E474: Invalid value 'blue', expected one of: light, dark: bg=blue",
            ),
            ("nu=1", "E474: Invalid argument: nu=1"),
        ] {
            assert_eq!(o.set(arg), Err(err.into()), "{arg}");
        }
        o.touched.clear();
        assert_eq!(o, Options::default());
    }
}

/// The characters of a border (`parse_border_style`): top left corner, top, top right, right, bottom right, bottom, bottom left, left; an
/// empty one is not drawn. `shadow` has the blended `PmenuShadow` right and below.
#[derive(Clone, Debug, PartialEq, Eq)]
pub(super) struct Border {
    pub chars: [&'static str; 8],
    pub custom: Option<[String; 8]>,
    pub shadow: bool,
}

impl Border {
    /// The chars, as strings.
    pub fn chars(&self) -> [String; 8] {
        self.custom
            .clone()
            .unwrap_or_else(|| self.chars.map(String::from))
    }
}

/// `parse_winhl_opt` without a window: `{hl-from}:{hl-to}` pairs separated by commas, `{hl-from}` not empty, both group names.
/// A name `syn_check_group` refuses gives its error (`E5248`, `E1249`). The names it takes go to `groups` as it takes them (the target
/// of a pair, then its source), also those before a part that is wrong.
pub(super) fn winhl_check(s: &str, groups: &mut Vec<String>) -> Result<bool, String> {
    let name = |n: &str| -> Result<(), String> {
        if !n
            .bytes()
            .all(|b| b.is_ascii_alphanumeric() || b == b'_' || b == b'.' || b == b'@' || b == b'-')
        {
            return Err("E5248: Invalid character in group name".into());
        }
        if n.len() >= 200 {
            return Err("E1249: Highlight group name too long".into());
        }
        Ok(())
    };
    for (from, to) in keyvals(s) {
        // every part must be "group:hl"
        let Some(to) = to else { return Ok(false) };
        if !to.is_empty() {
            name(to)?;
            groups.push(to.to_string());
        }
        if from.is_empty() {
            return Ok(false);
        }
        name(from)?;
        groups.push(from.to_string());
    }
    Ok(true)
}

/// `parse_winborder`: a style name (`none` or empty is no border) or eight one-cell chars separated by commas, with no corner missing
/// between two edges.
pub(super) fn parse_border(s: &str) -> Option<Option<Border>> {
    const NAMED: [(&str, [&str; 8], bool); 6] = [
        ("double", ["╔", "═", "╗", "║", "╝", "═", "╚", "║"], false),
        ("single", ["┌", "─", "┐", "│", "┘", "─", "└", "│"], false),
        ("shadow", ["", "", " ", " ", " ", " ", "", ""], true),
        ("rounded", ["╭", "─", "╮", "│", "╯", "─", "╰", "│"], false),
        ("solid", [" "; 8], false),
        ("bold", ["┏", "━", "┓", "┃", "┛", "━", "┗", "┃"], false),
    ];
    if s.contains(',') {
        let parts: Vec<&str> = s.split(',').collect();
        if parts.len() != 8
            || parts
                .iter()
                .any(|p| p.is_empty() || super::render::str_width(p) > 1)
        {
            return None;
        }
        let chars: [String; 8] = std::array::from_fn(|i| parts[i].to_string());
        return Some(Some(Border {
            chars: [""; 8],
            custom: Some(chars),
            shadow: false,
        }));
    }
    if s.is_empty() || s == "none" {
        return Some(None);
    }
    NAMED
        .iter()
        .find(|(n, ..)| *n == s)
        .map(|&(_, chars, shadow)| {
            Some(Border {
                chars,
                custom: None,
                shadow,
            })
        })
}

/// `DFLT_EFM`: the default 'errorformat'.
const DFLT_EFM: &str = concat!(
    r#"%*[^"]"%f"%*\D%l: %m,"%f"%*\D%l: %m,%-Gg%\?make[%*\d]: *** [%f:%l:%m,%-Gg%\?make: *** [%f:%l:%m,%-G%f:%l: (Each undeclared identifier is reported only once,"#,
    r#"%-G%f:%l: for each function it appears in.),%-GIn file included from %f:%l:%c:,%-GIn file included from %f:%l:%c\,,%-GIn file included from %f:%l:%c,"#,
    r#"%-GIn file included from %f:%l,%-G%*[ ]from %f:%l:%c,%-G%*[ ]from %f:%l:,%-G%*[ ]from %f:%l\,,%-G%*[ ]from %f:%l,%f:%l:%c:%m,%f(%l):%m,%f:%l:%m,"#,
    r#""%f"\, line %l%*\D%c%*[^ ] %m,%D%*\a[%*\d]: Entering directory %*[`']%f',%X%*\a[%*\d]: Leaving directory %*[`']%f',"#,
    r#"%D%*\a: Entering directory %*[`']%f',%X%*\a: Leaving directory %*[`']%f',%DMaking %*\a in %f,%f|%l| %m"#,
);

/// 'grepprg' and 'grepformat' by default: ripgrep when it is in `$PATH` (`_defaults.lua`), else `grep`.
fn grep_defaults() -> (&'static str, &'static str) {
    static RG: std::sync::OnceLock<bool> = std::sync::OnceLock::new();
    if *RG.get_or_init(|| super::script::sysfuncs::os_can_exe("rg").is_some()) {
        ("rg --vimgrep -uu ", "%f:%l:%c:%m")
    } else {
        ("grep -HIn $* /dev/null", "%f:%l:%m,%f:%l%m,%f  %l%m")
    }
}

/// `enc_canonize`: an encoding name in lower case with `-` for `_`, `2byte-` and `8bit-` dropped from a known name, an alias
/// (`enc_alias_table`) by its canonical name (`enc_canon_table`).
pub(super) fn enc_canonize(enc: &str) -> String {
    if enc == "default" {
        return "utf-8".into();
    }
    let r: String = enc
        .chars()
        .map(|c| {
            if c == '_' {
                '-'
            } else {
                c.to_ascii_lowercase()
            }
        })
        .collect();
    let skip = if r.starts_with("2byte-") {
        6
    } else if r.starts_with("8bit-") {
        5
    } else {
        0
    };
    let mut p = r[skip..].to_string();
    if let Some(rest) = p.strip_prefix("microsoft-cp") {
        p = format!("cp{rest}");
    }
    if let Some(rest) = p.strip_prefix("iso8859") {
        p = format!("iso-8859{rest}");
    }
    if let Some(rest) = p.strip_prefix("iso-8859")
        && !rest.starts_with('-')
    {
        p = format!("iso-8859-{rest}");
    }
    if let Some(rest) = p.strip_prefix("latin-") {
        p = format!("latin{rest}");
    }
    if ENC_CANON.contains(&p.as_str()) {
        p
    } else if let Some((_, c)) = ENC_ALIAS.iter().find(|(a, _)| *a == p) {
        (*c).into()
    } else {
        // The prefix stays on a name that is not known.
        format!("{}{p}", &r[..skip])
    }
}

/// `enc_canon_table`: the canonical encoding names.
const ENC_CANON: &[&str] = &[
    "latin1",
    "iso-8859-2",
    "iso-8859-3",
    "iso-8859-4",
    "iso-8859-5",
    "iso-8859-6",
    "iso-8859-7",
    "iso-8859-8",
    "iso-8859-9",
    "iso-8859-10",
    "iso-8859-11",
    "iso-8859-13",
    "iso-8859-14",
    "iso-8859-15",
    "koi8-r",
    "koi8-u",
    "utf-8",
    "ucs-2",
    "ucs-2le",
    "utf-16",
    "utf-16le",
    "ucs-4",
    "ucs-4le",
    "debug",
    "euc-jp",
    "sjis",
    "euc-kr",
    "euc-cn",
    "euc-tw",
    "big5",
    "cp437",
    "cp737",
    "cp775",
    "cp850",
    "cp852",
    "cp855",
    "cp857",
    "cp860",
    "cp861",
    "cp862",
    "cp863",
    "cp865",
    "cp866",
    "cp869",
    "cp874",
    "cp932",
    "cp936",
    "cp949",
    "cp950",
    "cp1250",
    "cp1251",
    "cp1253",
    "cp1254",
    "cp1255",
    "cp1256",
    "cp1257",
    "cp1258",
    "macroman",
    "hp-roman8",
];

/// `enc_alias_table`: other names of the encodings.
const ENC_ALIAS: &[(&str, &str)] = &[
    ("ansi", "latin1"),
    ("iso-8859-1", "latin1"),
    ("latin2", "iso-8859-2"),
    ("latin3", "iso-8859-3"),
    ("latin4", "iso-8859-4"),
    ("cyrillic", "iso-8859-5"),
    ("arabic", "iso-8859-6"),
    ("greek", "iso-8859-7"),
    ("hebrew", "iso-8859-8"),
    ("latin5", "iso-8859-9"),
    ("turkish", "iso-8859-9"),
    ("latin6", "iso-8859-10"),
    ("nordic", "iso-8859-10"),
    ("thai", "iso-8859-11"),
    ("latin7", "iso-8859-13"),
    ("latin8", "iso-8859-14"),
    ("latin9", "iso-8859-15"),
    ("utf8", "utf-8"),
    ("unicode", "ucs-2"),
    ("ucs2", "ucs-2"),
    ("ucs2be", "ucs-2"),
    ("ucs-2be", "ucs-2"),
    ("ucs2le", "ucs-2le"),
    ("utf16", "utf-16"),
    ("utf16be", "utf-16"),
    ("utf-16be", "utf-16"),
    ("utf16le", "utf-16le"),
    ("ucs4", "ucs-4"),
    ("ucs4be", "ucs-4"),
    ("ucs-4be", "ucs-4"),
    ("ucs4le", "ucs-4le"),
    ("utf32", "ucs-4"),
    ("utf-32", "ucs-4"),
    ("utf32be", "ucs-4"),
    ("utf-32be", "ucs-4"),
    ("utf32le", "ucs-4le"),
    ("utf-32le", "ucs-4le"),
    ("932", "cp932"),
    ("949", "cp949"),
    ("936", "cp936"),
    ("gbk", "cp936"),
    ("950", "cp950"),
    ("eucjp", "euc-jp"),
    ("unix-jis", "euc-jp"),
    ("ujis", "euc-jp"),
    ("shift-jis", "sjis"),
    ("pck", "sjis"),
    ("euckr", "euc-kr"),
    ("5601", "euc-kr"),
    ("euccn", "euc-cn"),
    ("gb2312", "euc-cn"),
    ("euctw", "euc-tw"),
    ("japan", "euc-jp"),
    ("korea", "euc-kr"),
    ("prc", "euc-cn"),
    ("zh-cn", "euc-cn"),
    ("chinese", "euc-cn"),
    ("zh-tw", "euc-tw"),
    ("taiwan", "euc-tw"),
    ("cp950", "big5"),
    ("950", "big5"),
    ("mac", "macroman"),
    ("mac-roman", "macroman"),
];

/// The default of an option in `optinfo.rs`: `Dyn` when it depends on the environment, rim's own default then.
pub(super) enum OptDef {
    Bool(bool),
    Num(i64),
    Str(&'static str),
    Dyn,
}

/// `vimoption_T` as `nvim_get_option_info2()` shows it (`optinfo.rs`, generated by `tools/optinfo.py`).
pub(super) struct OptInfo {
    pub name: &'static str,
    pub short: &'static str,
    pub scope: &'static str,
    pub global_local: bool,
    pub commalist: bool,
    pub flaglist: bool,
    pub allows_duplicates: bool,
    pub ty: &'static str,
    pub default: OptDef,
}

/// `e_unsupportedoption`: an immutable option set to another value.
pub(super) const E_UNSUPPORTED: &str = "E519: Option not supported";

/// The hidden options of Neovim (`is_option_hidden`: immutable, without a variable): always at their default.
const HIDDEN: [&str; 20] = [
    "aleph",
    "browsedir",
    "compatible",
    "edcompatible",
    "guioptions",
    "guitablabel",
    "guitabtooltip",
    "hkmap",
    "hkmapp",
    "imcmdline",
    "imdisable",
    "insertmode",
    "isprint",
    "mouseshape",
    "opendevice",
    "pastetoggle",
    "prompt",
    "remap",
    "termencoding",
    "terse",
];

/// The fixed value of a hidden option (long name), None for the others.
pub(super) fn hidden(name: &str) -> Option<&'static OptDef> {
    HIDDEN
        .contains(&name)
        .then(|| find_info(name).map(|o| &o.default))
        .flatten()
}

/// `find_option`: the metadata of an option by its long or short name.
pub(super) fn find_info(name: &str) -> Option<&'static OptInfo> {
    super::optinfo::OPTINFO
        .iter()
        .find(|o| o.name == name || (!o.short.is_empty() && o.short == name))
}

/// `_defaults.lua` set 'grepprg' and 'grepformat' for ripgrep at startup (from Lua: `was_set`, script id `SID_LUA`).
pub(super) fn grep_set_by_lua() -> bool {
    grep_defaults().0.starts_with("rg")
}
