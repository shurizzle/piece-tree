//! What Neovim's `_core/defaults.lua` finds out about the terminal it runs in, in Lua, and rim natively: the 'background' its color
//! gives (`detect_background`, a `TermResponse` handler made by `vim.tty.request` that stays for the theme changes of mode 2031). The
//! replies come from the terminal (`input.rs`) through `Editor::term_response`, as `nvim_ui_term_event` gives them. And
//! 'termguicolors' (`detect_termguicolors`): on when the terminal says it has RGB colors, or answers the queries for them.

use std::time::{Duration, Instant};

use super::Editor;
use super::options::Background;
use super::script::Value;
use super::script::auevents::EVENT_TERMRESPONSE;
use super::script::autocmd::{NUM_EVENTS, NativeAu};

/// What the handlers of the replies share.
#[derive(Default)]
pub(super) struct TtyDetect {
    /// The reply `TermResponse` is fired for (`ev.data.sequence`).
    resp: String,
    /// `did_dsr_response`: the terminal answered the status report of the startup detection.
    did_dsr: bool,
    /// The capabilities of the XTGETTCAP query not answered yet (`pending` of `vim.tty.query`), and the ones found (`caps`).
    tgc_pending: Vec<&'static str>,
    tgc_found: Vec<&'static str>,
    /// When the autocommands of `vim.tty.request` are deleted (its `timeout`), and their ids.
    deadlines: Vec<(Instant, i64)>,
    /// `status` and `percent` of the `ev.data` of the `Progress` event being fired (None: no data, or no such key).
    progress: (Option<String>, Option<i64>),
    /// The bytes `nvim_ui_send()` has for the terminal, written with the next frame.
    pub(super) ui_send: Vec<u8>,
    /// The Lua functions the terminal part of `_core/defaults.lua` made so far, past `LUA_REF_BASE`.
    lua_ref: u32,
}

/// The last Lua function reference `nvim --clean` 0.13 has made when `_core/defaults.lua` comes to the terminal (`<Lua N: ..>`).
const LUA_REF_BASE: u32 = 78;

impl TtyDetect {
    /// The reference of the handler a step of the detection makes, the `at`-th function of the `made` ones it makes (as measured with
    /// `nvim --clean` 0.13 in a terminal: the references count up while none is freed).
    fn lua_fn(&mut self, at: u32, made: u32) -> u32 {
        let n = LUA_REF_BASE + self.lua_ref + at;
        self.lua_ref += made;
        n
    }
}

/// The capabilities `detect_termguicolors` asks for.
const TGC_CAPS: [&str; 4] = ["Tc", "RGB", "setrgbf", "setrgbb"];

/// `timeout` of `vim.tty.request`.
const REQUEST_TIMEOUT: Duration = Duration::from_millis(1000);

/// `vim.text.hexdecode`: None for an odd length or a char that is not hex.
fn hexdecode(hex: &str) -> Option<Vec<u8>> {
    if !hex.len().is_multiple_of(2) {
        return None;
    }
    (0..hex.len())
        .step_by(2)
        .map(|i| u8::from_str_radix(hex.get(i..i + 2)?, 16).ok())
        .collect()
}

/// The answer to the SGR followed by DECRQSS of `detect_termguicolors`: None when it is not that answer (the handler goes on), else
/// whether the colors set came back (the handler is done).
fn decrqss_rgb(resp: &str) -> Option<bool> {
    let body = resp.strip_prefix("\x1bP1$r")?.strip_suffix('m')?;
    if body.is_empty()
        || !body
            .bytes()
            .all(|b| b.is_ascii_digit() || b == b';' || b == b':')
    {
        return None;
    }
    let attrs: Vec<&str> = body.split(';').collect();
    if attrs.len() != 1 && (attrs.len() != 2 || attrs[0] != "0") {
        return None;
    }
    let sgr = attrs[attrs.len() - 1].strip_prefix("48:2:")?;
    if sgr.is_empty() {
        return None;
    }
    let params: Vec<&str> = sgr.split(':').collect();
    let n = params.len();
    if n != 3 && (n != 4 || (!params[0].is_empty() && params[0] != "1")) {
        return Some(false);
    }
    let int = |s: &str| s.parse::<i64>().ok();
    Some(
        int(params[n - 3]) == Some(1)
            && int(params[n - 2]) == Some(2)
            && int(params[n - 1]) == Some(3),
    )
}

/// `parseosc11` and `parsecolor` of `_core/defaults.lua`: the 'background' of an answer to `OSC 11 ; ?`, `rgb:` or `rgba:` with 1 to 4
/// hex digits a component (the alpha counts for nothing), dark when the luminance `0.299 r + 0.587 g + 0.114 b` is under 0.5.
pub(super) fn parse_osc11(resp: &str) -> Option<Background> {
    let body = resp.strip_prefix("\x1b]11;")?;
    let comps: Vec<&str> = match body.strip_prefix("rgb:") {
        Some(c) => c.split('/').collect(),
        None => body.strip_prefix("rgba:")?.split('/').collect(),
    };
    let want = if body.starts_with("rgb:") { 3 } else { 4 };
    // `%x+`: one hex digit or more.
    if comps.len() != want
        || comps
            .iter()
            .any(|c| c.is_empty() || !c.bytes().all(|b| b.is_ascii_hexdigit()))
        || comps.iter().any(|c| c.len() > 4)
    {
        return None;
    }
    let v: Vec<f64> = comps[..3]
        .iter()
        .map(|c| {
            f64::from(u32::from_str_radix(c, 16).unwrap_or(0))
                / f64::from((1u32 << (4 * c.len())) - 1)
        })
        .collect();
    let luminance = 0.299 * v[0] + 0.587 * v[1] + 0.114 * v[2];
    Some(if luminance < 0.5 {
        Background::Dark
    } else {
        Background::Light
    })
}

impl Editor {
    /// `nvim_ui_term_event("termresponse", resp)`: `v:termresponse`, then `TermResponse` (`do_termresponse_autocmd`, forced).
    pub fn term_response(&mut self, resp: &str) {
        self.vim_vars
            .borrow_mut()
            .insert("termresponse".into(), Value::Str(resp.into()));
        let before = std::mem::replace(&mut self.tty.resp, resp.to_string());
        self.apply_autocmds(EVENT_TERMRESPONSE, None, None, true, None);
        self.tty.resp = before;
    }

    /// `detect_background(sync)`: the augroup `nvim.tty.background` is made again with one persistent `TermResponse` handler, which
    /// sets 'background' from each answer to `OSC 11` until the user sets it. The query is the caller's to send (`main`: `OSC 11` and,
    /// at startup, a status report `CSI 5 n` whose answer `dsr_answered` tells).
    pub fn detect_background(&mut self, sync: bool) {
        let group = self.au.augroup_add("nvim.tty.background");
        for event in 0..NUM_EVENTS {
            self.au.del_for_event_and_group(event, group);
        }
        self.tty.did_dsr = false;
        let lua = self.tty.lua_fn(1, 3);
        self.autocmd_register_native_group(
            EVENT_TERMRESPONSE,
            group,
            false,
            NativeAu::TtyBackground { sync, lua },
        );
    }

    /// With a terminal at startup (`_core/defaults.lua`): the augroup `nvim.tty.attach` of the `UIEnter` path is not made (`if not tty`;
    /// `Autocmds::new` makes it last, as a headless Neovim has it).
    pub fn tty_startup(&mut self) {
        self.au.augroup_drop_last("nvim.tty.attach");
    }

    /// `nvim_on('Progress', nvim_create_augroup('nvim.progress'), ..)` of `_core/defaults.lua` with a terminal at startup, after the
    /// detection of the background and of 'termguicolors': the handler that shows progress bars in the terminal (OSC 9;4).
    pub fn tty_progress(&mut self) {
        // shortcut: `require('vim._core.mcursor').detect(tty)` (the Kitty multicursor protocol) is not ported, only the three Lua
        // functions its `vim.tty.request` makes are counted; port it with multicursor.
        self.tty.lua_fn(0, 3);
        let group = self.au.augroup_add("nvim.progress");
        let lua = self.tty.lua_fn(1, 1);
        self.autocmd_register_native_desc(
            super::script::auevents::EVENT_PROGRESS,
            group,
            Some("Display native progress bars"),
            NativeAu::TtyProgress(lua),
        );
    }

    /// `do_autocmd_progress`: the `Progress` event for `pat` (the `source`), with the `status` and `percent` of its data.
    pub(super) fn progress_event(&mut self, pat: &str, status: Option<&str>, percent: Option<i64>) {
        let before = std::mem::replace(&mut self.tty.progress, (status.map(String::from), percent));
        self.apply_autocmds(
            super::script::auevents::EVENT_PROGRESS,
            Some(pat),
            None,
            true,
            None,
        );
        self.tty.progress = before;
    }

    /// The `Progress` handler of `nvim.progress`: `nvim_ui_send` of the OSC 9;4 of the status.
    pub(super) fn tty_progress_au(&mut self) -> bool {
        let seq = match &self.tty.progress {
            (Some(s), Some(p)) if s == "running" => format!("\x1b]9;4;1;{p}\x1b\\"),
            // "Indeterminate" progress (unknown percent).
            (Some(s), None) if s == "running" => "\x1b]9;4;3\x1b\\".to_string(),
            _ => "\x1b]9;4;0;0\x1b\\".to_string(),
        };
        self.tty.ui_send.extend_from_slice(seq.as_bytes());
        false
    }

    /// `detect_termguicolors(ui)`: 'termguicolors' on when the terminal has RGB colors (`rgb`: `term_has_truecolor`) or `$COLORTERM`
    /// says so; else, when `$COLORTERM` is empty and with 'ttyfast', the handlers of the two queries, whose bytes it returns for the
    /// caller to write (XTGETTCAP of `Tc`, `RGB`, `setrgbf`, `setrgbb`; an SGR of a background color followed by DECRQSS).
    pub fn detect_termguicolors(&mut self, rgb: bool, colorterm: Option<&str>) -> Vec<u8> {
        if rgb || matches!(colorterm, Some("truecolor" | "24bit")) {
            self.tty_setoption_tgc();
            return Vec::new();
        }
        if !colorterm.is_none_or(str::is_empty) || !self.ttyfast() {
            return Vec::new();
        }
        let group = self.au.augroup_add("nvim.tty");
        let mut out = Vec::new();
        self.tty.tgc_pending = TGC_CAPS.to_vec();
        self.tty.tgc_found.clear();
        let (query, sgr) = (self.tty.lua_fn(2, 0), self.tty.lua_fn(5, 6));
        for (native, payload) in [
            (
                NativeAu::TtyTgcQuery(query),
                &b"\x1bP+q5463;524742;73657472676266;73657472676262\x1b\\"[..],
            ),
            (
                NativeAu::TtyTgcSgr(sgr),
                b"\x1b[0m\x1b[48;2;1;2;3m\x1bP$qm\x1b\\",
            ),
        ] {
            let id = self.autocmd_register_native_group(EVENT_TERMRESPONSE, group, false, native);
            self.tty
                .deadlines
                .push((Instant::now() + REQUEST_TIMEOUT, id));
            out.extend_from_slice(payload);
        }
        out
    }

    /// `setoption('termguicolors', true)`: not when the user set it; before `VimEnter` a handler of it sets it then (once, nested).
    pub(super) fn tty_setoption_tgc(&mut self) {
        if self
            .opt_last_set
            .contains_key(&("termguicolors".into(), false))
            || self
                .opt_last_set
                .contains_key(&("termguicolors".into(), true))
        {
            return;
        }
        if self.vim_var_int("vim_did_enter") == 1 {
            // `vim.o.termguicolors = true`: as `:set`, from Lua.
            if let Err(m) = self.set_cmd("termguicolors") {
                self.error(m);
            }
            for local in [false, true] {
                self.opt_last_set.insert(
                    ("termguicolors".into(), local),
                    (super::mapping::SID_LUA, 0),
                );
            }
        } else {
            let group = self.au.augroup_add("nvim.tty");
            let lua = self.tty.lua_fn(1, 1);
            self.autocmd_register_native_group(
                super::script::auevents::EVENT_VIMENTER,
                group,
                true,
                NativeAu::TtySetTgc(lua),
            );
        }
    }

    /// The handler of the XTGETTCAP answer (`vim.tty.query`): true when every capability was answered.
    pub(super) fn tty_tgc_query_au(&mut self) -> bool {
        let resp = self.tty.resp.clone();
        let Some(rest) = resp.strip_prefix("\x1bP") else {
            return false;
        };
        let found = match rest.as_bytes().first() {
            Some(b'1') => true,
            Some(b'0') => false,
            _ => return false,
        };
        let Some(body) = rest[1..].strip_prefix("+r") else {
            return false;
        };
        for pair in body.split(';') {
            let hex = pair.bytes().take_while(u8::is_ascii_hexdigit).count();
            if hex == 0 {
                continue;
            }
            let (k, rest) = pair.split_at(hex);
            let Some(cap) = hexdecode(k) else {
                continue;
            };
            let Some(at) = self
                .tty
                .tgc_pending
                .iter()
                .position(|c| c.as_bytes() == cap)
            else {
                continue;
            };
            // A value that is not hex is a malformed answer: the capability stays pending.
            if found
                && let Some(v) = rest.strip_prefix('=')
                && !v.is_empty()
                && v.bytes().all(|b| b.is_ascii_hexdigit())
                && hexdecode(v).is_none()
            {
                return false;
            }
            let cap = self.tty.tgc_pending.remove(at);
            if found {
                self.tty.tgc_found.push(cap);
                let has = |c: &str| self.tty.tgc_found.contains(&c);
                if has("Tc") || has("RGB") || (has("setrgbf") && has("setrgbb")) {
                    self.tty_setoption_tgc();
                }
            }
        }
        self.tty.tgc_pending.is_empty()
    }

    /// The handler of the DECRQSS answer: true once the answer came.
    pub(super) fn tty_tgc_sgr_au(&mut self) -> bool {
        match decrqss_rgb(&self.tty.resp) {
            None => false,
            Some(same) => {
                if same {
                    self.tty_setoption_tgc();
                }
                true
            }
        }
    }

    /// The time left before the first `vim.tty.request` handler times out.
    pub(super) fn tty_deadline(&self) -> Option<Duration> {
        self.tty
            .deadlines
            .iter()
            .map(|d| d.0.saturating_duration_since(Instant::now()))
            .min()
    }

    /// The handlers of `vim.tty.request` whose time is over are deleted (`pcall(vim.api.nvim_del_autocmd, id)`); true when one was.
    pub(super) fn tty_timeouts(&mut self) -> bool {
        let now = Instant::now();
        let (over, left): (Vec<_>, Vec<_>) = self.tty.deadlines.iter().partition(|d| d.0 <= now);
        self.tty.deadlines = left;
        for &(_, id) in &over {
            self.au.delete_id(id);
        }
        !over.is_empty()
    }

    /// The terminal answered the status report of the startup detection.
    pub fn dsr_answered(&self) -> bool {
        self.tty.did_dsr
    }

    /// The warning of a terminal that did not answer the status report in time (`vim.notify(.., WARN, {_truncate = true})`).
    pub fn warn_no_dsr(&mut self) {
        let msg = "E1568: Terminal did not respond to DSR request for 'background' color. Startup may be slower. :help 'ttyfast'";
        let chunk = Value::list(vec![
            Value::Str(msg.into()),
            Value::Str("WarningMsg".into()),
        ]);
        let mut opts = super::script::value::DictMap::new();
        opts.insert("err".into(), Value::Bool(false));
        opts.insert("_truncate".into(), Value::Bool(true));
        super::script::f_nvim_echo(
            self,
            &[
                Value::list(vec![chunk]),
                Value::Bool(true),
                Value::dict(opts),
            ],
        );
    }

    /// `bg_user_set`: 'background' was set, and not by this detection (its script id is not `SID_LUA`).
    fn bg_user_set(&self) -> bool {
        let global = self.opt_last_set.get(&("background".into(), false));
        let local = self.opt_last_set.get(&("background".into(), true));
        (global.is_some() || local.is_some())
            && global.map_or(0, |c| c.0) != super::mapping::SID_LUA
    }

    /// The handler of `detect_background`: true when it is done (the user set 'background').
    pub(super) fn tty_background_au(&mut self, sync: bool) -> bool {
        if sync && self.tty.resp == "\x1b[0n" {
            self.tty.did_dsr = true;
            return false;
        }
        if self.bg_user_set() {
            return true;
        }
        if let Some(bg) = parse_osc11(&self.tty.resp) {
            // `vim.o.background = bg`: as `:set`, from Lua.
            let value = match bg {
                Background::Dark => "dark",
                Background::Light => "light",
            };
            if let Err(m) = self.set_cmd(&format!("background={value}")) {
                self.error(m);
            }
            for local in [false, true] {
                self.opt_last_set
                    .insert(("background".into(), local), (super::mapping::SID_LUA, 0));
            }
        }
        false
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn the_background_follows_the_terminal_until_the_user_sets_it() {
        let mut e = crate::editor::tests::ed("");
        let ev = |e: &mut Editor, x: &str| e.eval(x).unwrap().echo();
        e.run_cmdline("let g:r = [] | au TermResponse * call add(g:r, v:termresponse)");
        e.detect_background(true);
        // Made again, the group has one handler.
        e.detect_background(true);
        assert_eq!(
            ev(
                &mut e,
                "len(nvim_get_autocmds(#{group: 'nvim.tty.background'}))"
            ),
            "1"
        );
        assert_eq!(ev(&mut e, "&bg"), "dark");
        e.term_response("\x1b]11;rgb:ffff/ffff/ffff");
        assert_eq!(ev(&mut e, "&bg"), "light");
        let info = "nvim_get_option_info2('background', {})";
        assert_eq!(
            ev(&mut e, &format!("[{info}.was_set, {info}.last_set_sid]")),
            "[v:true, -8]"
        );
        assert_eq!(
            ev(&mut e, "execute('verbose set bg?')"),
            "\n  background=light\n\tLast set from Lua (run Nvim with -V1 for more details)"
        );
        assert!(!e.dsr_answered());
        e.term_response("\x1b[0n");
        assert!(e.dsr_answered());
        // A theme change later.
        e.term_response("\x1b]11;rgb:0/0/0");
        assert_eq!(ev(&mut e, "&bg"), "dark");
        assert_eq!(ev(&mut e, "v:termresponse"), "\x1b]11;rgb:0/0/0");
        assert_eq!(ev(&mut e, "len(g:r)"), "3");
        e.run_cmdline("set bg=light");
        // The user's value stays, and the handler is done.
        e.term_response("\x1b]11;rgb:0/0/0");
        assert_eq!(ev(&mut e, "&bg"), "light");
        assert_eq!(
            ev(
                &mut e,
                "len(nvim_get_autocmds(#{group: 'nvim.tty.background'}))"
            ),
            "0"
        );
        // A value the user set before the detection is kept too.
        let mut e = crate::editor::tests::ed("");
        e.run_cmdline("set bg=dark");
        e.detect_background(false);
        e.term_response("\x1b]11;rgb:ffff/ffff/ffff");
        e.term_response("\x1b[0n");
        assert_eq!(ev(&mut e, "&bg"), "dark");
        assert!(!e.dsr_answered());
        e.warn_no_dsr();
        assert!(
            ev(&mut e, "execute('messages')")
                .contains("E1568: Terminal did not respond to DSR request")
        );
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn termguicolors_follows_the_terminal_unless_the_user_set_it() {
        let ev = |e: &mut Editor, x: &str| e.eval(x).unwrap().echo();
        let handlers = |e: &mut Editor, ev_name: &str| {
            e.eval(&format!(
                "len(nvim_get_autocmds(#{{group: 'nvim.tty', event: '{ev_name}'}}))"
            ))
            .unwrap()
            .echo()
        };
        let info = "[nvim_get_option_info2('termguicolors', {}).was_set, nvim_get_option_info2('termguicolors', {}).last_set_sid]";
        // A terminal with RGB colors, before `VimEnter`: set when it comes.
        let mut e = crate::editor::tests::ed("");
        e.set_vim_var_nr("vim_did_enter", 0);
        assert!(e.detect_termguicolors(true, None).is_empty());
        assert_eq!(handlers(&mut e, "VimEnter"), "1");
        assert_eq!(ev(&mut e, "&tgc"), "0");
        e.set_vim_var_nr("vim_did_enter", 1);
        e.run_cmdline("doautocmd VimEnter");
        assert_eq!(ev(&mut e, "&tgc"), "1");
        assert_eq!(ev(&mut e, info), "[v:true, -8]");
        assert_eq!(handlers(&mut e, "VimEnter"), "0");
        // `$COLORTERM`, after startup; a value the user set stays.
        let mut e = crate::editor::tests::ed("");
        e.set_vim_var_nr("vim_did_enter", 1);
        e.detect_termguicolors(false, Some("24bit"));
        assert_eq!(ev(&mut e, "&tgc"), "1");
        let mut e = crate::editor::tests::ed("");
        e.set_vim_var_nr("vim_did_enter", 1);
        e.run_cmdline("set notgc");
        e.detect_termguicolors(false, Some("truecolor"));
        assert_eq!(ev(&mut e, "&tgc"), "0");
        // Another `$COLORTERM`, or 'nottyfast': no query.
        let mut e = crate::editor::tests::ed("");
        assert!(e.detect_termguicolors(false, Some("yes")).is_empty());
        e.run_cmdline("set nottyfast");
        assert!(e.detect_termguicolors(false, Some("")).is_empty());
        // The queries: XTGETTCAP, then an SGR with DECRQSS.
        let mut e = crate::editor::tests::ed("");
        e.set_vim_var_nr("vim_did_enter", 1);
        assert_eq!(
            e.detect_termguicolors(false, None),
            b"\x1bP+q5463;524742;73657472676266;73657472676262\x1b\\\x1b[0m\x1b[48;2;1;2;3m\x1bP$qm\x1b\\"
        );
        assert_eq!(handlers(&mut e, "TermResponse"), "2");
        // Not found, not asked, malformed: nothing; `setrgbf` and `setrgbb` found: on, and the query is answered in full.
        e.term_response("\x1bP0+r5463;524742");
        e.term_response("\x1bP1+r6162=41");
        e.term_response("\x1bP1+r73657472676266=1b5");
        e.term_response("\x1bP1$r48:2:1:2:4m");
        assert_eq!(ev(&mut e, "&tgc"), "0");
        assert_eq!(handlers(&mut e, "TermResponse"), "1");
        e.term_response("\x1bP1+r73657472676266=1b5b;73657472676262");
        assert_eq!(ev(&mut e, "&tgc"), "1");
        assert_eq!(handlers(&mut e, "TermResponse"), "0");
        // The SGR answer sets it; the timeout deletes what is left.
        let mut e = crate::editor::tests::ed("");
        e.set_vim_var_nr("vim_did_enter", 1);
        e.detect_termguicolors(false, None);
        e.term_response("\x1bP1$r0;48:2::1:2:3m");
        assert_eq!(ev(&mut e, "&tgc"), "1");
        assert_eq!(handlers(&mut e, "TermResponse"), "1");
        assert!(e.tty_deadline().is_some());
        for d in &mut e.tty.deadlines {
            d.0 = Instant::now();
        }
        assert!(e.run_timers());
        assert_eq!(handlers(&mut e, "TermResponse"), "0");
        assert!(e.tty_deadline().is_none() && !e.run_timers());
    }

    #[cfg_attr(miri, ignore = "safe logic")]
    #[test]
    fn the_decrqss_answer_is_read_as_detect_termguicolors_does() {
        for (resp, want) in [
            ("\x1bP1$r48:2:1:2:3m", Some(true)),
            ("\x1bP1$r0;48:2:1:2:3m", Some(true)),
            ("\x1bP1$r48:2::1:2:3m", Some(true)),
            ("\x1bP1$r48:2:1:1:2:3m", Some(true)),
            ("\x1bP1$r48:2:2:1:2:3m", Some(false)),
            ("\x1bP1$r48:2:1:2m", Some(false)),
            ("\x1bP1$r48:2:1:2:4m", Some(false)),
            ("\x1bP1$r1;48:2:1:2:3m", None),
            ("\x1bP1$r0;1;48:2:1:2:3m", None),
            ("\x1bP1$r48:5:1m", None),
            ("\x1bP1$r48:2:m", None),
            ("\x1bP1$rm", None),
            ("\x1bP0$r48:2:1:2:3m", None),
            ("\x1bP1$r48;2;1;2;3m", None),
        ] {
            assert_eq!(decrqss_rgb(resp), want, "{resp:?}");
        }
        assert_eq!(hexdecode("5463"), Some(b"Tc".to_vec()));
        assert_eq!(hexdecode("546"), None);
        assert_eq!(hexdecode("zz"), None);
    }

    #[cfg_attr(miri, ignore = "safe logic")]
    #[test]
    fn osc11_gives_the_background_as_parseosc11() {
        use Background::{Dark, Light};
        assert_eq!(parse_osc11("\x1b]11;rgb:ffff/ffff/ffff"), Some(Light));
        assert_eq!(parse_osc11("\x1b]11;rgb:1c1c/1c1c/1c1c"), Some(Dark));
        // One to four digits a component, and an alpha that counts for nothing.
        assert_eq!(parse_osc11("\x1b]11;rgba:f/e/d/0"), Some(Light));
        assert_eq!(parse_osc11("\x1b]11;rgba:0/0/0/ffff"), Some(Dark));
        assert_eq!(parse_osc11("\x1b]11;rgb:7f/7f/7f"), Some(Dark));
        assert_eq!(parse_osc11("\x1b]11;rgb:80/80/80"), Some(Light));
        assert_eq!(parse_osc11("\x1b]11;rgb:ABC/ABC/ABC"), Some(Light));
        for bad in [
            "\x1b]11;rgb:fffff/0/0",
            "\x1b]11;rgb:f/f",
            "\x1b]11;rgb:f/f/f/f",
            "\x1b]11;rgba:f/f/f",
            "\x1b]11;rgba:f/f/f/fffff",
            "\x1b]11;rgb:g/0/0",
            "\x1b]11;rgb://0",
            "\x1b]11;#ffffff",
            "\x1b]10;rgb:f/f/f",
            "\x1b[0n",
            "",
        ] {
            assert_eq!(parse_osc11(bad), None, "{bad:?}");
        }
    }
}
