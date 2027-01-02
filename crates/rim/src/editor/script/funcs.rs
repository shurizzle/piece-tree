//! The builtin functions: ports of `eval/funcs.c`, `eval/list.c`, `eval/typval.c` and `strings.c`, one `fn` per
//! function. A C builtin that fails gives `emsg()` and leaves its return value as it was (a Number 0 unless the
//! function set another one first), then evaluation goes on: so a function here gives its message with
//! `Editor::error` and returns that value, it does not fail the expression. The arity is `eval.lua`'s.

use super::value::RcStr;
use crate::rc::RcString;
use std::{cmp::Ordering, collections::HashMap, sync::LazyLock};

use dumpster::unsync::Gc;
use piece_tree::{Regex, Text};

use super::{
    Res, Value,
    expr::{self, skipwhite},
    value::{
        Blob, DI_LOCK, Dict, DictItem, DictMap, Enc, Item, List, Lock, value_check_lock,
        var_check_fixed, var_check_ro,
    },
};
use crate::editor::{Editor, graphemes};

type F = fn(&mut Editor, &[Value]) -> Value;

struct Func {
    name: &'static str,
    min: usize,
    max: usize,
    run: F,
}

const fn func(name: &'static str, min: usize, max: usize, run: F) -> Func {
    Func {
        name,
        min,
        max,
        run,
    }
}

/// The builtin functions with the most arguments they take (`functions[]` of `get_function_name`).
pub(super) fn builtin_names() -> impl Iterator<Item = (&'static str, usize)> {
    FUNCS.iter().map(|f| (f.name, f.max))
}

const FUNCS: &[Func] = &[
    func("abs", 1, 1, f_abs),
    func("and", 2, 2, |e, a| {
        super::morefuncs::f_bitop(e, a, |x, y| x & y)
    }),
    func("or", 2, 2, |e, a| {
        super::morefuncs::f_bitop(e, a, |x, y| x | y)
    }),
    func("preinserted", 0, 0, super::complfuncs::f_preinserted),
    func("xor", 2, 2, |e, a| {
        super::morefuncs::f_bitop(e, a, |x, y| x ^ y)
    }),
    func("invert", 1, 1, super::morefuncs::f_invert),
    func("sha256", 1, 1, super::morefuncs::f_sha256),
    func("getfsize", 1, 1, super::morefuncs::f_getfsize),
    func("str2list", 1, 1, super::morefuncs::f_str2list),
    func("list2str", 1, 2, super::morefuncs::f_list2str),
    func("slice", 2, 3, super::morefuncs::f_slice),
    func("readfile", 1, 3, super::morefuncs::f_readfile),
    func("json_encode", 1, 1, super::mpjson::f_json_encode),
    func("json_decode", 1, 1, super::mpjson::f_json_decode),
    func("msgpackdump", 1, 2, super::mpjson::f_msgpackdump),
    func("msgpackparse", 1, 1, super::mpjson::f_msgpackparse),
    func("id", 1, 1, super::morefuncs::f_id),
    func("system", 1, 2, |e, a| {
        secure(e, a, |e, a| super::morefuncs::f_system(e, a, false))
    }),
    func("systemlist", 1, 3, |e, a| {
        secure(e, a, |e, a| super::morefuncs::f_system(e, a, true))
    }),
    func("add", 2, 2, f_add),
    func("assert_beeps", 1, 1, super::testing::f_assert_beeps),
    func("assert_equal", 2, 3, super::testing::f_assert_equal),
    func("assert_equalfile", 2, 3, super::testing::f_assert_equalfile),
    func("assert_exception", 1, 2, super::testing::f_assert_exception),
    func("assert_fails", 1, 5, super::testing::f_assert_fails),
    func("assert_false", 1, 2, super::testing::f_assert_false),
    func("assert_inrange", 3, 4, super::testing::f_assert_inrange),
    func("assert_match", 2, 3, super::testing::f_assert_match),
    func("assert_nobeep", 1, 1, super::testing::f_assert_nobeep),
    func("assert_notequal", 2, 3, super::testing::f_assert_notequal),
    func("assert_notmatch", 2, 3, super::testing::f_assert_notmatch),
    func("assert_report", 1, 1, super::testing::f_assert_report),
    func("assert_true", 1, 2, super::testing::f_assert_true),
    func("atan", 1, 1, |e, a| float_op(e, a, f64::atan)),
    func("atan2", 2, 2, f_atan2),
    func("acos", 1, 1, |e, a| float_op(e, a, f64::acos)),
    func("asin", 1, 1, |e, a| float_op(e, a, f64::asin)),
    func("cosh", 1, 1, |e, a| float_op(e, a, f64::cosh)),
    func("sinh", 1, 1, |e, a| float_op(e, a, f64::sinh)),
    func("tanh", 1, 1, |e, a| float_op(e, a, f64::tanh)),
    func("trunc", 1, 1, |e, a| float_op(e, a, f64::trunc)),
    func("fmod", 2, 2, f_fmod),
    func("isinf", 1, 1, |_, a| {
        int(match a[0] {
            Value::Float(f) if f.is_infinite() => {
                if f > 0.0 {
                    1
                } else {
                    -1
                }
            }
            _ => 0,
        })
    }),
    func("isnan", 1, 1, |_, a| {
        int(i64::from(matches!(a[0], Value::Float(f) if f.is_nan())))
    }),
    func("rand", 0, 1, super::strfuncs::f_rand),
    func("srand", 0, 1, super::strfuncs::f_srand),
    func("byteidx", 2, 3, |e, a| {
        super::strfuncs::byteidx_common(e, a, false)
    }),
    func("byteidxcomp", 2, 3, |e, a| {
        super::strfuncs::byteidx_common(e, a, true)
    }),
    func("charidx", 2, 4, super::strfuncs::f_charidx),
    func("utf16idx", 2, 4, super::strfuncs::f_utf16idx),
    func("strutf16len", 1, 2, super::strfuncs::f_strutf16len),
    func("strcharpart", 2, 4, super::strfuncs::f_strcharpart),
    func("strgetchar", 2, 2, super::strfuncs::f_strgetchar),
    func("strtrans", 1, 1, super::strfuncs::f_strtrans),
    func("keytrans", 1, 1, super::strfuncs::f_keytrans),
    func("charclass", 1, 1, super::strfuncs::f_charclass),
    func("simplify", 1, 1, super::strfuncs::f_simplify),
    func("pathshorten", 1, 2, super::strfuncs::f_pathshorten),
    func("glob2regpat", 1, 1, super::strfuncs::f_glob2regpat),
    func("isabsolutepath", 1, 1, |e, a| {
        int(i64::from(e.tv_str(&a[0]).starts_with(['/', '~'])))
    }),
    func("indexof", 2, 3, super::strfuncs::f_indexof),
    func("localtime", 0, 0, super::strfuncs::f_localtime),
    func("strftime", 1, 2, super::strfuncs::f_strftime),
    func("strptime", 2, 2, super::strfuncs::f_strptime),
    func("reltime", 0, 2, super::strfuncs::f_reltime),
    func("reltimefloat", 1, 1, super::strfuncs::f_reltimefloat),
    func("reltimestr", 1, 1, super::strfuncs::f_reltimestr),
    func("ceil", 1, 1, |e, a| float_op(e, a, f64::ceil)),
    func("char2nr", 1, 2, f_char2nr),
    func("col", 1, 2, f_col),
    func("copy", 1, 1, |_, a| {
        var_item_copy(&a[0], false, &mut Memo::new(false), 0).unwrap_or_else(|| null_of(&a[0]))
    }),
    func("cos", 1, 1, |e, a| float_op(e, a, f64::cos)),
    func("count", 2, 4, f_count),
    func("deepcopy", 1, 2, f_deepcopy),
    func("empty", 1, 1, f_empty),
    func("escape", 2, 2, f_escape),
    func("fnameescape", 1, 1, f_fnameescape),
    func("digraph_get", 1, 1, crate::editor::digraphs::f_digraph_get),
    func(
        "digraph_getlist",
        0,
        1,
        crate::editor::digraphs::f_digraph_getlist,
    ),
    func("digraph_set", 2, 2, crate::editor::digraphs::f_digraph_set),
    func(
        "digraph_setlist",
        1,
        1,
        crate::editor::digraphs::f_digraph_setlist,
    ),
    func("eval", 1, 1, f_eval),
    func("execute", 1, 2, |e, a| secure(e, a, f_execute)),
    func("exists", 1, 1, f_exists),
    func("exp", 1, 1, |e, a| float_op(e, a, f64::exp)),
    func("expand", 1, 3, f_expand),
    func("extend", 2, 3, |e, a| extend_common(e, a, false)),
    func("extendnew", 2, 3, |e, a| extend_common(e, a, true)),
    func("flatten", 1, 2, |e, a| flatten_common(e, a, false)),
    func("flattennew", 1, 2, |e, a| flatten_common(e, a, true)),
    func("filter", 2, 2, |e, a| filter_map(e, a, FilterMap::Filter)),
    func("feedkeys", 1, 2, |e, a| secure(e, a, f_feedkeys)),
    func("float2nr", 1, 1, f_float2nr),
    func("fnamemodify", 2, 2, f_fnamemodify),
    func("glob", 1, 4, f_glob),
    func("getcwd", 0, 3, f_getcwd),
    func("argc", 0, 1, f_argc),
    func("arglistid", 0, 2, f_arglistid),
    func("nvim_eval_statusline", 2, 2, |e, a| {
        secure(e, a, crate::editor::stl::f_nvim_eval_statusline)
    }),
    func("nvim_buf_create_user_command", 4, 4, |e, a| {
        secure(e, a, super::usercmd::f_nvim_buf_create_user_command)
    }),
    func("nvim_buf_del_user_command", 2, 2, |e, a| {
        secure(e, a, super::usercmd::f_nvim_buf_del_user_command)
    }),
    func("nvim_buf_get_commands", 2, 2, |e, a| {
        secure(e, a, super::usercmd::f_nvim_buf_get_commands)
    }),
    func("nvim_clear_autocmds", 1, 1, |e, a| {
        secure(e, a, super::autocmdapi::f_nvim_clear_autocmds)
    }),
    func("nvim_create_augroup", 2, 2, |e, a| {
        secure(e, a, super::autocmdapi::f_nvim_create_augroup)
    }),
    func("nvim_open_win", 3, 3, |e, a| {
        secure(e, a, crate::editor::float::f_nvim_open_win)
    }),
    func("nvim_win_set_config", 2, 2, |e, a| {
        secure(e, a, crate::editor::float::f_nvim_win_set_config)
    }),
    func("nvim_win_get_config", 1, 1, |e, a| {
        secure(e, a, crate::editor::float::f_nvim_win_get_config)
    }),
    func("nvim_win_get_height", 1, 1, |e, a| {
        secure(e, a, crate::editor::float::f_nvim_win_get_height)
    }),
    func("nvim_win_text_height", 2, 2, |e, a| {
        secure(e, a, crate::editor::float::f_nvim_win_text_height)
    }),
    func("nvim_input", 1, 1, |e, a| {
        secure(e, a, crate::editor::mouse::f_nvim_input)
    }),
    func("nvim_input_mouse", 6, 6, |e, a| {
        secure(e, a, crate::editor::mouse::f_nvim_input_mouse)
    }),
    func("nvim_list_tabpages", 0, 0, |e, a| {
        secure(e, a, crate::editor::tabpage::f_nvim_list_tabpages)
    }),
    func("nvim_get_current_tabpage", 0, 0, |e, a| {
        secure(e, a, crate::editor::tabpage::f_nvim_get_current_tabpage)
    }),
    func("nvim_set_current_tabpage", 1, 1, |e, a| {
        secure(e, a, crate::editor::tabpage::f_nvim_set_current_tabpage)
    }),
    func("nvim_open_tabpage", 3, 3, |e, a| {
        secure(e, a, crate::editor::tabpage::f_nvim_open_tabpage)
    }),
    func("nvim_tabpage_list_wins", 1, 1, |e, a| {
        secure(e, a, crate::editor::tabpage::f_nvim_tabpage_list_wins)
    }),
    func("nvim_tabpage_get_var", 2, 2, |e, a| {
        secure(e, a, crate::editor::tabpage::f_nvim_tabpage_get_var)
    }),
    func("nvim_tabpage_set_var", 3, 3, |e, a| {
        secure(e, a, crate::editor::tabpage::f_nvim_tabpage_set_var)
    }),
    func("nvim_tabpage_del_var", 2, 2, |e, a| {
        secure(e, a, crate::editor::tabpage::f_nvim_tabpage_del_var)
    }),
    func("nvim_tabpage_get_win", 1, 1, |e, a| {
        secure(e, a, crate::editor::tabpage::f_nvim_tabpage_get_win)
    }),
    func("nvim_tabpage_set_win", 2, 2, |e, a| {
        secure(e, a, crate::editor::tabpage::f_nvim_tabpage_set_win)
    }),
    func("nvim_tabpage_get_number", 1, 1, |e, a| {
        secure(e, a, crate::editor::tabpage::f_nvim_tabpage_get_number)
    }),
    func("nvim_tabpage_is_valid", 1, 1, |e, a| {
        secure(e, a, crate::editor::tabpage::f_nvim_tabpage_is_valid)
    }),
    func("nvim_win_get_tabpage", 1, 1, |e, a| {
        secure(e, a, crate::editor::tabpage::f_nvim_win_get_tabpage)
    }),
    func("nvim_win_close", 2, 2, |e, a| {
        secure(e, a, crate::editor::float::f_nvim_win_close)
    }),
    func("nvim_win_hide", 1, 1, |e, a| {
        secure(e, a, crate::editor::float::f_nvim_win_hide)
    }),
    func("nvim_create_namespace", 1, 1, |e, a| {
        secure(e, a, super::extmarkapi::f_nvim_create_namespace)
    }),
    func("nvim_get_namespaces", 0, 0, |e, a| {
        secure(e, a, super::extmarkapi::f_nvim_get_namespaces)
    }),
    func("nvim_buf_set_extmark", 5, 5, |e, a| {
        secure(e, a, super::extmarkapi::f_nvim_buf_set_extmark)
    }),
    func("nvim_buf_get_extmarks", 5, 5, |e, a| {
        secure(e, a, super::extmarkapi::f_nvim_buf_get_extmarks)
    }),
    func("nvim_buf_get_extmark_by_id", 4, 4, |e, a| {
        secure(e, a, super::extmarkapi::f_nvim_buf_get_extmark_by_id)
    }),
    func("nvim_buf_del_extmark", 3, 3, |e, a| {
        secure(e, a, super::extmarkapi::f_nvim_buf_del_extmark)
    }),
    func("nvim_buf_set_mark", 5, 5, |e, a| {
        secure(e, a, super::extmarkapi::f_nvim_buf_set_mark)
    }),
    func("nvim_buf_clear_namespace", 4, 4, |e, a| {
        secure(e, a, super::extmarkapi::f_nvim_buf_clear_namespace)
    }),
    func("nvim_create_autocmd", 2, 2, |e, a| {
        secure(e, a, super::autocmdapi::f_nvim_create_autocmd)
    }),
    func("nvim_create_user_command", 3, 3, |e, a| {
        secure(e, a, super::usercmd::f_nvim_create_user_command)
    }),
    func("fullcommand", 1, 1, super::usercmd::f_fullcommand),
    func("nvim_del_augroup_by_id", 1, 1, |e, a| {
        secure(e, a, super::autocmdapi::f_nvim_del_augroup_by_id)
    }),
    func("nvim_del_augroup_by_name", 1, 1, |e, a| {
        secure(e, a, super::autocmdapi::f_nvim_del_augroup_by_name)
    }),
    func("nvim_del_autocmd", 1, 1, |e, a| {
        secure(e, a, super::autocmdapi::f_nvim_del_autocmd)
    }),
    func("nvim_del_user_command", 1, 1, |e, a| {
        secure(e, a, super::usercmd::f_nvim_del_user_command)
    }),
    func("nvim_exec_autocmds", 2, 2, |e, a| {
        secure(e, a, super::autocmdapi::f_nvim_exec_autocmds)
    }),
    func("nvim_get_autocmds", 1, 1, |e, a| {
        secure(e, a, super::autocmdapi::f_nvim_get_autocmds)
    }),
    func("nvim_get_keymap", 1, 1, |e, a| {
        secure(e, a, super::apifuncs::f_nvim_get_keymap)
    }),
    func("nvim_buf_get_keymap", 2, 2, |e, a| {
        secure(e, a, super::apifuncs::f_nvim_buf_get_keymap)
    }),
    func("nvim_get_context", 1, 1, |e, a| {
        secure(e, a, super::shada::f_nvim_get_context)
    }),
    func("nvim_load_context", 1, 1, |e, a| {
        secure(e, a, super::shada::f_nvim_load_context)
    }),
    func("nvim_get_mode", 0, 0, |e, a| {
        secure(e, a, super::apifuncs::f_nvim_get_mode)
    }),
    func("nvim_echo", 3, 3, |e, a| {
        secure(e, a, super::apifuncs::f_nvim_echo)
    }),
    func("nvim_get_hl_ns", 1, 1, |e, a| {
        secure(e, a, super::apifuncs::f_nvim_get_hl_ns)
    }),
    func("nvim_set_hl_ns", 1, 1, |e, a| {
        secure(e, a, super::apifuncs::f_nvim_set_hl_ns)
    }),
    func("nvim_set_hl_ns_fast", 1, 1, |e, a| {
        secure(e, a, super::apifuncs::f_nvim_set_hl_ns_fast)
    }),
    func("nvim_win_set_hl_ns", 2, 2, |e, a| {
        secure(e, a, super::apifuncs::f_nvim_win_set_hl_ns)
    }),
    func("nvim_get_hl", 2, 2, |e, a| {
        secure(e, a, super::apifuncs::f_nvim_get_hl)
    }),
    func("nvim_set_hl", 3, 3, |e, a| {
        secure(e, a, super::apifuncs::f_nvim_set_hl)
    }),
    func("nvim_get_all_options_info", 0, 0, |e, a| {
        secure(e, a, super::apifuncs::f_nvim_get_all_options_info)
    }),
    func("nvim_get_option_info", 1, 1, |e, a| {
        secure(e, a, super::apifuncs::f_nvim_get_option_info)
    }),
    func("nvim_get_option_info2", 2, 2, |e, a| {
        secure(e, a, super::apifuncs::f_nvim_get_option_info2)
    }),
    func("nvim_parse_cmd", 2, 2, super::apicmd::f_nvim_parse_cmd),
    func("nvim_cmd", 2, 2, |e, a| {
        secure(e, a, super::apicmd::f_nvim_cmd)
    }),
    func("nvim_exec2", 2, 2, |e, a| {
        secure(e, a, super::apifuncs::f_nvim_exec2)
    }),
    func("nvim_get_commands", 1, 1, |e, a| {
        secure(e, a, super::usercmd::f_nvim_get_commands)
    }),
    func("sign_define", 1, 2, crate::editor::sign::f_sign_define),
    func(
        "sign_getdefined",
        0,
        1,
        crate::editor::sign::f_sign_getdefined,
    ),
    func(
        "sign_getplaced",
        0,
        2,
        crate::editor::sign::f_sign_getplaced,
    ),
    func("sign_jump", 3, 3, crate::editor::sign::f_sign_jump),
    func("sign_place", 4, 5, crate::editor::sign::f_sign_place),
    func(
        "sign_placelist",
        1,
        1,
        crate::editor::sign::f_sign_placelist,
    ),
    func("sign_undefine", 0, 1, crate::editor::sign::f_sign_undefine),
    func("sign_unplace", 1, 2, crate::editor::sign::f_sign_unplace),
    func(
        "sign_unplacelist",
        1,
        1,
        crate::editor::sign::f_sign_unplacelist,
    ),
    func("argidx", 0, 0, |e, _| int(e.win.arg_idx as i64)),
    func("argv", 0, 2, f_argv),
    func("filereadable", 1, 1, f_filereadable),
    func("hlID", 1, 1, super::hlfuncs::f_hlid),
    func("highlightID", 1, 1, super::hlfuncs::f_hlid),
    func("hlexists", 1, 1, super::hlfuncs::f_hlexists),
    func("highlight_exists", 1, 1, super::hlfuncs::f_hlexists),
    func("synIDattr", 2, 3, super::hlfuncs::f_synidattr),
    func("synIDtrans", 1, 1, super::hlfuncs::f_synidtrans),
    func("synID", 3, 3, super::hlfuncs::f_synid),
    func("synstack", 2, 2, super::hlfuncs::f_synstack),
    func("synconcealed", 2, 2, super::hlfuncs::f_synconcealed),
    func("matchadd", 2, 5, super::hlfuncs::f_matchadd),
    func("matchaddpos", 2, 5, super::hlfuncs::f_matchaddpos),
    func("matchdelete", 1, 2, super::hlfuncs::f_matchdelete),
    func("clearmatches", 0, 1, super::hlfuncs::f_clearmatches),
    func("getmatches", 0, 1, super::hlfuncs::f_getmatches),
    func("setmatches", 1, 2, super::hlfuncs::f_setmatches),
    func("matcharg", 1, 1, super::hlfuncs::f_matcharg),
    func("findfile", 1, 3, super::filesearch::f_findfile),
    func("taglist", 1, 2, crate::editor::tag::f_taglist),
    func("getqflist", 0, 1, crate::editor::quickfix::f_getqflist),
    func("getloclist", 1, 2, crate::editor::quickfix::f_getloclist),
    func("setqflist", 1, 3, crate::editor::quickfix::f_setqflist),
    func("setloclist", 2, 4, crate::editor::quickfix::f_setloclist),
    func("tagfiles", 0, 0, crate::editor::tag::f_tagfiles),
    func("gettagstack", 0, 1, crate::editor::tag::f_gettagstack),
    func("settagstack", 2, 3, crate::editor::tag::f_settagstack),
    func("finddir", 1, 3, super::filesearch::f_finddir),
    func("globpath", 2, 5, super::filesearch::f_globpath),
    func("matchfuzzy", 2, 3, super::fuzzy::f_matchfuzzy),
    func("matchfuzzypos", 2, 3, super::fuzzy::f_matchfuzzypos),
    func("matchstrlist", 2, 3, super::hlfuncs::f_matchstrlist),
    func("matchbufline", 4, 5, super::hlfuncs::f_matchbufline),
    func("histadd", 2, 2, super::sysfuncs::f_histadd),
    func("histdel", 1, 2, super::sysfuncs::f_histdel),
    func("histget", 1, 2, super::sysfuncs::f_histget),
    func("histnr", 1, 1, super::sysfuncs::f_histnr),
    func("getenv", 1, 1, super::sysfuncs::f_getenv),
    func("setenv", 2, 2, super::sysfuncs::f_setenv),
    func("environ", 0, 0, super::sysfuncs::f_environ),
    func("getpid", 0, 0, |_, _| int(i64::from(std::process::id()))),
    func("hostname", 0, 0, super::sysfuncs::f_hostname),
    func("stdpath", 1, 1, super::sysfuncs::f_stdpath),
    func("tempname", 0, 0, super::sysfuncs::f_tempname),
    func("executable", 1, 1, super::sysfuncs::f_executable),
    func("exepath", 1, 1, super::sysfuncs::f_exepath),
    func("getfperm", 1, 1, super::sysfuncs::f_getfperm),
    func("setfperm", 2, 2, super::sysfuncs::f_setfperm),
    func("getftime", 1, 1, super::sysfuncs::f_getftime),
    func("getftype", 1, 1, super::sysfuncs::f_getftype),
    func("filewritable", 1, 1, super::sysfuncs::f_filewritable),
    func("file_readable", 1, 1, f_filereadable),
    func("readdir", 1, 2, super::sysfuncs::f_readdir),
    func("rename", 2, 2, super::sysfuncs::f_rename),
    func("resolve", 1, 1, super::sysfuncs::f_resolve),
    func("chdir", 1, 2, super::sysfuncs::f_chdir),
    func("haslocaldir", 0, 3, f_haslocaldir),
    func("isdirectory", 1, 1, |e, a| {
        int(i64::from(std::path::Path::new(&e.tv_str(&a[0])).is_dir()))
    }),
    func("mkdir", 1, 3, |e, a| secure(e, a, f_mkdir)),
    func("writefile", 2, 3, |e, a| {
        if e.check_secure() {
            int(-1)
        } else {
            f_writefile(e, a)
        }
    }),
    func("foreach", 2, 2, |e, a| filter_map(e, a, FilterMap::Foreach)),
    func("floor", 1, 1, |e, a| float_op(e, a, f64::floor)),
    func("bufexists", 1, 1, f_bufexists),
    func("buflisted", 1, 1, f_buflisted),
    func("bufloaded", 1, 1, f_bufloaded),
    func("bufname", 0, 1, f_bufname),
    func("bufnr", 0, 2, f_bufnr),
    func("call", 2, 3, |e, a| e.f_call_func(a)),
    func("timer_info", 0, 1, super::timers::f_timer_info),
    func("timer_pause", 2, 2, super::timers::f_timer_pause),
    func("timer_start", 2, 3, super::timers::f_timer_start),
    func("timer_stop", 1, 1, super::timers::f_timer_stop),
    func("timer_stopall", 0, 0, super::timers::f_timer_stopall),
    func("jobstart", 1, 2, super::jobs::f_jobstart),
    func("jobstop", 1, 1, super::jobs::f_jobstop),
    func("jobwait", 1, 2, super::jobs::f_jobwait),
    func("jobpid", 1, 1, super::jobs::f_jobpid),
    func("jobresize", 3, 3, super::jobs::f_jobresize),
    func("chansend", 2, 2, super::jobs::f_chansend),
    func("chanclose", 1, 2, super::jobs::f_chanclose),
    func("jobclose", 1, 2, super::jobs::f_chanclose),
    func("jobsend", 2, 2, super::jobs::f_chansend),
    func("wait", 2, 3, super::jobs::f_wait),
    func(
        "nvim_get_chan_info",
        1,
        1,
        super::jobs::f_nvim_get_chan_info,
    ),
    func("function", 1, 3, |e, a| e.common_function(a, false)),
    func("funcref", 1, 3, |e, a| e.common_function(a, true)),
    func("garbagecollect", 0, 1, f_garbagecollect),
    func("get", 2, 3, f_get),
    func("getline", 1, 2, f_getline),
    func("bufadd", 1, 1, super::bufinfo::f_bufadd),
    func("bufload", 1, 1, super::bufinfo::f_bufload),
    func("getbufvar", 2, 3, super::bufinfo::f_getbufvar),
    func("setbufvar", 3, 3, |e, a| {
        secure(e, a, super::bufinfo::f_setbufvar)
    }),
    func("getbufinfo", 0, 1, super::bufinfo::f_getbufinfo),
    func("getwininfo", 0, 1, super::bufinfo::f_getwininfo),
    func("setline", 2, 2, super::bufline::f_setline),
    func("append", 2, 2, super::bufline::f_append),
    func("deletebufline", 2, 3, super::bufline::f_deletebufline),
    func("setbufline", 3, 3, super::bufline::f_setbufline),
    func("appendbufline", 3, 3, super::bufline::f_appendbufline),
    func("getbufline", 2, 3, super::bufline::f_getbufline),
    func("getbufoneline", 2, 2, super::bufline::f_getbufoneline),
    func("shellescape", 1, 2, f_shellescape),
    func("getreg", 0, 3, f_getreg),
    func("getregtype", 0, 1, f_getregtype),
    func("has", 1, 1, f_has),
    func("has_key", 2, 2, f_has_key),
    func("index", 2, 4, f_index),
    func("insert", 2, 3, f_insert),
    func("islocked", 1, 1, f_islocked),
    func("items", 1, 1, |e, a| f_dict2list(e, a, Dict2List::Items)),
    func("join", 1, 2, f_join),
    func("keys", 1, 1, |e, a| f_dict2list(e, a, Dict2List::Keys)),
    func("len", 1, 1, f_len),
    func("line", 1, 2, f_line),
    func("log", 1, 1, |e, a| float_op(e, a, f64::ln)),
    func("log10", 1, 1, |e, a| float_op(e, a, f64::log10)),
    func("getchangelist", 0, 1, f_getchangelist),
    func("setreg", 2, 3, super::setreg::f_setreg),
    func("strdisplaywidth", 1, 2, f_strdisplaywidth),
    func("strwidth", 1, 1, f_strwidth),
    func("match", 2, 4, f_match),
    func("matchend", 2, 4, f_matchend),
    func("matchlist", 2, 4, f_matchlist),
    func("matchstr", 2, 4, f_matchstr),
    func("matchstrpos", 2, 4, f_matchstrpos),
    func("reduce", 2, 3, f_reduce),
    func("delete", 1, 2, |e, a| {
        if e.check_secure() {
            int(-1)
        } else {
            f_delete(e, a)
        }
    }),
    func("blob2list", 1, 1, f_blob2list),
    func("list2blob", 1, 1, f_list2blob),
    func("readblob", 1, 3, f_readblob),
    func("map", 2, 2, |e, a| filter_map(e, a, FilterMap::Map)),
    func("getchar", 0, 2, super::charfuncs::f_getchar),
    func("getcompletion", 2, 3, super::cmdexpand::f_getcompletion),
    func("getcharstr", 0, 2, super::charfuncs::f_getcharstr),
    func("getcharmod", 0, 0, super::charfuncs::f_getcharmod),
    func("getcmdline", 0, 0, super::charfuncs::f_getcmdline),
    func("getcmdpos", 0, 0, super::charfuncs::f_getcmdpos),
    func("getcmdtype", 0, 0, super::charfuncs::f_getcmdtype),
    func("input", 1, 3, super::inputfuncs::f_input),
    func("inputdialog", 1, 3, super::inputfuncs::f_inputdialog),
    func("inputsecret", 1, 2, super::inputfuncs::f_inputsecret),
    func("confirm", 1, 4, super::inputfuncs::f_confirm),
    func("inputlist", 1, 1, super::inputfuncs::f_inputlist),
    func("inputsave", 0, 0, super::inputfuncs::f_inputsave),
    func("inputrestore", 0, 0, super::inputfuncs::f_inputrestore),
    func("getcmdcompltype", 0, 0, super::charfuncs::f_getcmdcompltype),
    func("getcmdcomplpat", 0, 0, super::charfuncs::f_getcmdcomplpat),
    func(
        "getcompletiontype",
        1,
        1,
        super::charfuncs::f_getcompletiontype,
    ),
    func("getcmdscreenpos", 0, 0, super::charfuncs::f_getcmdscreenpos),
    func("getcmdprompt", 0, 0, super::charfuncs::f_getcmdprompt),
    func("setcmdline", 1, 2, super::charfuncs::f_setcmdline),
    func("setcmdpos", 1, 1, super::charfuncs::f_setcmdpos),
    func("wildtrigger", 0, 0, super::charfuncs::f_wildtrigger),
    func("wildmenumode", 0, 0, super::charfuncs::f_wildmenumode),
    func("complete", 2, 2, super::complfuncs::f_complete),
    func("complete_add", 1, 1, super::complfuncs::f_complete_add),
    func("complete_check", 0, 0, super::complfuncs::f_complete_check),
    func("complete_info", 0, 1, super::complfuncs::f_complete_info),
    func(
        "nvim__complete_set",
        2,
        2,
        super::complfuncs::f_nvim_complete_set,
    ),
    func("pumvisible", 0, 0, super::complfuncs::f_pumvisible),
    func("pum_getpos", 0, 0, super::complfuncs::f_pum_getpos),
    func("getcmdwintype", 0, 0, super::charfuncs::f_getcmdwintype),
    func("reg_executing", 0, 0, super::statefuncs::f_reg_executing),
    func("eventhandler", 0, 0, super::statefuncs::f_eventhandler),
    func("expandcmd", 1, 2, super::statefuncs::f_expandcmd),
    func("getreginfo", 0, 1, super::statefuncs::f_getreginfo),
    func("getscriptinfo", 0, 1, super::statefuncs::f_getscriptinfo),
    func("getstacktrace", 0, 0, super::statefuncs::f_getstacktrace),
    func("state", 0, 1, super::statefuncs::f_state),
    func("submatch", 1, 2, super::statefuncs::f_submatch),
    func("getmousepos", 0, 0, super::winfuncs::f_getmousepos),
    func("screenrow", 0, 0, super::winfuncs::f_screenrow),
    func("screencol", 0, 0, super::winfuncs::f_screencol),
    func("screenpos", 3, 3, super::winfuncs::f_screenpos),
    func("reg_recorded", 0, 0, super::charfuncs::f_reg_recorded),
    func("reg_recording", 0, 0, super::charfuncs::f_reg_recording),
    func("menu_get", 1, 2, super::menufuncs::f_menu_get),
    func("menu_info", 1, 2, super::menufuncs::f_menu_info),
    func("maparg", 1, 4, super::mapfuncs::f_maparg),
    func("mapcheck", 1, 3, super::mapfuncs::f_mapcheck),
    func("hasmapto", 1, 3, super::mapfuncs::f_hasmapto),
    func("maplist", 0, 1, super::mapfuncs::f_maplist),
    func("mapset", 1, 3, |e, a| {
        secure(e, a, super::mapfuncs::f_mapset)
    }),
    func("mapnew", 2, 2, |e, a| filter_map(e, a, FilterMap::Mapnew)),
    func("max", 1, 1, |e, a| max_min(e, &a[0], true)),
    func("min", 1, 1, |e, a| max_min(e, &a[0], false)),
    func("mode", 0, 1, f_mode),
    func("nr2char", 1, 2, f_nr2char),
    func("pow", 2, 2, f_pow),
    func("printf", 1, 20, |e, a| {
        Value::Str(e.f_printf_impl(&a[0], &a[1..]).into())
    }),
    func("range", 1, 3, f_range),
    func("remove", 2, 3, f_remove),
    func("repeat", 2, 2, f_repeat),
    func("reverse", 1, 1, f_reverse),
    func("round", 1, 1, |e, a| float_op(e, a, f64::round)),
    func("screenattr", 2, 2, |e, a| {
        int(screen_cell(e, a).map_or(-1, |(_, attr)| i64::from(attr)))
    }),
    func("screenchar", 2, 2, |e, a| {
        int(screen_cell(e, a).map_or(-1, |(s, _)| s.chars().next().map_or(0, |c| c as i64)))
    }),
    func("screenchars", 2, 2, f_screenchars),
    func("screenstring", 2, 2, |e, a| {
        Value::Str(screen_cell(e, a).map(|(s, _)| s).unwrap_or_default().into())
    }),
    func("sin", 1, 1, |e, a| float_op(e, a, f64::sin)),
    func("sort", 1, 3, |e, a| do_sort_uniq(e, a, true)),
    func("split", 1, 3, f_split),
    func("sqrt", 1, 1, |e, a| float_op(e, a, f64::sqrt)),
    func("str2float", 1, 1, f_str2float),
    func("str2nr", 1, 3, f_str2nr),
    func("strcharlen", 1, 1, |e, a| strchar_common(e, &a[0], true)),
    func("strchars", 1, 2, f_strchars),
    func("stridx", 2, 3, f_stridx),
    func("string", 1, 1, f_string),
    func("strlen", 1, 1, |e, a| {
        Value::Int(e.tv_str(&a[0]).len() as i64)
    }),
    func("strpart", 2, 4, f_strpart),
    func("strridx", 2, 3, f_strridx),
    func("substitute", 4, 4, f_substitute),
    func("tan", 1, 1, |e, a| float_op(e, a, f64::tan)),
    func("tolower", 1, 1, |e, a| {
        Value::Str(strcase_save(&e.tv_str(&a[0]), false).into())
    }),
    func("toupper", 1, 1, |e, a| {
        Value::Str(strcase_save(&e.tv_str(&a[0]), true).into())
    }),
    func("tr", 3, 3, f_tr),
    func("trim", 1, 3, f_trim),
    func("type", 1, 1, f_type),
    func("uniq", 1, 3, |e, a| do_sort_uniq(e, a, false)),
    func("values", 1, 1, |e, a| f_dict2list(e, a, Dict2List::Values)),
    func("getcurpos", 0, 1, f_getcurpos),
    func("getjumplist", 0, 2, f_getjumplist),
    func("virtcol", 1, 3, f_virtcol),
    func("changenr", 0, 0, f_changenr),
    func("getpos", 1, 1, f_getpos),
    func("getregion", 2, 3, super::region::f_getregion),
    func("getregionpos", 2, 3, super::region::f_getregionpos),
    func("setpos", 2, 2, f_setpos),
    func("gettabinfo", 0, 1, super::winfuncs::f_gettabinfo),
    func("gettabvar", 2, 3, super::winfuncs::f_gettabvar),
    func("gettabwinvar", 3, 4, super::winfuncs::f_gettabwinvar),
    func("getwinvar", 2, 3, super::winfuncs::f_getwinvar),
    func("settabvar", 3, 3, super::winfuncs::f_settabvar),
    func("settabwinvar", 4, 4, super::winfuncs::f_settabwinvar),
    func("setwinvar", 3, 3, super::winfuncs::f_setwinvar),
    func("tabpagebuflist", 0, 1, super::winfuncs::f_tabpagebuflist),
    func("tabpagenr", 0, 1, super::winfuncs::f_tabpagenr),
    func("tabpagewinnr", 1, 2, super::winfuncs::f_tabpagewinnr),
    func("win_execute", 2, 3, super::winfuncs::f_win_execute),
    func("win_findbuf", 1, 1, super::winfuncs::f_win_findbuf),
    func("win_id2tabwin", 1, 1, super::winfuncs::f_win_id2tabwin),
    func("win_id2win", 1, 1, super::winfuncs::f_win_id2win),
    func("win_screenpos", 1, 1, super::winfuncs::f_win_screenpos),
    func(
        "win_move_separator",
        2,
        2,
        super::winfuncs::f_win_move_separator,
    ),
    func(
        "win_move_statusline",
        2,
        2,
        super::winfuncs::f_win_move_statusline,
    ),
    func("win_splitmove", 2, 3, super::winfuncs::f_win_splitmove),
    func("buffer_exists", 1, 1, f_bufexists),
    func("buffer_name", 0, 1, f_bufname),
    func("buffer_number", 0, 1, f_bufnr),
    func("last_buffer_nr", 0, 0, super::miscfuncs::f_last_buffer_nr),
    func("getwinpos", 0, 1, super::miscfuncs::f_getwinpos),
    func("getwinposx", 0, 0, super::miscfuncs::f_getwinposxy),
    func("getwinposy", 0, 0, super::miscfuncs::f_getwinposxy),
    func("foreground", 0, 0, super::miscfuncs::f_foreground),
    func("windowsversion", 0, 0, super::miscfuncs::f_windowsversion),
    func("gettext", 1, 1, super::miscfuncs::f_gettext),
    func("did_filetype", 0, 0, super::miscfuncs::f_did_filetype),
    func("diff_filler", 1, 1, super::miscfuncs::f_diff_filler),
    func("diff_hlID", 2, 2, super::miscfuncs::f_diff_hlid),
    func("swapname", 1, 1, super::miscfuncs::f_swapname),
    func("swapinfo", 1, 1, super::miscfuncs::f_swapinfo),
    func("filecopy", 2, 2, super::miscfuncs::f_filecopy),
    func("undofile", 1, 1, super::miscfuncs::f_undofile),
    func("getcellwidths", 0, 0, super::miscfuncs::f_getcellwidths),
    func("setcellwidths", 1, 1, super::miscfuncs::f_setcellwidths),
    func("swapfilelist", 0, 0, super::miscfuncs::f_swapfilelist),
    func("winrestcmd", 0, 0, super::winfuncs::f_winrestcmd),
    func("win_getid", 0, 2, f_win_getid),
    func("win_gettype", 0, 1, f_win_gettype),
    func("win_gotoid", 1, 1, f_win_gotoid),
    func("winbufnr", 1, 1, f_winbufnr),
    func("bufwinid", 1, 1, |e, a| buf_win_common(e, a, false)),
    func("bufwinnr", 1, 1, |e, a| buf_win_common(e, a, true)),
    func("cursor", 1, 3, f_cursor),
    func("charcol", 1, 2, f_charcol),
    func("getcharpos", 1, 1, f_getcharpos),
    func("getcursorcharpos", 0, 1, f_getcursorcharpos),
    func("setcharpos", 2, 2, f_setcharpos),
    func("setcursorcharpos", 1, 3, f_setcursorcharpos),
    func("line2byte", 1, 1, f_line2byte),
    func("byte2line", 1, 1, f_byte2line),
    func("nextnonblank", 1, 1, f_nextnonblank),
    func("prevnonblank", 1, 1, f_prevnonblank),
    func("virtcol2col", 3, 3, f_virtcol2col),
    func("shiftwidth", 0, 1, f_shiftwidth),
    func("getcharsearch", 0, 0, f_getcharsearch),
    func("setcharsearch", 1, 1, f_setcharsearch),
    func("getmarklist", 0, 1, f_getmarklist),
    func("wordcount", 0, 0, f_wordcount),
    func("search", 1, 5, super::searchfuncs::f_search),
    func("searchpos", 1, 5, super::searchfuncs::f_searchpos),
    func("searchpair", 3, 7, super::searchfuncs::f_searchpair),
    func("searchpairpos", 3, 7, super::searchfuncs::f_searchpairpos),
    func("searchcount", 0, 1, super::searchfuncs::f_searchcount),
    func("searchdecl", 1, 3, super::searchfuncs::f_searchdecl),
    func("foldclosed", 1, 1, f_foldclosed),
    func("foldclosedend", 1, 1, f_foldclosedend),
    func("foldlevel", 1, 1, f_foldlevel),
    func("indent", 1, 1, f_indent),
    func("cindent", 1, 1, f_cindent),
    func("foldtext", 0, 0, f_foldtext),
    func("foldtextresult", 1, 1, f_foldtextresult),
    func("wincol", 0, 0, f_wincol),
    func("winheight", 1, 1, f_winheight),
    func("winrestview", 1, 1, f_winrestview),
    func("winsaveview", 0, 0, f_winsaveview),
    func("winwidth", 1, 1, f_winwidth),
    func("winline", 0, 0, f_winline),
    func("winnr", 0, 1, f_winnr),
    func("winlayout", 0, 1, f_winlayout),
    func("visualmode", 0, 1, f_visualmode),
    func("undotree", 0, 1, f_undotree),
];

/// `FUNCS` by name.
static BY_NAME: LazyLock<HashMap<&'static str, &'static Func>> =
    LazyLock::new(|| FUNCS.iter().map(|f| (f.name, f)).collect());

fn find(name: &str) -> Option<&'static Func> {
    BY_NAME.get(name).copied()
}

/// `check_internal_func`: the builtin `name` takes `n` arguments, else the message; `E117` for no such function.
pub(super) fn check_args(name: &str, n: usize) -> Res<()> {
    let f = find(name).ok_or_else(|| format!("E117: Unknown function: {name}"))?;
    if n < f.min {
        return Err(format!("E119: Not enough arguments for function: {name}"));
    }
    if n > f.max {
        return Err(format!("E118: Too many arguments for function: {name}"));
    }
    Ok(())
}

/// The least and most arguments a builtin takes.
pub(super) fn arity(name: &str) -> Option<(usize, usize)> {
    find(name).map(|f| (f.min, f.max))
}

/// Whether builtin function `name` exists (`exists('*name')`).
pub(in crate::editor) fn known(name: &str) -> bool {
    find(name).is_some()
}

impl Editor {
    /// `call_func` of a builtin: the arity is checked, then the function runs.
    pub(in crate::editor) fn call(&mut self, name: &str, args: Vec<Value>) -> Res<Value> {
        self.call_named(name, args, None)
    }

    /// `call_func` of a name: a user function, else a builtin (which has no `self`).
    pub(in crate::editor) fn call_named(
        &mut self,
        name: &str,
        args: Vec<Value>,
        selfdict: Option<super::value::Dict>,
    ) -> Res<Value> {
        // A name that is not a builtin's is a user function.
        if let Some(r) = self.call_user(name, args.clone(), selfdict) {
            self.update_force_abort();
            return r;
        }
        let f = find(name).ok_or_else(|| format!("E117: Unknown function: {name}"))?;
        if args.len() < f.min {
            return Err(format!("E119: Not enough arguments for function: {name}"));
        }
        if args.len() > f.max {
            return Err(format!("E118: Too many arguments for function: {name}"));
        }
        let r = (f.run)(self, &args);
        // An error in the function has not reached its throw point yet (`call_func`).
        self.update_force_abort();
        Ok(r)
    }

    // ---- `tv_get_*`: the conversions with the messages of typval.c -----------------------------

    /// `tv_get_number_chk`: None after the error is given.
    pub(in crate::editor) fn nr_chk(&mut self, v: &Value) -> Option<i64> {
        match v {
            Value::Int(n) => Some(*n),
            Value::Str(s) => Some(super::str_to_int(s)),
            Value::Bool(b) => Some(i64::from(*b)),
            Value::None => Some(0),
            Value::Float(_) => self.error_none("E805: Using a Float as a Number"),
            Value::Func(_) | Value::Partial(_) => {
                self.error_none("E703: Using a Funcref as a Number")
            }
            Value::List(_) => self.error_none("E745: Using a List as a Number"),
            Value::Dict(_) => self.error_none("E728: Using a Dictionary as a Number"),
            Value::Blob(_) => self.error_none("E974: Using a Blob as a Number"),
        }
    }

    /// `tv_get_number`: 0 after an error (only `tv_get_number_chk` without an error flag gives -1).
    pub(in crate::editor) fn nr(&mut self, v: &Value) -> i64 {
        self.nr_chk(v).unwrap_or(0)
    }

    /// `tv_get_string_chk`.
    pub(in crate::editor) fn str_chk(&mut self, v: &Value) -> Option<String> {
        match v {
            Value::Func(_) | Value::Partial(_) => {
                self.error_none("E729: Using a Funcref as a String")
            }
            Value::List(_) => self.error_none("E730: Using a List as a String"),
            Value::Dict(_) => self.error_none("E731: Using a Dictionary as a String"),
            Value::Blob(_) => self.error_none("E976: Using a Blob as a String"),
            v => Some(v.text()),
        }
    }

    /// `tv_get_string`: empty after an error.
    pub(in crate::editor) fn tv_str(&mut self, v: &Value) -> String {
        self.str_chk(v).unwrap_or_default()
    }

    /// `tv_get_float_chk`.
    fn flt_chk(&mut self, v: &Value) -> Option<f64> {
        match v {
            Value::Float(f) => Some(*f),
            Value::Int(n) => Some(*n as f64),
            _ => self.error_none("E808: Number or Float required"),
        }
    }

    fn error_none<T>(&mut self, msg: &str) -> Option<T> {
        self.error(msg);
        None
    }

    /// `tv_check_for_*_arg`: the message names the argument (1-based).
    pub(in crate::editor) fn check_arg(&mut self, ok: bool, what: &str, idx: usize) -> bool {
        if !ok {
            self.error(format!("{what} required for argument {}", idx + 1));
        }
        ok
    }

    pub(super) fn tv_equal(&mut self, a: &Value, b: &Value, ic: bool) -> bool {
        self.equal(a, b, ic, 0).unwrap_or(false)
    }
}

/// `check_secure` in front of a function that could do harm (`api_wrapper` for every `nvim_*` one): in the sandbox `E48`.
fn secure(e: &mut Editor, a: &[Value], f: impl Fn(&mut Editor, &[Value]) -> Value) -> Value {
    if e.check_secure() { int(0) } else { f(e, a) }
}

pub(in crate::editor) fn int(n: i64) -> Value {
    Value::Int(n)
}

/// The value a failed copy leaves: a null List or Dictionary prints as an empty one.
fn null_of(v: &Value) -> Value {
    match v {
        Value::List(_) => Value::list(Vec::new()),
        Value::Dict(_) => Value::dict(DictMap::new()),
        v => v.clone(),
    }
}

/// `tv_list_uidx` and `tv_list_find`: the index of item `n` (negative counts from the end).
fn list_find(len: usize, n: i64) -> Option<usize> {
    let n = if n < 0 { n + len as i64 } else { n };
    usize::try_from(n).ok().filter(|&k| k < len)
}

// ---- copies --------------------------------------------------------------------------------------

/// What `var_item_copy` remembers: with a copy ID a container met again is the copy made earlier.
struct Memo {
    done: HashMap<usize, Value>,
    use_id: bool,
}

impl Memo {
    fn new(use_id: bool) -> Memo {
        Memo {
            done: HashMap::new(),
            use_id,
        }
    }
}

const DICT_MAXNEST: usize = 100;

/// `var_item_copy`: None is FAIL (nested too deep; the caller gives the error).
fn var_item_copy(v: &Value, deep: bool, memo: &mut Memo, depth: usize) -> Option<Value> {
    if depth >= DICT_MAXNEST {
        return None;
    }
    Some(match v {
        Value::List(l) => {
            let key = Gc::as_ptr(l) as usize;
            if let Some(done) = memo.done.get(&key).filter(|_| memo.use_id) {
                return Some(done.clone());
            }
            let copy = Value::list(Vec::new());
            memo.done.insert(key, copy.clone());
            let items = l.borrow().to_vec();
            let mut out = Vec::with_capacity(items.len());
            for x in &items {
                out.push(if deep {
                    var_item_copy(x, deep, memo, depth + 1)?
                } else {
                    x.clone()
                });
            }
            if let Value::List(c) = &copy {
                c.borrow_mut().items = out.into_iter().map(Item::new).collect();
            }
            copy
        }
        Value::Dict(d) => {
            let key = Gc::as_ptr(d) as usize;
            if let Some(done) = memo.done.get(&key).filter(|_| memo.use_id) {
                return Some(done.clone());
            }
            let copy = Value::dict(DictMap::new());
            memo.done.insert(key, copy.clone());
            let items = d.borrow().to_map();
            let mut out = DictMap::new();
            for (k, x) in &items {
                out.insert(
                    k.clone(),
                    if deep {
                        var_item_copy(x, deep, memo, depth + 1)?
                    } else {
                        x.clone()
                    },
                );
            }
            if let Value::Dict(c) = &copy {
                c.borrow_mut().map = out
                    .into_iter()
                    .map(|(k, v)| (k, DictItem::new(v)))
                    .collect();
            }
            copy
        }
        // `tv_blob_copy`: a NULL Blob stays NULL.
        Value::Blob(b) => {
            let b = b.borrow();
            if b.null {
                Value::null_blob()
            } else {
                Value::blob(b.bytes.clone())
            }
        }
        v => v.clone(),
    })
}

pub(super) fn f_deepcopy(e: &mut Editor, a: &[Value]) -> Value {
    if let Some(b) = a.get(1) {
        let ok = matches!(b, Value::Bool(_) | Value::Int(0 | 1));
        if !e.check_arg(ok, "E1212: Bool", 1) {
            return int(0);
        }
    }
    let noref = a.get(1).is_some_and(|b| e.nr(b) != 0);
    match var_item_copy(&a[0], true, &mut Memo::new(!noref), 0) {
        Some(v) => v,
        None => {
            e.error("E698: Variable nested too deep for making a copy");
            null_of(&a[0])
        }
    }
}

// ---- numbers -------------------------------------------------------------------------------------

fn f_abs(e: &mut Editor, a: &[Value]) -> Value {
    if let Value::Float(f) = &a[0] {
        return Value::Float(f.abs());
    }
    match e.nr_chk(&a[0]) {
        None => int(-1),
        Some(n) if n > 0 => int(n),
        Some(n) => int(n.wrapping_neg()),
    }
}

/// `float_op_wrapper`: a Float result, 0.0 after an error.
fn float_op(e: &mut Editor, a: &[Value], f: fn(f64) -> f64) -> Value {
    Value::Float(e.flt_chk(&a[0]).map_or(0.0, f))
}

fn f_atan2(e: &mut Editor, a: &[Value]) -> Value {
    let r = e
        .flt_chk(&a[0])
        .and_then(|x| e.flt_chk(&a[1]).map(|y| x.atan2(y)));
    Value::Float(r.unwrap_or(0.0))
}

fn f_fmod(e: &mut Editor, a: &[Value]) -> Value {
    let r = e
        .flt_chk(&a[0])
        .and_then(|x| e.flt_chk(&a[1]).map(|y| x % y));
    Value::Float(r.unwrap_or(0.0))
}

fn f_pow(e: &mut Editor, a: &[Value]) -> Value {
    let r = e
        .flt_chk(&a[0])
        .and_then(|x| e.flt_chk(&a[1]).map(|y| x.powf(y)));
    Value::Float(r.unwrap_or(0.0))
}

fn f_float2nr(e: &mut Editor, a: &[Value]) -> Value {
    let Some(f) = e.flt_chk(&a[0]) else {
        return int(0);
    };
    let max = i64::MAX as f64;
    int(if f <= -max + f64::EPSILON {
        -i64::MAX
    } else if f >= max - f64::EPSILON {
        i64::MAX
    } else {
        f as i64
    })
}

fn f_str2float(e: &mut Editor, a: &[Value]) -> Value {
    let s = e.tv_str(&a[0]);
    let mut p = skipwhite(&s, 0);
    let isneg = s.as_bytes().get(p) == Some(&b'-');
    if matches!(s.as_bytes().get(p), Some(b'+' | b'-')) {
        p = skipwhite(&s, p + 1);
    }
    let (f, _) = expr::string2float(&s[p..]);
    Value::Float(if isneg { -f } else { f })
}

/// `vim_str2nr` with an explicit base (`str2nr()`): `0x`, `0b` and `0o` are skipped when they match the base, the
/// digits are read to the end of the valid ones, a quote between digits is skipped with `quote`.
fn str2nr_base(s: &str, base: u32, quote: bool) -> u64 {
    let b = s.as_bytes();
    let mut p = 0;
    let prefix: &[u8] = match base {
        2 => b"bB",
        8 => b"oO",
        16 => b"xX",
        _ => b"",
    };
    if base != 10
        && b.get(p) == Some(&b'0')
        && b.get(p + 1).is_some_and(|c| prefix.contains(c))
        && b.get(p + 2).is_some_and(|&c| (c as char).is_digit(base))
    {
        p += 2;
    }
    let mut n: u64 = 0;
    while let Some(&c) = b.get(p) {
        if quote && c == b'\'' && p > 0 && b.get(p + 1).is_some_and(|&d| (d as char).is_digit(base))
        {
            p += 1;
            continue;
        }
        let Some(d) = (c as char).to_digit(base) else {
            break;
        };
        n = n
            .saturating_mul(u64::from(base))
            .saturating_add(u64::from(d));
        p += 1;
    }
    n.min(i64::MAX as u64)
}

fn f_str2nr(e: &mut Editor, a: &[Value]) -> Value {
    let (mut base, mut quote) = (10, false);
    if let Some(b) = a.get(1) {
        base = e.nr(b);
        if !matches!(base, 2 | 8 | 10 | 16) {
            e.error("E474: Invalid argument");
            return int(0);
        }
        if let Some(q) = a.get(2) {
            quote = e.nr(q) != 0;
        }
    }
    let s = e.tv_str(&a[0]);
    let mut p = skipwhite(&s, 0);
    let isneg = s.as_bytes().get(p) == Some(&b'-');
    if matches!(s.as_bytes().get(p), Some(b'+' | b'-')) {
        p = skipwhite(&s, p + 1);
    }
    let n = str2nr_base(&s[p..], base as u32, quote) as i64;
    int(if isneg { -n } else { n })
}

fn f_char2nr(e: &mut Editor, a: &[Value]) -> Value {
    if let Some(b) = a.get(1)
        && e.nr_chk(b).is_none()
    {
        return int(0);
    }
    int(e.tv_str(&a[0]).chars().next().map_or(0, |c| c as i64))
}

fn f_nr2char(e: &mut Editor, a: &[Value]) -> Value {
    if let Some(b) = a.get(1) {
        // "utf8" is ignored
        if e.nr_chk(b).is_none() {
            return int(0);
        }
    }
    let Some(num) = e.nr_chk(&a[0]) else {
        return int(0);
    };
    if num < 0 {
        e.error("E5070: Character number must not be less than zero");
        return int(0);
    }
    if num > i64::from(i32::MAX) {
        e.error(format!(
            "E5071: Character number must not be greater than INT_MAX ({})",
            i32::MAX
        ));
        return int(0);
    }
    // A NUL ends a C string: nr2char(0) is empty. A surrogate is no UTF-8 (U+FFFD).
    Value::Str(match num {
        0 => String::new().into(),
        n => RcStr::from(
            &*char::from_u32(n as u32)
                .unwrap_or('\u{fffd}')
                .encode_utf8(&mut [0; 4]),
        ),
    })
}

fn f_range(e: &mut Editor, a: &[Value]) -> Value {
    let mut error = false;
    let mut get = |e: &mut Editor, v: &Value| match e.nr_chk(v) {
        Some(n) => n,
        None => {
            error = true;
            0
        }
    };
    let mut start = get(e, &a[0]);
    let mut stride = 1;
    let end;
    if a.len() < 2 {
        end = start - 1;
        start = 0;
    } else {
        end = get(e, &a[1]);
        if let Some(s) = a.get(2) {
            stride = get(e, s);
        }
    }
    if error {
        return int(0);
    }
    if stride == 0 {
        e.error("E726: Stride is zero");
        return int(0);
    }
    if stride < i32::MIN as i64 || stride > i32::MAX as i64 {
        e.error(format!("E1510: Value too large: {stride}"));
        return int(0);
    }
    if if stride > 0 { end < start } else { end > start } {
        // One step before the start gives an empty list, further away is an error (subtracted unsigned: no overflow).
        let back = if stride > 0 {
            (start as u64).wrapping_sub(end as u64)
        } else {
            (end as u64).wrapping_sub(start as u64)
        };
        if back > 1 {
            e.error("E727: Start past end");
            return int(0);
        }
        return Value::list(Vec::new());
    }
    let span = if stride > 0 {
        (end as u64).wrapping_sub(start as u64)
    } else {
        (start as u64).wrapping_sub(end as u64)
    };
    let count = span / stride.unsigned_abs();
    // The number of items is `count + 1` and must fit in an int.
    if count >= i32::MAX as u64 {
        e.error(format!(
            "E1510: Value too large: {}",
            count.saturating_add(1)
        ));
        return int(0);
    }
    // `count + 1` items: Neovim's loop `i += stride` overflows past the largest or smallest Number and never ends (a Neovim
    // bug, `valid` 319 in NEOVIM_BUGS), rim stops there.
    Value::list(
        (0..=count as i64)
            .map(|k| int(start.wrapping_add(k * stride)))
            .collect(),
    )
}

/// `max_min`.
fn max_min(e: &mut Editor, v: &Value, domax: bool) -> Value {
    let items: Vec<Value> = match v {
        Value::List(l) => l.borrow().to_vec(),
        Value::Dict(d) => d.borrow().values().cloned().collect(),
        _ => {
            e.error(format!(
                "E712: Argument of {} must be a List or Dictionary",
                if domax { "max()" } else { "min()" }
            ));
            return int(0);
        }
    };
    if items.is_empty() {
        return int(0);
    }
    let mut n = if domax { i64::MIN } else { i64::MAX };
    for x in &items {
        let Some(i) = e.nr_chk(x) else { return int(0) };
        if if domax { i > n } else { i < n } {
            n = i;
        }
    }
    int(n)
}

// ---- types and containers ------------------------------------------------------------------------

fn f_type(_e: &mut Editor, a: &[Value]) -> Value {
    int(a[0].type_nr())
}

fn f_empty(_e: &mut Editor, a: &[Value]) -> Value {
    int(i64::from(match &a[0] {
        Value::Str(s) => s.is_empty(),
        Value::Int(n) => *n == 0,
        Value::Float(f) => *f == 0.0,
        Value::List(l) => l.borrow().is_empty(),
        Value::Dict(d) => d.borrow().is_empty(),
        Value::Blob(b) => b.borrow().bytes.is_empty(),
        Value::Bool(b) => !*b,
        Value::None => true,
        Value::Func(_) | Value::Partial(_) => false,
    }))
}

fn f_len(e: &mut Editor, a: &[Value]) -> Value {
    match &a[0] {
        Value::Str(_) | Value::Int(_) => int(e.tv_str(&a[0]).len() as i64),
        Value::List(l) => int(l.borrow().len() as i64),
        Value::Dict(d) => int(d.borrow().len() as i64),
        Value::Blob(b) => int(b.borrow().bytes.len() as i64),
        _ => {
            e.error("E701: Invalid type for len()");
            int(0)
        }
    }
}

/// `value_check_lock` of a List argument: the message is given when it is locked.
fn list_locked(e: &mut Editor, l: &List, what: &str) -> bool {
    value_check_lock(l.borrow().lock, Some(what))
        .map(|m| e.error(m))
        .is_some()
}

/// `value_check_lock` of a Dictionary argument.
fn blob_locked(e: &mut Editor, b: &Blob, what: &str) -> bool {
    value_check_lock(b.borrow().lock, Some(what))
        .map(|m| e.error(m))
        .is_some()
}

/// `value_check_lock` Dictionary argument.
fn dict_locked(e: &mut Editor, d: &Dict, what: &str) -> bool {
    value_check_lock(d.borrow().lock, Some(what))
        .map(|m| e.error(m))
        .is_some()
}

/// `f_islocked`: -1 when the name is none, an error was given or the variable does not exist.
fn f_islocked(e: &mut Editor, a: &[Value]) -> Value {
    use super::lval::Place;
    let s = e.tv_str(&a[0]);
    let (end, lv) = e.get_lval(
        &s,
        0,
        None,
        false,
        false,
        false,
        super::cmdline::FNE_CHECK_START,
        true,
    );
    let (Some(end), Some(name)) = (end, lv.name.clone()) else {
        return int(-1);
    };
    if end < s.len() {
        let t = e.tail(&s, end);
        e.error(format!(
            "{}: {t}",
            if name.is_empty() {
                "E475: Invalid argument"
            } else {
                "E488: Trailing characters"
            }
        ));
        return int(-1);
    }
    match &lv.place {
        Place::Var => match e.find_item(&name) {
            Some((d, k)) => {
                let d = d.borrow();
                let it = &d.map[&*k];
                int(i64::from(
                    it.flags & DI_LOCK != 0 || it.tv.is_locked(it.lock),
                ))
            }
            None => int(-1),
        },
        Place::Range { .. } => {
            e.error("E786: Range not allowed");
            int(-1)
        }
        Place::NewKey { key, .. } => {
            e.error(format!("E716: Key not present in Dictionary: \"{key}\""));
            int(-1)
        }
        Place::Item { list, idx } => {
            let b = list.borrow();
            int(i64::from(b.items[*idx].tv.is_locked(b.items[*idx].lock)))
        }
        Place::Key { dict, key } => {
            let b = dict.borrow();
            int(i64::from(b.map[&**key].tv.is_locked(b.map[&**key].lock)))
        }
        Place::VarTv | Place::Blob { .. } => int(-1),
    }
}

fn f_add(e: &mut Editor, a: &[Value]) -> Value {
    if let Value::List(l) = &a[0] {
        if list_locked(e, l, "add() argument") {
            return int(1);
        }
        l.borrow_mut().push(a[1].clone());
        return a[0].clone();
    }
    if let Value::Blob(b) = &a[0] {
        if !b.borrow().null
            && !blob_locked(e, b, "add() argument")
            && let Some(n) = e.nr_chk(&a[1])
        {
            b.borrow_mut().bytes.push(n as u8);
            return a[0].clone();
        }
        return int(1);
    }
    e.error("E897: List or Blob required");
    int(1)
}

#[derive(Clone, Copy)]
enum Dict2List {
    Keys,
    Values,
    Items,
}

fn f_dict2list(e: &mut Editor, a: &[Value], what: Dict2List) -> Value {
    let Value::Dict(d) = &a[0] else {
        if matches!(what, Dict2List::Items) {
            return items_of(e, &a[0]);
        }
        e.check_arg(false, "E1206: Dictionary", 0);
        return Value::list(Vec::new());
    };
    let d = d.borrow();
    Value::list(match what {
        Dict2List::Keys => d.keys().map(|k| Value::Str(k.clone())).collect(),
        Dict2List::Values => d.values().cloned().collect(),
        Dict2List::Items => d
            .iter()
            .map(|(k, v)| Value::list(vec![Value::Str(k.clone()), v.clone()]))
            .collect(),
    })
}

/// `items()` of a String or a List (a Dictionary is `f_dict2list`).
fn items_of(e: &mut Editor, v: &Value) -> Value {
    match v {
        Value::Str(s) => Value::list(
            graphemes::iter(s)
                .enumerate()
                .map(|(i, c)| Value::list(vec![int(i as i64), Value::Str(c.into())]))
                .collect(),
        ),
        Value::List(l) => Value::list(
            l.borrow()
                .iter()
                .enumerate()
                .map(|(i, x)| Value::list(vec![int(i as i64), x.clone()]))
                .collect(),
        ),
        Value::Blob(b) => Value::list(
            b.borrow()
                .bytes
                .iter()
                .enumerate()
                .map(|(i, x)| Value::list(vec![int(i as i64), int(i64::from(*x))]))
                .collect(),
        ),
        _ => {
            e.error("E1225: List, Dictionary, Blob or String required for argument 1");
            int(0)
        }
    }
}

fn f_has_key(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Dict(d) = &a[0] else {
        e.check_arg(false, "E1206: Dictionary", 0);
        return int(0);
    };
    let key = e.tv_str(&a[1]);
    int(i64::from(d.borrow().contains_key(&key)))
}

fn f_get(e: &mut Editor, a: &[Value]) -> Value {
    let mut tv: Option<Value> = None;
    match &a[0] {
        Value::Blob(b) => {
            if let Some(i) = e.nr_chk(&a[1]) {
                let (i, len) = (i64::from(i as i32), b.borrow().bytes.len() as i64);
                let idx = if i < 0 { len + i } else { i };
                if (0..len).contains(&idx) {
                    return int(i64::from(b.borrow().bytes[idx as usize]));
                }
                // Out of range: -1 without a default.
                return a.get(2).cloned().unwrap_or(int(-1));
            }
            return a.get(2).cloned().unwrap_or(int(0));
        }
        Value::List(l) => {
            if let Some(i) = e.nr_chk(&a[1]) {
                tv = list_find(l.borrow().len(), i).map(|k| l.borrow()[k].clone());
            }
        }
        Value::Dict(d) => {
            let key = e.tv_str(&a[1]);
            tv = d.borrow().get(&key).cloned();
        }
        Value::Func(_) | Value::Partial(_) => {
            let what = e.tv_str(&a[1]);
            let (name, args, dict) = match &a[0] {
                Value::Partial(p) => (p.name.clone(), p.args.clone(), p.dict.clone()),
                Value::Func(n) => (n.clone(), Vec::new(), None),
                _ => unreachable!("a function"),
            };
            match what.as_str() {
                "func" => {
                    tv = Some(match &a[0] {
                        Value::Partial(p) if p.func_id.is_some() => Value::Partial(p.clone()),
                        _ => Value::Func(name),
                    })
                }
                "name" => tv = Some(Value::Str(name)),
                "dict" => tv = dict.map(Value::Dict),
                "args" => tv = Some(Value::list(args)),
                "arity" => {
                    let (required, optional, varargs) =
                        e.func_arity(&name).unwrap_or((0, 0, false));
                    let given = args.len();
                    let (required, optional) = if given >= required + optional {
                        (0, 0)
                    } else if given > required {
                        (0, optional - (given - required))
                    } else {
                        (required - given, optional)
                    };
                    let mut d = DictMap::new();
                    d.insert("required".into(), int(required as i64));
                    d.insert("optional".into(), int(optional as i64));
                    d.insert("varargs".into(), Value::Bool(varargs));
                    tv = Some(Value::dict(d));
                }
                _ => e.error(format!("E475: Invalid argument: {what}")),
            }
        }
        _ => e.error("E896: Argument of get() must be a List, Dictionary or Blob"),
    }
    tv.or_else(|| a.get(2).cloned()).unwrap_or(int(0))
}

fn f_index(e: &mut Editor, a: &[Value]) -> Value {
    if let Value::Blob(b) = &a[0] {
        let mut start = 0;
        if let Some(s) = a.get(2) {
            let Some(n) = e.nr_chk(s) else { return int(-1) };
            start = i64::from(n as i32);
        }
        if b.borrow().null {
            return int(-1);
        }
        let bytes = b.borrow().bytes.clone();
        if start < 0 {
            start = (bytes.len() as i64 + start).max(0);
        }
        for (i, byte) in bytes.iter().enumerate().skip(start as usize) {
            if e.tv_equal(&int(i64::from(*byte)), &a[1], false) {
                return int(i as i64);
            }
        }
        return int(-1);
    }
    let Value::List(l) = &a[0] else {
        e.error("E897: List or Blob required");
        return int(-1);
    };
    let items = l.borrow().clone();
    let mut start = Some(0usize);
    let mut ic = false;
    if let Some(s) = a.get(2) {
        start = e.nr_chk(s).and_then(|n| list_find(items.len(), n));
        if let Some(i) = a.get(3) {
            match e.nr_chk(i) {
                Some(n) => ic = n != 0,
                None => start = None,
            }
        }
    }
    let Some(start) = start else { return int(-1) };
    for (i, x) in items.iter().enumerate().skip(start) {
        if e.tv_equal(x, &a[1], ic) {
            return int(i as i64);
        }
    }
    int(-1)
}

fn f_insert(e: &mut Editor, a: &[Value]) -> Value {
    if let Value::Blob(b) = &a[0] {
        if b.borrow().null || blob_locked(e, b, "insert() argument") {
            return int(0);
        }
        let mut before = 0;
        let len = b.borrow().bytes.len() as i64;
        if let Some(arg) = a.get(2) {
            let Some(n) = e.nr_chk(arg) else {
                return int(0);
            };
            before = i64::from(n as i32);
            if before < 0 || before > len {
                let m = e.tv_str(arg);
                e.error(format!("E475: Invalid argument: {m}"));
                return int(0);
            }
        }
        let Some(n) = e.nr_chk(&a[1]) else {
            return int(0);
        };
        let val = i64::from(n as i32);
        if !(0..=255).contains(&val) {
            let m = e.tv_str(&a[1]);
            e.error(format!("E475: Invalid argument: {m}"));
            return int(0);
        }
        b.borrow_mut().bytes.insert(before as usize, val as u8);
        return a[0].clone();
    }
    let Value::List(l) = &a[0] else {
        e.error("E899: Argument of insert() must be a List or Blob");
        return int(0);
    };
    if list_locked(e, l, "insert() argument") {
        return int(0);
    }
    let mut before = 0;
    if let Some(b) = a.get(2) {
        match e.nr_chk(b) {
            Some(n) => before = n,
            None => return int(0),
        }
    }
    let len = l.borrow().len();
    let at = if before == len as i64 {
        len
    } else {
        match list_find(len, before) {
            Some(k) => k,
            None => {
                e.error(format!("E684: List index out of range: {before}"));
                return int(0);
            }
        }
    };
    l.borrow_mut().insert(at, a[1].clone());
    e.list_changed(l, at, 1, true);
    a[0].clone()
}

fn f_remove(e: &mut Editor, a: &[Value]) -> Value {
    match &a[0] {
        Value::Dict(d) => {
            if a.len() > 2 {
                e.error("E118: Too many arguments for function: remove()");
                return int(0);
            }
            if dict_locked(e, d, "remove() argument") {
                return int(0);
            }
            let Some(key) = e.str_chk(&a[1]) else {
                return int(0);
            };
            let flags = d.borrow().map.get(key.as_str()).map(|i| i.flags);
            if let Some(m) = flags.and_then(|f| {
                var_check_fixed(f, "remove() argument")
                    .or_else(|| var_check_ro(f, "remove() argument", e.scripts.sandbox > 0))
            }) {
                e.error(m);
                return int(0);
            }
            let removed = d.borrow_mut().remove(&key);
            match removed {
                Some(v) => v,
                None => {
                    e.error(format!("E716: Key not present in Dictionary: \"{key}\""));
                    int(0)
                }
            }
        }
        Value::List(l) => {
            if list_locked(e, l, "remove() argument") {
                return int(0);
            }
            let Some(idx) = e.nr_chk(&a[1]) else {
                return int(0);
            };
            let len = l.borrow().len();
            let Some(item) = list_find(len, idx) else {
                e.error(format!("E684: List index out of range: {idx}"));
                return int(0);
            };
            let Some(end) = a.get(2) else {
                let v = l.borrow_mut().remove(item);
                e.list_changed(l, item, 1, false);
                return v;
            };
            let Some(end) = e.nr_chk(end) else {
                return int(0);
            };
            let Some(item2) = list_find(len, end) else {
                e.error(format!("E684: List index out of range: {end}"));
                return int(0);
            };
            if item2 < item {
                e.error("E16: Invalid range");
                return int(0);
            }
            let removed: Vec<Value> = l.borrow_mut().drain(item..=item2);
            e.list_changed(l, item, removed.len(), false);
            Value::list(removed)
        }
        Value::Blob(b) => {
            if !b.borrow().null && blob_locked(e, b, "remove() argument") {
                return int(0);
            }
            let Some(mut idx) = e.nr_chk(&a[1]) else {
                return int(0);
            };
            let len = b.borrow().bytes.len() as i64;
            if idx < 0 {
                idx += len;
            }
            if idx < 0 || idx >= len {
                e.error(format!("E979: Blob index out of range: {idx}"));
                return int(0);
            }
            let Some(end) = a.get(2) else {
                return int(i64::from(b.borrow_mut().bytes.remove(idx as usize)));
            };
            let Some(mut end) = e.nr_chk(end) else {
                return int(0);
            };
            if end < 0 {
                end += len;
            }
            if end >= len || idx > end {
                e.error(format!("E979: Blob index out of range: {end}"));
                return int(0);
            }
            Value::blob(
                b.borrow_mut()
                    .bytes
                    .drain(idx as usize..=end as usize)
                    .collect(),
            )
        }
        _ => {
            e.error("E896: Argument of remove() must be a List, Dictionary or Blob");
            int(0)
        }
    }
}

/// `extend()` and `extendnew()` (`is_new`: the first argument is copied and the copy extended).
fn extend_common(e: &mut Editor, a: &[Value], is_new: bool) -> Value {
    let what = if is_new {
        "extendnew() argument"
    } else {
        "extend() argument"
    };
    // `tv_list_copy`/`tv_dict_copy`: a shallow copy, its items unlocked.
    let first = if is_new
        && matches!(
            (&a[0], &a[1]),
            (Value::List(_), Value::List(_)) | (Value::Dict(_), Value::Dict(_))
        ) {
        var_item_copy(&a[0], false, &mut Memo::new(false), 0).unwrap_or_else(|| null_of(&a[0]))
    } else {
        a[0].clone()
    };
    match (&first, &a[1]) {
        (Value::List(l1), Value::List(l2)) => {
            if !is_new && list_locked(e, l1, what) {
                return int(0);
            }
            let len = l1.borrow().len();
            let mut at = len;
            if let Some(b) = a.get(2) {
                let Some(n) = e.nr_chk(b) else { return int(0) };
                at = if n == len as i64 {
                    len
                } else {
                    match list_find(len, n) {
                        Some(k) => k,
                        None => {
                            e.error(format!("E684: List index out of range: {n}"));
                            return int(0);
                        }
                    }
                };
            }
            let add = l2.borrow().to_vec();
            let n = add.len();
            l1.borrow_mut().splice(at..at, add);
            e.list_changed(l1, at, n, true);
            first.clone()
        }
        (Value::Dict(d1), Value::Dict(d2)) => {
            if !is_new && dict_locked(e, d1, what) {
                return int(0);
            }
            let mut action = "force".to_string();
            if let Some(act) = a.get(2) {
                let Some(s) = e.str_chk(act) else {
                    return int(0);
                };
                if !matches!(s.as_str(), "keep" | "force" | "error") {
                    e.error(format!("E475: Invalid argument: {s}"));
                    return int(0);
                }
                action = s;
            }
            let add: Vec<(RcStr, Value)> = d2
                .borrow()
                .iter()
                .map(|(k, v)| (k.clone(), v.clone()))
                .collect();
            for (k, v) in add {
                let exists = d1.borrow().contains_key(&k);
                if !exists || action == "force" {
                    // An item that is replaced must be unlocked and writable.
                    let old = d1.borrow().map.get(&k).map(|i| (i.lock, i.flags));
                    if let Some((lock, flags)) = old
                        && let Some(m) = value_check_lock(lock, Some(what))
                            .or_else(|| var_check_ro(flags, what, e.scripts.sandbox > 0))
                    {
                        e.error(m);
                        break;
                    }
                    d1.borrow_mut().insert(k, v);
                } else if action == "error" {
                    e.error(format!("E737: Key already exists: {k}"));
                    break;
                }
            }
            first.clone()
        }
        _ => {
            e.error(format!(
                "E712: Argument of {} must be a List or Dictionary",
                if is_new { "extendnew()" } else { "extend()" }
            ));
            int(0)
        }
    }
}

/// `flatten_common`: `flatten()`, and `flattennew()` (`make_copy`), which flattens a shallow copy.
fn flatten_common(e: &mut Editor, a: &[Value], make_copy: bool) -> Value {
    let Value::List(l) = &a[0] else {
        e.error("E686: Argument of flatten() must be a List");
        return int(0);
    };
    let mut maxdepth = 999_999;
    if let Some(m) = a.get(1) {
        let Some(n) = e.nr_chk(m) else { return int(0) };
        if n < 0 {
            e.error("E900: maxdepth must be non-negative number");
            return int(0);
        }
        maxdepth = n;
    }
    if make_copy {
        let copy =
            var_item_copy(&a[0], false, &mut Memo::new(false), 0).unwrap_or_else(|| null_of(&a[0]));
        if let Value::List(c) = &copy {
            let len = c.borrow().len();
            flatten(e, c, 0, len, maxdepth);
        }
        return copy;
    }
    if list_locked(e, l, "flatten() argument") {
        // `rettv` is left alone (`VAR_UNKNOWN`), echoed as 0.
        return int(0);
    }
    let len = l.borrow().len();
    flatten(e, l, 0, len, maxdepth);
    a[0].clone()
}

/// `tv_list_flatten`: from item `first`, at most `maxitems` items, `maxdepth` levels. A List that holds itself goes
/// on until the depth is used up.
fn flatten(e: &mut Editor, l: &super::value::List, first: usize, maxitems: usize, maxdepth: i64) {
    if maxdepth == 0 {
        return;
    }
    let (mut at, mut done) = (first, 0);
    while at < l.borrow().len() && done < maxitems {
        let item = l.borrow()[at].clone();
        let mut next = at + 1;
        if let Value::List(inner) = &item {
            // The item leaves the list first, then what it held goes in its place: a List that holds
            // itself finds itself without that item.
            l.borrow_mut().remove(at);
            e.list_changed(l, at, 1, false);
            let add = inner.borrow().to_vec();
            let n = add.len();
            l.borrow_mut().splice(at..at, add);
            if n > 0 {
                e.list_changed(l, at, n, true);
            }
            if maxdepth > 0 {
                // The items taken in are the next ones to look at, for one level less.
                let before = l.borrow().len();
                flatten(e, l, at, n, maxdepth - 1);
                next = at + n + (l.borrow().len() - before);
            } else {
                next = at + n;
            }
        }
        done += 1;
        at = next;
    }
}

fn f_count(e: &mut Editor, a: &[Value]) -> Value {
    let mut ic = false;
    if let Some(i) = a.get(2) {
        match e.nr_chk(i) {
            Some(n) => ic = n != 0,
            None => return int(0),
        }
    }
    match &a[0] {
        Value::Str(h) => {
            let needle = e.str_chk(&a[1]).unwrap_or_default();
            int(count_string(h, &needle, ic))
        }
        Value::List(l) => {
            let mut idx = 0;
            if let Some(i) = a.get(3) {
                match e.nr_chk(i) {
                    Some(n) => idx = n,
                    None => return int(0),
                }
            }
            let items = l.borrow().to_vec();
            if items.is_empty() {
                return int(0);
            }
            let Some(from) = list_find(items.len(), idx) else {
                e.error(format!("E684: List index out of range: {idx}"));
                return int(0);
            };
            let mut n = 0;
            for x in &items[from..] {
                if e.tv_equal(x, &a[1], ic) {
                    n += 1;
                }
            }
            int(n)
        }
        Value::Dict(d) => {
            if a.len() > 3 {
                e.error("E474: Invalid argument");
                return int(0);
            }
            let vals: Vec<Value> = d.borrow().values().cloned().collect();
            let mut n = 0;
            for x in &vals {
                if e.tv_equal(x, &a[1], ic) {
                    n += 1;
                }
            }
            int(n)
        }
        _ => {
            e.error("E706: Argument of count() must be a List, String or Dictionary");
            int(0)
        }
    }
}

fn count_string(h: &str, needle: &str, ic: bool) -> i64 {
    if needle.is_empty() {
        return 0;
    }
    if !ic {
        return h.matches(needle).count() as i64;
    }
    let (h, n): (Vec<char>, Vec<char>) = (
        h.chars().flat_map(char::to_lowercase).collect(),
        needle.chars().flat_map(char::to_lowercase).collect(),
    );
    let (mut i, mut c) = (0, 0);
    while i < h.len() {
        if h[i..].starts_with(&n) {
            c += 1;
            i += n.len();
        } else {
            i += 1;
        }
    }
    c
}

fn f_repeat(e: &mut Editor, a: &[Value]) -> Value {
    let n = e.nr(&a[1]);
    if let Value::List(l) = &a[0] {
        let items = l.borrow().clone();
        let mut out = Vec::new();
        for _ in 0..n.max(0) {
            out.extend(items.iter().cloned());
        }
        return Value::list(out);
    }
    if let Value::Blob(b) = &a[0] {
        let src = b.borrow();
        // shortcut: a length that overflows an `int` gives an empty Blob (Neovim writes out of bounds), when it matters.
        let len = i32::try_from((src.bytes.len() as i64).wrapping_mul(n.max(0))).unwrap_or(0);
        if src.null || n <= 0 || len <= 0 {
            return Value::blob(Vec::new());
        }
        return Value::blob(src.bytes.repeat(n as usize));
    }
    // `n <= 0` returns before the argument is read as a String.
    if n <= 0 {
        return Value::Str(String::new().into());
    }
    let p = e.tv_str(&a[0]);
    if p.is_empty() {
        return Value::Str(String::new().into());
    }
    // An overflow of the length gives an empty string.
    match p.len().checked_mul(n as usize) {
        Some(_) => Value::Str(p.repeat(n as usize).into()),
        None => Value::Str(String::new().into()),
    }
}

/// `screenchar_adjust` and the bounds check of `f_screenchar`...: the cell of the grid the last frame drew (1-based arguments). rim has
/// no floating grids, so the default grid is the one at every position.
fn screen_cell(e: &mut Editor, a: &[Value]) -> Option<(String, u32)> {
    let row = i64::from(e.nr(&a[0]) as i32) - 1;
    let col = i64::from(e.nr(&a[1]) as i32) - 1;
    e.shown.cell(row, col)
}

/// `f_screenchars`: the chars of a cell, `[0]` for the right half of a wide char.
fn f_screenchars(e: &mut Editor, a: &[Value]) -> Value {
    let Some((s, _)) = screen_cell(e, a) else {
        return Value::list(Vec::new());
    };
    let mut chars: Vec<Value> = s.chars().map(|c| int(c as i64)).collect();
    if chars.is_empty() {
        chars.push(int(0));
    }
    Value::list(chars)
}

fn f_reverse(e: &mut Editor, a: &[Value]) -> Value {
    match &a[0] {
        Value::Str(s) => Value::Str(
            graphemes::iter(s)
                .collect::<Vec<_>>()
                .into_iter()
                .rev()
                .collect::<RcString>()
                .into(),
        ),
        Value::List(l) => {
            if list_locked(e, l, "reverse() argument") {
                return int(0);
            }
            l.borrow_mut().reverse();
            // The links of the items are swapped: the next one of a `:for` stays the same item.
            let len = l.borrow().len();
            let perm: Vec<usize> = (0..len).rev().collect();
            e.list_permuted(l, &perm);
            a[0].clone()
        }
        Value::Blob(b) => {
            b.borrow_mut().bytes.reverse();
            a[0].clone()
        }
        _ => {
            e.error("E1252: String, List or Blob required for argument 1");
            int(0)
        }
    }
}

fn f_join(e: &mut Editor, a: &[Value]) -> Value {
    let Value::List(l) = &a[0] else {
        e.error("E714: List required");
        return int(0);
    };
    let sep = match a.get(1) {
        None => Some(" ".to_string()),
        Some(s) => e.str_chk(s),
    };
    let Some(sep) = sep else {
        return Value::Str(String::new().into());
    };
    let items = l.borrow().clone();
    // A List that holds itself is written as `[...@0]`, as `:echo` does.
    Value::Str(
        items
            .iter()
            .map(Value::echo)
            .collect::<Vec<_>>()
            .join(&sep)
            .into(),
    )
}

fn f_string(e: &mut Editor, a: &[Value]) -> Value {
    let (s, recursed) = a[0].encode(Enc::String);
    if recursed {
        e.error("E724: unable to correctly dump variable with self-referencing container");
    }
    Value::Str(s.into())
}

// ---- sort() and uniq() ---------------------------------------------------------------------------

#[derive(Default)]
struct SortInfo {
    ic: bool,
    /// `l`: `strcoll()`.
    lc: bool,
    numeric: bool,
    numbers: bool,
    float: bool,
    func: Option<String>,
    /// A Funcref or partial to compare with (`item_compare_partial`, or a Funcref's name).
    callback: Option<Value>,
    /// `self` for the function (`item_compare_selfdict`).
    selfdict: Option<super::value::Dict>,
    failed: bool,
}

fn parse_sort_uniq_args(e: &mut Editor, a: &[Value], info: &mut SortInfo) -> bool {
    let Some(arg) = a.get(1) else { return true };
    if matches!(arg, Value::Func(_) | Value::Partial(_)) {
        info.callback = Some(arg.clone());
        return parse_sort_dict(e, a, info);
    }
    let Some(nr) = e.nr_chk(arg) else {
        return false;
    };
    let mut func: Option<String> = None;
    if nr == 1 {
        info.ic = true;
    } else if !matches!(arg, Value::Int(_)) {
        func = Some(e.tv_str(arg));
    } else if nr != 0 {
        e.error("E474: Invalid argument");
        return false;
    }
    if let Some(f) = &func {
        match f.as_str() {
            "" => func = None,
            "n" => (func, info.numeric) = (None, true),
            "N" => (func, info.numbers) = (None, true),
            "f" => (func, info.float) = (None, true),
            "i" => (func, info.ic) = (None, true),
            "l" => (func, info.lc) = (None, true),
            _ => {}
        }
    }
    info.func = func;
    parse_sort_dict(e, a, info)
}

/// The Dictionary that is `self` for the compare function.
fn parse_sort_dict(e: &mut Editor, a: &[Value], info: &mut SortInfo) -> bool {
    if let Some(d) = a.get(2) {
        if !e.check_arg(matches!(d, Value::Dict(_)), "E1206: Dictionary", 2) {
            return false;
        }
        if let Value::Dict(dd) = d {
            info.selfdict = Some(dd.clone());
        }
    }
    true
}

/// `strtod` of the start of `s`.
fn strtod(s: &str) -> f64 {
    let t = s.trim_start();
    for i in (0..=t.len()).rev() {
        if t.is_char_boundary(i)
            && let Ok(f) = t[..i].parse::<f64>()
        {
            return f;
        }
    }
    0.0
}

/// `v1 == v2 ? 0 : v1 > v2 ? 1 : -1` of `item_compare` (a NaN is less).
fn c_cmp(x: f64, y: f64) -> Ordering {
    if x == y {
        Ordering::Equal
    } else if x > y {
        Ordering::Greater
    } else {
        Ordering::Less
    }
}

/// `sort_compute_keys`: the key of each item for the builtin numeric modes, converted once (so an item that is not a
/// number gives its error once). `N` keys are numbers, `f` and `n` keys floats.
fn sort_compute_keys(e: &mut Editor, info: &SortInfo, items: &[Value]) -> (Vec<i64>, Vec<f64>) {
    if info.numbers {
        return (items.iter().map(|v| e.nr(v)).collect(), Vec::new());
    }
    if info.float {
        return (
            Vec::new(),
            items.iter().map(|v| e.tv_get_float(v)).collect(),
        );
    }
    let keys = items
        .iter()
        .map(|v| match v {
            // A string is compared as a single quote in numeric mode, which `strtod()` reads as 0.
            Value::Str(_) => 0.0,
            v => {
                let (t, recursed) = v.encode(Enc::String);
                if recursed {
                    e.error(
                        "E724: unable to correctly dump variable with self-referencing container",
                    );
                }
                strtod(&t)
            }
        })
        .collect();
    (Vec::new(), keys)
}

fn item_compare(e: &mut Editor, info: &mut SortInfo, a: &Value, b: &Value) -> Ordering {
    if info.callback.is_some() || info.func.is_some() {
        // `item_compare2`: a function called on both; its result is the order.
        if info.failed {
            return Ordering::Equal;
        }
        let result = match (&info.callback, &info.func) {
            (Some(cb), _) => e.call_value(
                &cb.clone(),
                vec![a.clone(), b.clone()],
                info.selfdict.clone(),
            ),
            (None, Some(f)) => e.call_named(
                &f.clone(),
                vec![a.clone(), b.clone()],
                info.selfdict.clone(),
            ),
            (None, None) => unreachable!("a compare function"),
        };
        return match result {
            Ok(r) => match e.nr_chk(&r) {
                Some(n) => n.cmp(&0),
                None => {
                    info.failed = true;
                    // `ITEM_COMPARE_FAIL` is 999.
                    Ordering::Greater
                }
            },
            Err(m) => {
                e.error(m);
                info.failed = true;
                Ordering::Greater
            }
        };
    }
    if info.numbers {
        return e.nr(a).cmp(&e.nr(b));
    }
    if info.float {
        let (x, y) = (e.tv_get_float(a), e.tv_get_float(b));
        return c_cmp(x, y);
    }
    // A string is compared as it is, anything else as `string()` (which gives E724 for a container that holds
    // itself); against a non-string (or in numeric mode) a string is a quote.
    let mut recursed = false;
    let mut one = |v: &Value, other: &Value, numeric: bool| match v {
        Value::Str(s) => {
            if !matches!(other, Value::Str(_)) || numeric {
                "'".to_string()
            } else {
                s.to_string()
            }
        }
        v => {
            let (t, r) = v.encode(Enc::String);
            recursed |= r;
            t
        }
    };
    let (p1, p2) = (one(a, b, info.numeric), one(b, a, info.numeric));
    if recursed {
        e.error("E724: unable to correctly dump variable with self-referencing container");
    }
    if info.numeric {
        return c_cmp(strtod(&p1), strtod(&p2));
    }
    if info.lc {
        return super::super::collate::strcoll(&p1, &p2);
    }
    if info.ic {
        let low = |s: &str| {
            s.bytes()
                .map(|c| c.to_ascii_lowercase())
                .collect::<Vec<u8>>()
        };
        return low(&p1).cmp(&low(&p2));
    }
    p1.as_bytes().cmp(p2.as_bytes())
}

/// The `qsort` of macOS's C library (FreeBSD's, with the insertion-sort shortcut that gives up after `1 + n / 4`
/// swaps), which Neovim's `sort()` calls. Ported so that a comparison that fails reports as often as Neovim's does;
/// checked against the comparison sequences Neovim made for 230 lists of 2 to 200 items. `a` holds item indexes and
/// `cmp` gets two of them.
// shortcut: this is macOS's algorithm; glibc (Linux) sorts with a merge sort and compares in another order
pub(in crate::editor) fn bsd_qsort(a: &mut [usize], cmp: &mut dyn FnMut(usize, usize) -> Ordering) {
    fn insertion(
        a: &mut [usize],
        lo: usize,
        n: usize,
        cmp: &mut dyn FnMut(usize, usize) -> Ordering,
        limit: Option<usize>,
    ) -> bool {
        let mut swaps = 0;
        for pm in lo + 1..lo + n {
            let mut pl = pm;
            while pl > lo && cmp(a[pl - 1], a[pl]) == Ordering::Greater {
                a.swap(pl, pl - 1);
                pl -= 1;
                swaps += 1;
                if limit.is_some_and(|r| swaps > r) {
                    return false;
                }
            }
        }
        true
    }
    fn med3(
        a: &[usize],
        x: usize,
        y: usize,
        z: usize,
        cmp: &mut dyn FnMut(usize, usize) -> Ordering,
    ) -> usize {
        if cmp(a[x], a[y]) == Ordering::Less {
            if cmp(a[y], a[z]) == Ordering::Less {
                y
            } else if cmp(a[x], a[z]) == Ordering::Less {
                z
            } else {
                x
            }
        } else if cmp(a[y], a[z]) == Ordering::Greater {
            y
        } else if cmp(a[x], a[z]) == Ordering::Less {
            x
        } else {
            z
        }
    }
    fn vecswap(a: &mut [usize], i: usize, j: usize, n: usize) {
        for k in 0..n {
            a.swap(i + k, j + k);
        }
    }
    fn sort(
        a: &mut [usize],
        mut lo: usize,
        mut n: usize,
        cmp: &mut dyn FnMut(usize, usize) -> Ordering,
    ) {
        loop {
            if n <= 7 {
                insertion(a, lo, n, cmp, None);
                return;
            }
            let mut pm = lo + n / 2;
            if n > 7 {
                let (mut pl, mut pn) = (lo, lo + n - 1);
                if n > 40 {
                    let d = n / 8;
                    pl = med3(a, pl, pl + d, pl + 2 * d, cmp);
                    pm = med3(a, pm - d, pm, pm + d, cmp);
                    pn = med3(a, pn - 2 * d, pn - d, pn, cmp);
                }
                pm = med3(a, pl, pm, pn, cmp);
            }
            a.swap(lo, pm);
            let (mut pa, mut pb, mut pc, mut pd) = (lo + 1, lo + 1, lo + n - 1, lo + n - 1);
            let mut swapped = false;
            loop {
                while pb <= pc {
                    let r = cmp(a[pb], a[lo]);
                    if r == Ordering::Greater {
                        break;
                    }
                    if r == Ordering::Equal {
                        swapped = true;
                        a.swap(pa, pb);
                        pa += 1;
                    }
                    pb += 1;
                }
                while pb <= pc {
                    let r = cmp(a[pc], a[lo]);
                    if r == Ordering::Less {
                        break;
                    }
                    if r == Ordering::Equal {
                        swapped = true;
                        a.swap(pc, pd);
                        pd -= 1;
                    }
                    pc -= 1;
                }
                if pb > pc {
                    break;
                }
                a.swap(pb, pc);
                swapped = true;
                pb += 1;
                pc -= 1;
            }
            let pn = lo + n;
            let d1 = (pa - lo).min(pb - pa);
            vecswap(a, lo, pb - d1, d1);
            let d1 = (pd - pc).min(pn - pd - 1);
            vecswap(a, pb, pn - d1, d1);
            let (d1, d2) = (pb - pa, pd - pc);
            // Nothing moved: the list may be sorted already, try an insertion sort that gives up after a few swaps.
            if !swapped && insertion(a, lo, n, cmp, Some(1 + n / 4)) {
                return;
            }
            if d1 <= d2 {
                if d1 > 1 {
                    sort(a, lo, d1, cmp);
                }
                if d2 > 1 {
                    lo = pn - d2;
                    n = d2;
                    continue;
                }
            } else {
                if d2 > 1 {
                    sort(a, pn - d2, d2, cmp);
                }
                if d1 > 1 {
                    n = d1;
                    continue;
                }
            }
            return;
        }
    }
    let n = a.len();
    sort(a, 0, n, cmp);
}

fn do_sort_uniq(e: &mut Editor, a: &[Value], sort: bool) -> Value {
    let name = if sort { "sort()" } else { "uniq()" };
    let Value::List(l) = &a[0] else {
        e.error(format!("E686: Argument of {name} must be a List"));
        return int(0);
    };
    if list_locked(
        e,
        l,
        if sort {
            "sort() argument"
        } else {
            "uniq() argument"
        },
    ) {
        return int(0);
    }
    if l.borrow().len() <= 1 {
        return a[0].clone();
    }
    let mut info = SortInfo::default();
    if !parse_sort_uniq_args(e, a, &mut info) {
        return a[0].clone();
    }
    // `VAR_FIXED` while it sorts (9.2.1336): a compare function cannot change the List.
    let prev_lock = std::mem::replace(&mut l.borrow_mut().lock, Lock::Fixed);
    sort_uniq_items(e, l, &mut info, sort);
    l.borrow_mut().lock = prev_lock;
    a[0].clone()
}

fn sort_uniq_items(e: &mut Editor, l: &List, info: &mut SortInfo, sort: bool) {
    // The items move with their locks, as Neovim relinks the listitems.
    let all = l.borrow().items.clone();
    let items: Vec<Value> = all.iter().map(|i| i.tv.clone()).collect();
    if sort {
        let mut idx: Vec<usize> = (0..items.len()).collect();
        // Neovim sorts with the C library's `qsort`; the order of its comparisons decides how many messages a failing
        // comparison gives, so the one of macOS is ported (`bsd_qsort`).
        let keyed = info.func.is_none()
            && info.callback.is_none()
            && (info.numbers || info.float || info.numeric);
        let (inum, fnum) = if keyed {
            sort_compute_keys(e, info, &items)
        } else {
            (Vec::new(), Vec::new())
        };
        bsd_qsort(&mut idx, &mut |x, y| {
            let r = if !keyed {
                item_compare(e, info, &items[x], &items[y])
            } else if info.numbers {
                inum[x].cmp(&inum[y])
            } else {
                c_cmp(fnum[x], fnum[y])
            };
            // `item_compare` makes the sort stable: equal items are put in the order they had (not after a failure,
            // `item_compare2` returns 0 at once then).
            if r == Ordering::Equal && !info.failed {
                x.cmp(&y)
            } else {
                r
            }
        });
        if info.failed {
            e.error("E702: Sort compare function failed");
        } else {
            l.borrow_mut().items = idx.iter().map(|&i| all[i].clone()).collect();
            // The items are linked again in the new order: a `:for` that has one next goes on from there.
            let mut perm = vec![0; idx.len()];
            for (new, &old) in idx.iter().enumerate() {
                perm[old] = new;
            }
            e.list_permuted(l, &perm);
        }
    } else {
        // `do_uniq`: an item equal to the one before it goes, one by one; a failure ends it with the rest left as it was.
        let mut out: Vec<Item> = vec![all[0].clone()];
        let mut removed = Vec::new();
        let mut done = items.len();
        for (i, x) in items.iter().enumerate().skip(1) {
            let prev = out.last().expect("one item").tv.clone();
            // A failed call counts as different (`ITEM_COMPARE_FAIL`): the item stays.
            let same = item_compare(e, info, &prev, x) == Ordering::Equal && !info.failed;
            if !same {
                out.push(all[i].clone());
            } else {
                removed.push(i);
            }
            if info.failed {
                e.error("E882: Uniq compare function failed");
                done = i + 1;
                break;
            }
        }
        out.extend(all[done..].iter().cloned());
        l.borrow_mut().items = out;
        for (n, r) in removed.into_iter().enumerate() {
            e.list_changed(l, r - n, 1, false);
        }
    }
}

// ---- strings -------------------------------------------------------------------------------------

fn f_escape(e: &mut Editor, a: &[Value]) -> Value {
    let (s, chars) = (e.tv_str(&a[0]), e.tv_str(&a[1]));
    let mut out = RcString::with_capacity(s.len());
    for c in s.chars() {
        // Only a single-byte char is escaped (`vim_strsave_escaped` copies a multibyte one as it is).
        if c.len_utf8() == 1 && chars.contains(c) {
            out.push('\\');
        }
        out.push(c);
    }
    Value::Str(out.into())
}

fn f_fnameescape(e: &mut Editor, a: &[Value]) -> Value {
    let s = e.tv_str(&a[0]);
    Value::Str(e.fname_escape(&s).into())
}

fn f_shellescape(e: &mut Editor, a: &[Value]) -> Value {
    let s = e.tv_str(&a[0]);
    // `non_zero_arg`: a number that is not 0, or a string that is not empty.
    let special = a.get(1).is_some_and(|v| match v {
        Value::Int(n) => *n != 0,
        Value::Bool(b) => *b,
        Value::Str(s) => !s.is_empty(),
        _ => false,
    });
    Value::Str(e.shell_escape(&s, special, special).into())
}

fn strcase_save(s: &str, upper: bool) -> String {
    let f = if upper {
        super::fuzzy::toupper
    } else {
        super::fuzzy::tolower
    };
    s.chars().map(f).collect()
}

fn strchar_common(e: &mut Editor, v: &Value, skipcc: bool) -> Value {
    let s = e.tv_str(v);
    int(if skipcc {
        graphemes::iter(&s).count()
    } else {
        s.chars().count()
    } as i64)
}

fn f_strchars(e: &mut Editor, a: &[Value]) -> Value {
    let mut skipcc = false;
    if let Some(b) = a.get(1) {
        let Some(n) = e.nr_chk(b) else { return int(0) };
        if !(0..=1).contains(&n) {
            // `semsg("%d", varnumber_T)` prints the low 32 bits.
            e.error(format!("E1023: Using a Number as a Bool: {}", n as i32));
            return int(0);
        }
        skipcc = n != 0;
    }
    strchar_common(e, &a[0], skipcc)
}

/// `strstr` on bytes: a needle that is valid UTF-8 cannot start inside a char.
fn find_bytes(h: &[u8], n: &[u8], from: usize) -> Option<usize> {
    if from > h.len() {
        return None;
    }
    if n.is_empty() {
        return Some(from);
    }
    h[from..]
        .windows(n.len())
        .position(|w| w == n)
        .map(|i| i + from)
}

fn f_stridx(e: &mut Editor, a: &[Value]) -> Value {
    let needle = e.str_chk(&a[1]);
    let hay = e.str_chk(&a[0]);
    let (Some(needle), Some(hay)) = (needle, hay) else {
        return int(-1);
    };
    let mut from = 0usize;
    if let Some(s) = a.get(2) {
        let Some(start) = e.nr_chk(s) else {
            return int(-1);
        };
        if start >= hay.len() as i64 {
            return int(-1);
        }
        if start >= 0 {
            from = start as usize;
        }
    }
    find_bytes(hay.as_bytes(), needle.as_bytes(), from).map_or(int(-1), |i| int(i as i64))
}

fn f_strridx(e: &mut Editor, a: &[Value]) -> Value {
    let needle = e.str_chk(&a[1]);
    let hay = e.str_chk(&a[0]);
    let (Some(needle), Some(hay)) = (needle, hay) else {
        return int(-1);
    };
    let end_idx = match a.get(2) {
        Some(v) => {
            // `tv_get_number_chk(.., NULL)`: -1 after an error, which can never match.
            let n = e.nr_chk(v).unwrap_or(-1);
            if n < 0 {
                return int(-1);
            }
            n as usize
        }
        None => hay.len(),
    };
    let (h, n) = (hay.as_bytes(), needle.as_bytes());
    if n.is_empty() {
        // An empty string matches past the end.
        return int(end_idx as i64);
    }
    let mut last = None;
    let mut rest = 0;
    while rest < h.len() {
        let Some(at) = find_bytes(h, n, rest) else {
            break;
        };
        if at > end_idx {
            break;
        }
        last = Some(at);
        rest = at + 1;
    }
    last.map_or(int(-1), |i| int(i as i64))
}

fn f_strpart(e: &mut Editor, a: &[Value]) -> Value {
    let p = e.tv_str(&a[0]);
    let slen = p.len() as i64;
    let first = e.nr_chk(&a[1]);
    let mut n = first.unwrap_or(0);
    let mut len = if first.is_none() {
        0
    } else if let Some(l) = a.get(2) {
        e.nr(l)
    } else {
        // C's `varnumber_T` arithmetic wraps here (`n` can be the smallest number).
        slen.wrapping_sub(n)
    };
    // Only the overlap of the part asked for and the string is returned.
    if n < 0 {
        len = len.wrapping_add(n);
        n = 0;
    } else if n > slen {
        n = slen;
    }
    if len < 0 {
        len = 0;
    } else if n.wrapping_add(len) > slen {
        len = slen - n;
    }
    if a.len() > 3 {
        // The length is in characters.
        let mut off = n as usize;
        while off < p.len() && len > 0 {
            off += p
                .get(off..)
                .and_then(|s| s.chars().next())
                .map_or(1, char::len_utf8);
            len -= 1;
        }
        len = off as i64 - n;
    }
    let (from, to) = (n as usize, (n.saturating_add(len) as usize).min(p.len()));
    Value::Str(RcStr::from_utf8_lossy(&p.as_bytes()[from..to]))
}

fn f_tr(e: &mut Editor, a: &[Value]) -> Value {
    let in_str = e.tv_str(&a[0]);
    let (from, to) = (e.str_chk(&a[1]), e.str_chk(&a[2]));
    let (Some(from), Some(to)) = (from, to) else {
        return Value::Str(String::new().into());
    };
    let (fc, tc): (Vec<char>, Vec<char>) = (from.chars().collect(), to.chars().collect());
    // `from` and `to` must hold the same number of chars; that is checked once, at the first char that is not in
    // `from`, and a char found in a part of `from` that `to` lacks is an error at once.
    let mut out = RcString::new();
    let mut first = true;
    for c in in_str.chars() {
        let mut cp = c;
        if let Some(idx) = fc.iter().position(|&x| x == c) {
            match tc.get(idx) {
                Some(&t) => cp = t,
                None => {
                    e.error(format!("E475: Invalid argument: {from}"));
                    return Value::Str(String::new().into());
                }
            }
        } else if first {
            first = false;
            if fc.len() != tc.len() {
                e.error(format!("E475: Invalid argument: {from}"));
                return Value::Str(String::new().into());
            }
        }
        out.push(cp);
    }
    Value::Str(out.into())
}

fn f_trim(e: &mut Editor, a: &[Value]) -> Value {
    let Some(head) = e.str_chk(&a[0]) else {
        return Value::Str(String::new().into());
    };
    let mut mask: Option<String> = None;
    let mut dir = 0;
    if let Some(m) = a.get(1) {
        if !e.check_arg(matches!(m, Value::Str(_)), "E1174: String", 1) {
            return Value::Str(String::new().into());
        }
        let mk = e.tv_str(m);
        mask = (!mk.is_empty()).then_some(mk);
        if let Some(d) = a.get(2) {
            let Some(n) = e.nr_chk(d) else {
                return Value::Str(String::new().into());
            };
            if !(0..=2).contains(&n) {
                let s = e.tv_str(d);
                e.error(format!("E475: Invalid argument: {s}"));
                return Value::Str(String::new().into());
            }
            dir = n;
        }
    }
    let strip = |c: char| match &mask {
        None => c <= ' ' || c == '\u{a0}',
        Some(m) => m.contains(c),
    };
    let mut s = head.as_str();
    if dir == 0 || dir == 1 {
        s = s.trim_start_matches(strip);
    }
    if dir == 0 || dir == 2 {
        s = s.trim_end_matches(strip);
    }
    Value::Str(s.into())
}

fn f_split(e: &mut Editor, a: &[Value]) -> Value {
    let mut keepempty = false;
    let mut typeerr = false;
    let text = e.tv_str(&a[0]);
    let mut pat: Option<String> = None;
    if let Some(p) = a.get(1) {
        pat = e.str_chk(p);
        if pat.is_none() {
            typeerr = true;
        }
        if let Some(k) = a.get(2) {
            match e.nr_chk(k) {
                Some(n) => keepempty = n != 0,
                None => typeerr = true,
            }
        }
    }
    let pat = match pat {
        Some(p) if !p.is_empty() => p,
        // The default pattern is every run of chars up to a blank.
        _ => "[\\x01- ]+".to_string(),
    };
    let mut out: Vec<Value> = Vec::new();
    if typeerr {
        return Value::list(out);
    }
    let re = match Regex::new(&crate::editor::search::vim_classes(
        &pat,
        false,
        false,
        &e.buf.opts,
    )) {
        Ok(r) => r,
        Err(_) => {
            e.error(crate::editor::search::bad_pattern(&pat, &e.buf.opts));
            return Value::list(out);
        }
    };
    let t = Text::from(text.as_str());
    let (mut pos, mut col) = (0usize, 0usize);
    while pos < text.len() || keepempty {
        let m = if pos >= text.len() {
            None
        } else {
            t.find_from(&re, pos + col)
        };
        let end = m.as_ref().map_or(text.len(), |m| m.start);
        if keepempty
            || end > pos
            || (!out.is_empty() && pos < text.len() && m.as_ref().is_some_and(|m| end < m.end))
        {
            out.push(Value::Str(text[pos..end].into()));
        }
        let Some(m) = m else { break };
        col = if m.end > pos {
            0
        } else {
            // Don't get stuck at the same match.
            text[m.end..].chars().next().map_or(0, char::len_utf8)
        };
        pos = m.end;
    }
    Value::list(out)
}

/// What `find_some_match` returns.
#[derive(Clone, Copy, PartialEq)]
enum SomeMatch {
    Match,
    End,
    Str,
    List,
    StrPos,
}

/// The value a failing `find_some_match` gives.
fn some_match_none(kind: SomeMatch, list_arg: bool) -> Value {
    match kind {
        SomeMatch::Match | SomeMatch::End => int(-1),
        SomeMatch::Str => Value::Str(String::new().into()),
        SomeMatch::List => Value::list(Vec::new()),
        SomeMatch::StrPos => {
            let mut v = vec![Value::Str(String::new().into())];
            if list_arg {
                v.push(int(-1));
            }
            v.extend([int(-1), int(-1)]);
            Value::list(v)
        }
    }
}

/// `find_some_match`: `match()`, `matchend()`, `matchstr()`, `matchlist()` and `matchstrpos()` of a String or a List.
fn find_some_match(e: &mut Editor, a: &[Value], kind: SomeMatch) -> Value {
    let (list, text): (Option<Vec<Value>>, String) = match &a[0] {
        Value::List(l) => (Some(l.borrow().to_vec()), String::new()),
        v => (None, e.tv_str(v)),
    };
    let none = some_match_none(kind, list.is_some());
    let Some(pat) = e.str_chk(&a[1]) else {
        return none;
    };
    let ic = e.buf.opts.ignorecase;
    let re = match Regex::new(&crate::editor::search::with_case(&pat, ic, &e.buf.opts)) {
        Ok(r) => r,
        Err(_) => {
            e.error(crate::editor::search::bad_pattern(&pat, &e.buf.opts));
            return none;
        }
    };
    let mut nth = 1i64;
    let mut startcol = 0usize;
    let (mut s, mut len) = (text.clone(), text.len() as i64);
    // `str - expr`: where the part that is looked at starts in the String.
    let mut base = 0usize;
    let mut li = 0usize;
    if let Some(sa) = a.get(2) {
        let Some(mut start) = e.nr_chk(sa) else {
            return none;
        };
        if let Some(l) = &list {
            match list_find(l.len(), start) {
                Some(k) => li = k,
                None => return none,
            }
        } else {
            if start < 0 {
                start = 0;
            }
            if start > len {
                return none;
            }
            // With a count the matches before `start` are ignored, else the start of the string is skipped.
            if a.len() > 3 {
                startcol = start as usize;
            } else {
                s = text.get(start as usize..).unwrap_or_default().to_string();
                len -= start;
                base = start as usize;
            }
        }
        if let Some(c) = a.get(3) {
            match e.nr_chk(c) {
                Some(n) => nth = n,
                None => return none,
            }
        }
    }
    loop {
        let cur = if let Some(l) = &list {
            let Some(item) = l.get(li) else { return none };
            s = item.echo();
            len = s.len() as i64;
            item.clone()
        } else {
            Value::None
        };
        let t = Text::from(s.as_str());
        let m = t.find_from(&re, startcol);
        if let Some(m) = &m {
            nth -= 1;
            if nth <= 0 {
                let off = if list.is_some() { 0 } else { base };
                return match kind {
                    SomeMatch::StrPos => {
                        let mut v = vec![Value::Str(s[m.clone()].to_string().into())];
                        if list.is_some() {
                            v.push(int(li as i64));
                        }
                        v.extend([int((m.start + off) as i64), int((m.end + off) as i64)]);
                        Value::list(v)
                    }
                    SomeMatch::List => {
                        // `\0` to `\9`: a group that did not take part is an empty String.
                        let groups = (0..10).map(|i| {
                            Value::Str(
                                t.replacement_at(&re, m.start, &format!("${{{i}}}"))
                                    .map_or_else(String::new, |(_, g)| g)
                                    .into(),
                            )
                        });
                        Value::list(groups.collect())
                    }
                    SomeMatch::Str => match &list {
                        Some(_) => cur,
                        None => Value::Str(s[m.clone()].into()),
                    },
                    SomeMatch::Match | SomeMatch::End => match &list {
                        Some(_) => int(li as i64),
                        None => int(((if kind == SomeMatch::Match {
                            m.start
                        } else {
                            m.end
                        }) + off) as i64),
                    },
                };
            }
        }
        if list.is_none() && m.is_none() {
            return none;
        }
        if list.is_some() {
            li += 1;
        } else if let Some(m) = &m {
            startcol = m.start + s[m.start..].chars().next().map_or(1, char::len_utf8);
            if startcol as i64 > len || startcol <= m.start {
                return none;
            }
        }
    }
}

/// `getchangelist([buf])`: `[changelist, index]`.
fn f_getchangelist(e: &mut Editor, a: &[Value]) -> Value {
    let buf = match a.first() {
        None => Some(e.buf.id),
        Some(v) => {
            // `tv_get_number` gives the message of a wrong type, `tv_get_buf` none.
            e.nr(v);
            e.tv_get_buf(v)
        }
    };
    let Some(id) = buf else {
        return Value::list(Vec::new());
    };
    let Some(b) = e.buffer(id) else {
        return Value::list(Vec::new());
    };
    // The index of the current window is kept for the current buffer only; another one reports the length of its list.
    let idx = if id == e.buf.id {
        b.change_idx
    } else {
        b.changes.len()
    };
    let items: Vec<Value> = b
        .changes
        .iter()
        .map(|m| {
            let mut d = DictMap::new();
            d.insert("lnum".into(), int(m.line as i64 + 1));
            d.insert("col".into(), int(m.col as i64));
            d.insert("coladd".into(), int(0));
            Value::dict(d)
        })
        .collect();
    Value::list(vec![Value::list(items), int(idx as i64)])
}

/// `strdisplaywidth(str [, col])`: the cells `str` takes when it starts at screen column `col`, a Tab up to its stop.
fn f_strdisplaywidth(e: &mut Editor, a: &[Value]) -> Value {
    let s = e.tv_str(&a[0]);
    let col = a.get(1).map_or(0, |v| e.nr(v));
    // `linetabsize_col(col, s) - col`; a negative column is taken as it is by the tab stops.
    let start = col.max(0) as usize;
    let end = graphemes::cells(
        &s,
        0,
        start,
        e.buf.opts.tabs(),
        graphemes::Wrap::NONE,
        usize::MAX,
    )
    .last()
    .map_or(start, |c| c.end());
    int(end as i64 - start as i64)
}

/// `strwidth(str)`: `mb_string2cells`, a Tab and a control char are one cell.
fn f_strwidth(e: &mut Editor, a: &[Value]) -> Value {
    let s = e.tv_str(&a[0]);
    int(graphemes::count_cells(&s) as i64)
}

fn f_matchstr(e: &mut Editor, a: &[Value]) -> Value {
    find_some_match(e, a, SomeMatch::Str)
}

fn f_match(e: &mut Editor, a: &[Value]) -> Value {
    find_some_match(e, a, SomeMatch::Match)
}

fn f_matchend(e: &mut Editor, a: &[Value]) -> Value {
    find_some_match(e, a, SomeMatch::End)
}

fn f_matchlist(e: &mut Editor, a: &[Value]) -> Value {
    find_some_match(e, a, SomeMatch::List)
}

fn f_matchstrpos(e: &mut Editor, a: &[Value]) -> Value {
    find_some_match(e, a, SomeMatch::StrPos)
}

/// `tv_check_str_or_nr`.
pub(super) fn check_str_or_nr(e: &mut Editor, v: &Value) -> bool {
    let msg = match v {
        Value::Int(_) | Value::Str(_) => return true,
        Value::Float(_) => "E805: Expected a Number or a String, Float found",
        Value::Func(_) | Value::Partial(_) => "E703: Expected a Number or a String, Funcref found",
        Value::List(_) => "E745: Expected a Number or a String, List found",
        Value::Dict(_) => "E728: Expected a Number or a String, Dictionary found",
        Value::Blob(_) => "E974: Expected a Number or a String, Blob found",
        Value::Bool(_) => "E5299: Expected a Number or a String, Boolean found",
        Value::None => "E5300: Expected a Number or a String",
    };
    e.error(msg);
    false
}

fn f_bufexists(e: &mut Editor, a: &[Value]) -> Value {
    int(i64::from(e.find_buffer(&a[0]).is_some()))
}

fn f_buflisted(e: &mut Editor, a: &[Value]) -> Value {
    int(i64::from(
        e.find_buffer(&a[0])
            .and_then(|id| e.buffer(id))
            .is_some_and(|b| b.listed),
    ))
}

fn f_bufloaded(e: &mut Editor, a: &[Value]) -> Value {
    int(i64::from(
        e.find_buffer(&a[0])
            .and_then(|id| e.buffer(id))
            .is_some_and(|b| !b.unloaded),
    ))
}

/// `f_bufname`: the name of the buffer as it was given (`b_fname`); none for a buffer without a file.
fn f_bufname(e: &mut Editor, a: &[Value]) -> Value {
    let id = match a.first() {
        None => Some(e.buf.id),
        Some(v) => {
            if !check_str_or_nr(e, v) {
                None
            } else {
                e.tv_get_buf(v)
            }
        }
    };
    let name = id.and_then(|id| e.buffer(id)).and_then(|b| b.path_name());
    Value::Str(name.unwrap_or_default().into())
}

/// `f_bufnr`: the number of the buffer, -1 when there is none; a second argument that is not zero adds it as an unlisted one.
fn f_bufnr(e: &mut Editor, a: &[Value]) -> Value {
    let found = match a.first() {
        None => Some(e.buf.id),
        Some(v) => {
            if !check_str_or_nr(e, v) {
                return int(-1);
            }
            e.tv_get_buf(v)
        }
    };
    if found.is_none()
        && a.len() > 1
        && let (Some(n), Some(name)) = (e.nr_chk(&a[1]), e.str_chk(&a[0]))
        && n != 0
    {
        return int(e.buflist_add(&name) as i64);
    }
    int(found.map_or(-1, |id| id as i64))
}

/// `winlayout()`: `['leaf', id]`, or `['row'|'col', [layouts...]]` for the windows of a tab page.
fn f_winlayout(e: &mut Editor, a: &[Value]) -> Value {
    fn walk(s: &super::super::windows::Split) -> Value {
        use super::super::windows::Split;
        let (kind, kids) = match s {
            Split::Win(id) => return Value::list(vec![Value::Str("leaf".into()), int(*id as i64)]),
            Split::Row(v) => ("row", v),
            Split::Col(v) => ("col", v),
        };
        Value::list(vec![
            Value::Str(kind.into()),
            Value::list(kids.iter().map(|c| walk(&c.node)).collect()),
        ])
    }
    // `f_winlayout`: tab page `n` (0: the current one); none gives `[]`.
    if let Some(v) = a.first() {
        let n = e.nr(v);
        if n != 0 {
            return match usize::try_from(n - 1).ok().filter(|&i| i < e.tabs.len()) {
                Some(i) if i != e.cur_tab => walk(&e.tabs[i].split),
                Some(_) => walk(&e.split),
                None => Value::list(Vec::new()),
            };
        }
    }
    walk(&e.split)
}

/// `get_winnr` for the current tab page.
pub(super) fn f_winnr(e: &mut Editor, a: &[Value]) -> Value {
    let ids = e.win_list();
    // The windows up to `id` that `win_has_winnr` numbers.
    let has: Vec<bool> = ids.iter().map(|&w| e.win_has_winnr(w)).collect();
    let pos = |id: usize| {
        ids.iter()
            .position(|&w| w == id)
            .map_or(0, |i| has[..=i].iter().filter(|&&h| h).count() as i64)
    };
    let Some(v) = a.first() else {
        return int(pos(e.win.id));
    };
    let Some(arg) = e.str_chk(v) else {
        return int(0);
    };
    let twin = match arg.as_str() {
        "$" => *ids.last().expect("a window"),
        "#" => match e.prevwin.filter(|p| ids.contains(p)) {
            Some(p) => p,
            None => return int(0),
        },
        _ => {
            // `strtol`: the count; where no digits were taken the string stays as it is.
            let (n, at) = super::evalvars::strtoimax(&arg, 0);
            let count = i64::from(n.map_or(-1, |n| n as i32)).max(1) as usize;
            let rest = &arg[at..];
            if !matches!(rest, "j" | "k" | "h" | "l") {
                e.error(format!("E15: Invalid expression: \"{arg}\""));
                return int(0);
            }
            e.win_neighbor(e.win.id, rest.chars().next().expect("one letter"), count)
        }
    };
    int(pos(twin))
}

/// `win_getid([win])`: the window id of window number `win`.
fn f_win_getid(e: &mut Editor, a: &[Value]) -> Value {
    let Some(v) = a.first() else {
        return int(e.win.id as i64);
    };
    let nr = e.nr(v) as i32;
    if nr <= 0 {
        return int(0);
    }
    let tp = match a.get(1) {
        Some(t) => match e.nr(t) as i32 {
            n if n >= 1 && n as usize <= e.tab_count() => n as usize - 1,
            _ => return int(-1),
        },
        None => e.cur_tab,
    };
    let ids: Vec<usize> = e
        .tab_win_list(tp)
        .into_iter()
        .filter(|&w| e.win_has_winnr_tp(w, tp))
        .collect();
    int(ids.get(nr as usize - 1).map_or(0, |&id| id as i64))
}

/// `win_gettype([nr])`: `autocmd`, `preview`, `command` (the command-line window), or empty; `unknown` for no such window.
fn f_win_gettype(e: &mut Editor, a: &[Value]) -> Value {
    let id = match a.first() {
        None => e.win.id,
        Some(v) => match find_win_by_nr_or_id(e, v) {
            Some(id) => id,
            None => return Value::Str("unknown".into()),
        },
    };
    let t = if e.aucmd_win == Some(id) {
        "autocmd"
    } else if e.window_by_id(id).is_some_and(|w| w.opts.previewwindow) {
        "preview"
    } else if e.is_float(id) {
        "popup"
    } else if e.cmdwin.as_ref().is_some_and(|c| c.buf == e.win_buf(id)) {
        "command"
    } else if e.win_shows_qf(id) {
        if e.window_by_id(id).is_some_and(|w| w.llist_ref.is_some()) {
            "loclist"
        } else {
            "quickfix"
        }
    } else {
        ""
    };
    Value::Str(t.into())
}

/// `win_gotoid(id)`: 1 when the window was entered.
fn f_win_gotoid(e: &mut Editor, a: &[Value]) -> Value {
    let id = e.nr(&a[0]) as i32;
    if id as usize == e.win.id && id > 0 {
        return int(1);
    }
    let Some(w) = usize::try_from(id).ok() else {
        return int(0);
    };
    match e.tab_of_win(w) {
        Some(tp) if tp == e.cur_tab => {
            e.win_enter(w);
            int(1)
        }
        Some(tp) => {
            // When jumping to another buffer stop Visual mode.
            if matches!(e.mode, crate::editor::Mode::Visual(_)) && e.win_buf(w) != e.buf.id {
                e.end_visual_mode();
            }
            e.goto_tabpage_win(tp, w);
            int(1)
        }
        None => int(0),
    }
}

/// `winbufnr(nr)`: the number of the buffer in the window, -1 when there is none.
fn f_winbufnr(e: &mut Editor, a: &[Value]) -> Value {
    match find_win_by_nr_or_id(e, &a[0]) {
        Some(id) => int(if id == e.win.id {
            e.buf.id as i64
        } else {
            e.windows
                .iter()
                .find(|w| w.id == id)
                .map_or(-1, |w| w.buf as i64)
        }),
        None => int(-1),
    }
}

/// `buf_win_common`: `bufwinnr()` and `bufwinid()`, the first window that shows the buffer.
fn buf_win_common(e: &mut Editor, a: &[Value], get_nr: bool) -> Value {
    if !check_str_or_nr(e, &a[0]) {
        return int(-1);
    }
    let Some(buf) = e.tv_get_buf(&a[0]) else {
        return int(-1);
    };
    let mut winnr = 0;
    for id in e.win_list() {
        winnr += i64::from(e.win_has_winnr(id));
        let shown = if id == e.win.id {
            e.buf.id
        } else {
            e.windows.iter().find(|w| w.id == id).map_or(0, |w| w.buf)
        };
        if shown == buf && (!get_nr || e.win_has_winnr(id)) {
            return int(if get_nr { winnr } else { id as i64 });
        }
    }
    int(-1)
}

/// `expand()`: a string that starts with `%`, `#` or `<` is a special string of the command line (errors are not given), any
/// other one is expanded as a file name (`ExpandOne`): `~`, `$VAR`, wildcards, `{a,b}`, `` `cmd` ``; a name that is not found
/// is kept. With a non-zero second argument 'wildignore' and 'suffixes' do nothing.
fn f_expand(e: &mut Editor, a: &[Value]) -> Value {
    let (mut list, mut error) = (false, false);
    if a.len() > 2 {
        match e.nr_chk(&a[2]) {
            Some(n) => list = n != 0,
            None => error = true,
        }
    }
    let s = e.tv_str(&a[0]);
    let found: Vec<String> = if s.starts_with(['%', '#', '<']) {
        match e.eval_vars(&s, 0, false) {
            super::evalvars::Vars::Repl { text, .. } => vec![text],
            _ => vec![],
        }
    } else {
        let keep_all = match a.get(1) {
            Some(v) => match e.nr_chk(v) {
                Some(n) => n != 0,
                None => {
                    return if list {
                        Value::list(vec![])
                    } else {
                        Value::Str(String::new().into())
                    };
                }
            },
            None => false,
        };
        // An error of the third argument stops the expansion too (the same `error` flag).
        if error {
            return Value::Str(String::new().into());
        }
        e.expand_files_list(&s, keep_all, true)
    };
    if list {
        Value::list(found.into_iter().map(|t| Value::Str(t.into())).collect())
    } else if s.starts_with(['%', '#', '<']) {
        Value::Str(found.into_iter().next().unwrap_or_default().into())
    } else {
        Value::Str(found.join("\n").into())
    }
}

/// `argv([idx])`: the list of names, or the name at `idx` (empty when there is none).
fn f_argv(e: &mut Editor, a: &[Value]) -> Value {
    let list =
        |names: Vec<String>| Value::list(names.into_iter().map(|n| Value::Str(n.into())).collect());
    let Some(v) = a.first() else {
        return list(e.arg_names());
    };
    // The list of the second argument: the window's, the global one with -1, none for a window that is not there.
    let names = match a.get(1) {
        None => Some(e.arg_names()),
        Some(Value::Int(-1)) => Some(e.global_arg_names()),
        Some(w) => find_win_by_nr_or_id(e, w).and_then(|id| e.win_arg_names(id)),
    };
    // `(int)tv_get_number_chk(.., NULL)`: -1 after an error.
    let i = i64::from(e.nr_chk(v).unwrap_or(-1) as i32);
    if let Some(n) = names
        .as_ref()
        .filter(|_| i >= 0)
        .and_then(|n| n.get(i as usize))
    {
        return Value::Str(n.clone().into());
    }
    if i == -1 {
        return list(names.unwrap_or_default());
    }
    Value::Str(String::new().into())
}

fn f_filereadable(e: &mut Editor, a: &[Value]) -> Value {
    let p = e.tv_str(&a[0]);
    let path = std::path::Path::new(&p);
    int(i64::from(
        !p.is_empty() && !path.is_dir() && std::fs::File::open(path).is_ok(),
    ))
}

/// The text of an OS error as `os_strerror` gives it.
pub(in crate::editor) fn os_strerror(err: &std::io::Error) -> String {
    use std::io::ErrorKind as K;
    // libuv's `uv_strerror` texts, for the errors a file name can give.
    let known = match err.kind() {
        K::NotFound => "no such file or directory",
        K::PermissionDenied => "permission denied",
        K::AlreadyExists => "file already exists",
        K::NotADirectory => "not a directory",
        K::IsADirectory => "illegal operation on a directory",
        K::DirectoryNotEmpty => "directory not empty",
        K::ReadOnlyFilesystem => "read-only file system",
        K::StorageFull => "no space left on device",
        _ => "",
    };
    if !known.is_empty() {
        return known.to_string();
    }
    let s = err.to_string();
    s.split(" (os error").next().unwrap_or(&s).to_string()
}

/// `mkdir({name} [, {flags} [, {prot}]])`: 1 when the directory was made; `p` makes the parents too, `D` and `R` delete what was
/// made when the function ends (`R` with what is in it).
fn f_mkdir(e: &mut Editor, a: &[Value]) -> Value {
    use std::os::unix::fs::DirBuilderExt;
    let dir = e.tv_str(&a[0]);
    if dir.is_empty() {
        return int(0);
    }
    let dir = if dir.len() > 1 {
        dir.trim_end_matches('/').to_string()
    } else {
        dir
    };
    let mut prot = 0o755i64;
    let (mut defer, mut defer_recurse, mut recurse) = (false, false, false);
    let mut created: Option<String> = None;
    let mut done = false;
    let full = |path: &str| {
        std::path::absolute(path).map_or(path.to_string(), |p| p.to_string_lossy().into_owned())
    };
    if let Some(flags) = a.get(1) {
        if let Some(p) = a.get(2) {
            match e.nr_chk(p) {
                Some(n) if i64::from(n as i32) != -1 => prot = i64::from(n as i32),
                _ => return int(0),
            }
        }
        let flags = e.tv_str(flags);
        defer = flags.contains('D');
        defer_recurse = flags.contains('R');
        recurse = flags.contains('p');
        // `can_add_defer`
        if (defer || defer_recurse) && e.scripts.calls.is_empty() {
            e.error("E193: defer not inside a function");
            return int(0);
        }
    }
    let make = |path: &str| std::fs::DirBuilder::new().mode(prot as u32).create(path);
    if recurse {
        // `os_mkdir_recurse`: the missing directories from the outermost one in; the first one made is the one to delete.
        let mut missing = Vec::new();
        let mut cur = std::path::PathBuf::from(&dir);
        while !cur.is_dir() {
            missing.push(cur.to_string_lossy().into_owned());
            match cur.parent() {
                Some(up) if !up.as_os_str().is_empty() => cur = up.to_path_buf(),
                _ => break,
            }
        }
        for path in missing.iter().rev() {
            if let Err(err) = make(path) {
                e.error(format!(
                    "E739: Cannot create directory {path}: {}",
                    os_strerror(&err)
                ));
                return int(0);
            }
            created.get_or_insert_with(|| full(path));
        }
        done = true;
    }
    if !done && let Err(err) = make(&dir) {
        e.error(format!(
            "E739: Cannot create directory {dir}: {}",
            os_strerror(&err)
        ));
        return int(0);
    }
    // `D` and `R`: what was made goes when the function ends (a `p` that found the directory there deletes that one).
    if defer || defer_recurse {
        let target = created.unwrap_or_else(|| full(&dir));
        let flag = Value::Str(if defer_recurse { "rf" } else { "d" }.into());
        e.scripts
            .calls
            .last_mut()
            .expect("a call")
            .defers
            .push(("delete".to_string(), vec![Value::Str(target.into()), flag]));
    }
    int(1)
}

/// `writefile({list} | {blob}, {fname} [, {flags}])`: 0 when it worked, -1 when not. Flags `b` (no line break after the last line), `a`
/// (append), `D` (delete the file when the function ends), `s` and `S` (fsync, no-op), `p` (parents).
fn f_writefile(e: &mut Editor, a: &[Value]) -> Value {
    let (items, blob) = match &a[0] {
        Value::List(l) => (l.borrow().to_vec(), None),
        Value::Blob(b) => (Vec::new(), Some(b.borrow().bytes.clone())),
        _ => {
            e.error("E475: Invalid argument: writefile() first argument must be a List or a Blob");
            return int(-1);
        }
    };
    for it in &items {
        if !check_str_or_nr(e, it) {
            return int(-1);
        }
    }
    let (mut binary, mut append, mut mkdir_p, mut defer) = (false, false, false, false);
    if let Some(f) = a.get(2) {
        let Some(flags) = e.str_chk(f) else {
            return int(-1);
        };
        for (i, c) in flags.char_indices() {
            match c {
                'b' => binary = true,
                'a' => append = true,
                'D' => defer = true,
                's' | 'S' => {}
                'p' => mkdir_p = true,
                _ => {
                    e.error(format!("E5060: Unknown flag: {}", &flags[i..]));
                    return int(-1);
                }
            }
        }
    }
    let Some(fname) = e.str_chk(&a[1]) else {
        return int(-1);
    };
    // `can_add_defer`
    if defer && e.scripts.calls.is_empty() {
        e.error("E193: defer not inside a function");
        return int(-1);
    }
    if fname.is_empty() {
        e.error("E482: Can't open file with an empty name");
        return int(-1);
    }
    if mkdir_p && let Some(parent) = std::path::Path::new(&fname).parent() {
        let _ = std::fs::create_dir_all(parent);
    }
    let mut text = Vec::new();
    for (i, it) in items.iter().enumerate() {
        // A NUL in a line is written as a line break.
        let s = e.tv_str(it);
        text.extend(
            super::bytestr::decode(&s)
                .iter()
                .map(|&c| if c == b'\n' { 0 } else { c }),
        );
        if !binary || i + 1 < items.len() {
            text.push(b'\n');
        }
    }
    let text = blob.unwrap_or(text);
    let file = std::fs::OpenOptions::new()
        .write(true)
        .create(true)
        .append(append)
        .truncate(!append)
        .open(&fname);
    if defer && file.is_ok() {
        // `FullName_save(fname, false)`: the absolute name, without resolving links.
        let full =
            std::path::absolute(&fname).map_or(fname.clone(), |p| p.to_string_lossy().into_owned());
        e.scripts
            .calls
            .last_mut()
            .expect("a call")
            .defers
            .push(("delete".to_string(), vec![Value::Str(full.into())]));
    }
    match file.and_then(|mut f| std::io::Write::write_all(&mut f, &text)) {
        Ok(()) => int(0),
        Err(err) => {
            e.error(format!(
                "E482: Can't open file {fname} for writing: {}",
                os_strerror(&err)
            ));
            int(-1)
        }
    }
}

/// `delete({fname} [, {flags}])`: 0 when it worked, -1 when not. No flag is a file (or a link), `d` an empty directory, `rf` a directory
/// and everything in it (links are removed, not followed).
fn f_delete(e: &mut Editor, a: &[Value]) -> Value {
    let name = e.tv_str(&a[0]);
    if name.is_empty() {
        e.error("E474: Invalid argument");
        return int(-1);
    }
    let flags = a.get(1).map(|f| e.tv_str(f)).unwrap_or_default();
    fn recursive(name: &str) -> i64 {
        let real_dir = std::fs::symlink_metadata(name).is_ok_and(|m| m.is_dir());
        if !real_dir {
            return if std::fs::remove_file(name).is_ok() {
                0
            } else {
                -1
            };
        }
        let mut result = 0;
        match std::fs::read_dir(name) {
            Ok(entries) => {
                for entry in entries.flatten() {
                    if recursive(&entry.path().to_string_lossy()) != 0 {
                        // The failure is remembered and the other entries go too.
                        result = -1;
                    }
                }
                if std::fs::remove_dir(name).is_err() {
                    result = -1;
                }
            }
            Err(_) => result = -1,
        }
        result
    }
    match flags.as_str() {
        "" => int(if std::fs::remove_file(&name).is_ok() {
            0
        } else {
            -1
        }),
        "d" => int(if std::fs::remove_dir(&name).is_ok() {
            0
        } else {
            -1
        }),
        "rf" => int(recursive(&name)),
        _ => {
            e.error(format!("E15: Invalid expression: \"{flags}\""));
            int(-1)
        }
    }
}

/// `f_reduce`: `reduce({list} | {blob} | {string}, {func} [, {initial}])` (`reduce_list`, `reduce_string`, `reduce_blob`).
fn f_reduce(e: &mut Editor, a: &[Value]) -> Value {
    if !matches!(a[0], Value::Str(_) | Value::List(_) | Value::Blob(_)) {
        e.error("E1098: String, List or Blob required");
        return int(0);
    }
    let name = match &a[1] {
        Value::Func(n) => n.to_string(),
        Value::Partial(p) => p.name.to_string(),
        v => e.tv_str(v),
    };
    if name.is_empty() {
        e.error("E1132: Missing function argument");
        return int(0);
    }
    let called = e.scripts.called_emsg;
    let what = match &a[0] {
        Value::List(_) => "List",
        Value::Blob(_) => "Blob",
        _ => "String",
    };
    // The items to go through, and the value to start with.
    let items: Vec<Value> = match &a[0] {
        Value::List(l) => l.borrow().to_vec(),
        Value::Blob(b) => b
            .borrow()
            .bytes
            .iter()
            .map(|&x| int(i64::from(x)))
            .collect(),
        v => graphemes::iter(&e.tv_str(v))
            .map(|g| Value::Str(g.into()))
            .collect(),
    };
    let mut acc;
    let mut rest = items.as_slice();
    match a.get(2) {
        None => {
            let Some((first, tail)) = rest.split_first() else {
                e.error(format!(
                    "E998: Reduce of an empty {what} with no initial value"
                ));
                return int(0);
            };
            acc = first.clone();
            rest = tail;
        }
        Some(init) => {
            if matches!(a[0], Value::Str(_)) && !matches!(init, Value::Str(_)) {
                e.error("E1174: String required for argument 3");
                return int(0);
            }
            if matches!(a[0], Value::Blob(_)) && !matches!(init, Value::Int(_)) {
                e.error("E1210: Number required for argument 3");
                return int(0);
            }
            acc = init.clone();
        }
    }
    // The List cannot change while the function runs.
    let locked = if let Value::List(l) = &a[0] {
        let prev = l.borrow().lock;
        l.borrow_mut().lock = Lock::Fixed;
        Some((l, prev))
    } else {
        None
    };
    for item in rest {
        match e.call_value(&a[1], vec![acc.clone(), item.clone()], None) {
            Ok(v) => acc = v,
            Err(m) => {
                e.error(m);
                // The accumulator is not what it was: C leaves `rettv` cleared.
                acc = int(0);
                break;
            }
        }
        if e.scripts.called_emsg != called {
            break;
        }
    }
    if let Some((l, prev)) = locked {
        l.borrow_mut().lock = prev;
    }
    acc
}

/// `blob2list({blob})`: the bytes as Numbers.
fn f_blob2list(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Blob(b) = &a[0] else {
        e.check_arg(false, "E1238: Blob", 0);
        return Value::list(Vec::new());
    };
    Value::list(
        b.borrow()
            .bytes
            .iter()
            .map(|&x| int(i64::from(x)))
            .collect(),
    )
}

/// `list2blob({list})`: an item that is not a byte gives an empty Blob.
fn f_list2blob(e: &mut Editor, a: &[Value]) -> Value {
    let Value::List(l) = &a[0] else {
        e.check_arg(false, "E1211: List", 0);
        return Value::blob(Vec::new());
    };
    let mut bytes = Vec::new();
    for x in l.borrow().to_vec() {
        match e.nr_chk(&x) {
            Some(n) if (0..=255).contains(&n) => bytes.push(n as u8),
            Some(_) => {
                // `PRIX64` ends up as the literal "llX" in Neovim's message.
                e.error("E1239: Invalid value for blob: 0xllX");
                return Value::blob(Vec::new());
            }
            None => return Value::blob(Vec::new()),
        }
    }
    Value::blob(bytes)
}

/// `readblob({fname} [, {offset} [, {size}]])` (`read_file_or_blob`, `read_blob`).
fn f_readblob(e: &mut Editor, a: &[Value]) -> Value {
    use std::io::{Read, Seek, SeekFrom};
    let mut offset = 0i64;
    let mut size = -1i64;
    if let Some(o) = a.get(1) {
        offset = e.nr(o);
        if let Some(s) = a.get(2) {
            size = e.nr(s);
        }
    }
    let fname = e.tv_str(&a[0]);
    if std::path::Path::new(&fname).is_dir() {
        e.error(format!("E17: \"{fname}\" is a directory"));
        return Value::blob(Vec::new());
    }
    let file = if fname.is_empty() {
        None
    } else {
        std::fs::File::open(&fname).ok()
    };
    let Some(mut file) = file else {
        e.error(format!(
            "E484: Can't open file {}",
            if fname.is_empty() { "<empty>" } else { &fname }
        ));
        return Value::blob(Vec::new());
    };
    let Ok(file_size) = file.metadata().map(|m| m.len() as i64) else {
        e.error(format!("E485: Can't read file {fname}"));
        return Value::blob(Vec::new());
    };
    let whence = if offset >= 0 {
        // The size defaults to the whole file and is limited to the end of it.
        if size == -1 || size > file_size - offset {
            size = file_size - offset;
        }
        SeekFrom::Start(offset as u64)
    } else {
        // The offset does not go before the start of the file.
        offset = offset.max(-file_size);
        if size == -1 || size > -offset {
            size = -offset;
        }
        SeekFrom::End(offset)
    };
    if size <= 0 {
        return Value::blob(Vec::new());
    }
    if offset != 0 && file.seek(whence).is_err() {
        return Value::blob(Vec::new());
    }
    let mut bytes = vec![0u8; size as usize];
    if file.read_exact(&mut bytes).is_err() {
        e.error(format!("E485: Can't read file {fname}"));
        return Value::blob(Vec::new());
    }
    Value::blob(bytes)
}

/// `glob({expr} [, {nosuf} [, {list} [, {alllinks}]]])`: the files that exist and match.
fn f_glob(e: &mut Editor, a: &[Value]) -> Value {
    let flag = |e: &mut Editor, i: usize| {
        a.get(i)
            .is_some_and(|v| e.nr_chk(v).is_some_and(|n| n != 0))
    };
    let (nosuf, list, alllinks) = (flag(e, 1), flag(e, 2), flag(e, 3));
    let s = e.tv_str(&a[0]);
    let found = e.expand_glob(&s, nosuf, alllinks);
    if list {
        Value::list(found.into_iter().map(|t| Value::Str(t.into())).collect())
    } else {
        Value::Str(found.join("\n").into())
    }
}

/// `fnamemodify()`.
fn f_fnamemodify(e: &mut Editor, a: &[Value]) -> Value {
    let (Some(name), Some(mods)) = (e.str_chk(&a[0]), e.str_chk(&a[1])) else {
        return Value::Str(String::new().into());
    };
    Value::Str(e.fnamemodify(&name, &mods).into())
}

fn f_substitute(e: &mut Editor, a: &[Value]) -> Value {
    let text = e.str_chk(&a[0]);
    let pat = e.str_chk(&a[1]);
    let flags = e.str_chk(&a[3]);
    // A Funcref is called for each match (`tv_is_func`).
    let func = matches!(a[2], Value::Func(_) | Value::Partial(_));
    let rep = if func {
        Some(String::new())
    } else {
        e.str_chk(&a[2])
    };
    let (Some(text), Some(pat), Some(rep), Some(flags)) = (text, pat, rep, flags) else {
        return Value::Str(String::new().into());
    };
    if func {
        return Value::Str(substitute_by(
            e,
            &text,
            &pat,
            &super::statefuncs::SubExpr::Func(&a[2]),
            &flags,
        ));
    }
    Value::Str(substitute_str(e, &text, &pat, &rep, &flags))
}

/// `do_string_sub` with the replacement of each match made by an expression or a function (`vim_regsub` of `\=`): evaluated for
/// each match in turn, an error makes it empty.
fn substitute_by(
    e: &mut Editor,
    text: &str,
    pat: &str,
    expr: &super::statefuncs::SubExpr<'_>,
    flags: &str,
) -> RcStr {
    let re = match Regex::new(&crate::editor::search::with_case(
        pat,
        e.buf.opts.ignorecase,
        &e.buf.opts,
    )) {
        Ok(r) => r,
        Err(_) => {
            e.error(crate::editor::search::bad_pattern(pat, &e.buf.opts));
            return RcStr::default();
        }
    };
    let t = Text::from(text);
    let mut out = RcString::with_capacity(text.len());
    let mut tail = 0;
    for g in t
        .captures_from(&re, 0)
        .take(if flags.contains('g') { usize::MAX } else { 1 })
    {
        let m = g[0].clone().expect("the whole match is always there");
        let groups = g
            .iter()
            .map(|r| r.clone().map(|r| text[r].to_string()))
            .collect();
        let rep = e
            .sub_expr(
                expr,
                super::statefuncs::SubMatch {
                    groups,
                    lines: false,
                },
            )
            .unwrap_or_default();
        out.push_str(&text[tail..m.start]);
        out.push_str(&rep);
        tail = m.end;
    }
    out.push_str(&text[tail..]);
    out.into()
}

/// `do_string_sub`: `text` with the first match of `pat` (every one with `g` in `flags`) replaced; an invalid pattern is
/// `E383` and gives an empty String.
pub(super) fn substitute_str(
    e: &mut Editor,
    text: &str,
    pat: &str,
    rep: &str,
    flags: &str,
) -> RcStr {
    // `\=`: the rest is an expression.
    if let Some(src) = rep.strip_prefix("\\=") {
        return substitute_by(e, text, pat, &super::statefuncs::SubExpr::Src(src), flags);
    }
    let re = match Regex::new(&crate::editor::search::with_case(
        pat,
        e.buf.opts.ignorecase,
        &e.buf.opts,
    )) {
        Ok(r) => r,
        Err(_) => {
            e.error(crate::editor::search::bad_pattern(pat, &e.buf.opts));
            return RcStr::default();
        }
    };
    let t = Text::from(text);
    // `do_string_sub`: `vim_regsub(.., REGSUB_MAGIC)` whatever 'magic' is; no `regtilde`, no line breaks.
    let mut out = RcString::with_capacity(text.len());
    let mut tail = 0;
    for g in t
        .captures_from(&re, 0)
        .take(if flags.contains('g') { usize::MAX } else { 1 })
    {
        let m = g[0].clone().expect("the whole match is always there");
        out.push_str(&text[tail..m.start]);
        out.push_str(&crate::editor::substitute::regsub(rep, true, false, |i| {
            g.get(i).cloned().flatten().map(|r| text[r].into())
        }));
        tail = m.end;
    }
    out.push_str(&text[tail..]);
    out.into()
}

// ---- filter(), map(), mapnew(), foreach() ----------------------------------------------------------

#[derive(Clone, Copy, PartialEq)]
enum FilterMap {
    Map,
    Mapnew,
    Filter,
    Foreach,
}

/// `eval_expr_typval` for an expression in a String: its value, None after an error (given).
pub(super) fn eval_expr_typval(e: &mut Editor, expr: &Value) -> Option<Value> {
    let s = e.str_chk(expr)?;
    let start = skipwhite(&s, 0);
    let src = &s[start..];
    let mut p = 0;
    // `eval1_emsg`: the invalid expression is reported unless a more specific error was given.
    let (called, did) = (e.scripts.called_emsg, e.scripts.emsg_count);
    match e.eval1(src, &mut p, true) {
        Ok(v) => {
            if skipwhite(src, p) < src.len() {
                e.error(format!("E15: Invalid expression: \"{}\"", &src[p..]));
                return None;
            }
            Some(v)
        }
        Err(f) => {
            if let expr::Fail::Msg(m) = f {
                e.error(m);
            }
            if e.scripts.called_emsg == called && e.scripts.emsg_count == did {
                e.error(format!("E15: Invalid expression: \"{src}\""));
            }
            None
        }
    }
}

/// `filter_map_one`: the new value for `item` (`v:val`, with `v:key` set by the caller), and for `filter()` whether it
/// goes. None stops the loop (an error was given).
fn filter_map_one(
    e: &mut Editor,
    item: &Value,
    expr: &Value,
    kind: FilterMap,
) -> Option<(Value, bool)> {
    e.vim_vars.borrow_mut().insert("val".into(), item.clone());
    let r = (|| {
        if kind == FilterMap::Foreach && matches!(expr, Value::Str(_)) {
            // `foreach()` takes a command, not only an expression.
            let cmd = e.tv_str(expr);
            e.scripts.did_emsg = false;
            e.do_cmdline(Some(cmd), false, false, false);
            return (!e.scripts.did_emsg).then(|| (Value::None, false));
        }
        let new = if matches!(expr, Value::Func(_) | Value::Partial(_)) {
            // `eval_expr_func`: the Funcref gets the key (or index) and the value.
            let key = e
                .vim_vars
                .borrow()
                .get("key")
                .cloned()
                .unwrap_or(Value::Int(0));
            match e.call_value(expr, vec![key, item.clone()], None) {
                Ok(v) => v,
                Err(m) => {
                    e.error(m);
                    return None;
                }
            }
        } else {
            eval_expr_typval(e, expr)?
        };
        if kind == FilterMap::Filter {
            // filter(): when expr is zero the item goes.
            let n = e.nr_chk(&new)?;
            // The type of the result stays for `filter()` of a Blob.
            return Some((new, n == 0));
        }
        Some((new, false))
    })();
    e.vim_vars.borrow_mut().remove("val");
    r
}

fn filter_map(e: &mut Editor, a: &[Value], kind: FilterMap) -> Value {
    let func_name = match kind {
        FilterMap::Map => "map()",
        FilterMap::Mapnew => "mapnew()",
        FilterMap::Filter => "filter()",
        FilterMap::Foreach => "foreach()",
    };
    // map(), filter() and foreach() return the first argument, also on failure.
    let ret = if kind != FilterMap::Mapnew && !matches!(a[0], Value::Str(_)) {
        a[0].clone()
    } else {
        int(0)
    };
    if !matches!(
        a[0],
        Value::List(_) | Value::Dict(_) | Value::Str(_) | Value::Blob(_)
    ) {
        e.error(format!(
            "E1250: Argument of {func_name} must be a List, String, Dictionary or Blob"
        ));
        return ret;
    }
    let save_did_emsg = e.scripts.did_emsg;
    e.scripts.did_emsg = false;
    let save_val = e.vim_vars.borrow_mut().remove("val");
    let save_key = e.vim_vars.borrow_mut().remove("key");
    let expr = &a[1];
    let what = format!("{func_name} argument");
    let result = match &a[0] {
        Value::Dict(d) => {
            let items: Vec<(RcStr, Value)> = d
                .borrow()
                .iter()
                .map(|(k, v)| (k.clone(), v.clone()))
                .collect();
            let mut out = DictMap::new();
            let blocked = kind == FilterMap::Filter && dict_locked(e, d, &what);
            let items = if blocked { Vec::new() } else { items };
            // The Dictionary is locked while the expression runs.
            let prev_lock = d.borrow().lock;
            // `VAR_FIXED` (9.2.1337), so that `:unlockvar` cannot undo it.
            // `hash_lock`: a removed item does not shrink the table before the walk ends.
            if !blocked {
                let mut d = d.borrow_mut();
                d.lock = Lock::Fixed;
                d.map.lock();
            }
            for (k, v) in items {
                if kind == FilterMap::Map {
                    let cur = d.borrow().map.get(&k).map(|i| (i.lock, i.flags));
                    if let Some((lock, flags)) = cur
                        && let Some(m) = value_check_lock(lock, Some(&what))
                            .or_else(|| var_check_ro(flags, &what, e.scripts.sandbox > 0))
                    {
                        e.error(m);
                        break;
                    }
                }
                e.vim_vars
                    .borrow_mut()
                    .insert("key".into(), Value::Str(k.clone()));
                let r = filter_map_one(e, &v, expr, kind);
                e.vim_vars.borrow_mut().remove("key");
                let Some((new, rem)) = r else { break };
                if e.scripts.did_emsg {
                    break;
                }
                match kind {
                    FilterMap::Map => {
                        d.borrow_mut().insert(k, new);
                    }
                    FilterMap::Mapnew => {
                        out.insert(k, new);
                    }
                    FilterMap::Filter if rem => {
                        let flags = d.borrow().map.get(&k).map_or(0, |i| i.flags);
                        if let Some(m) = var_check_fixed(flags, &what)
                            .or_else(|| var_check_ro(flags, &what, e.scripts.sandbox > 0))
                        {
                            e.error(m);
                            break;
                        }
                        d.borrow_mut().remove(&k);
                    }
                    _ => {}
                }
            }
            if !blocked {
                d.borrow_mut().map.unlock();
            }
            d.borrow_mut().lock = prev_lock;
            if kind == FilterMap::Mapnew {
                Value::dict(out)
            } else {
                ret
            }
        }
        Value::Blob(b) => {
            // `filter_map_blob`: a NULL Blob, or a locked one for `filter()`, is left alone.
            let blocked =
                b.borrow().null || (kind == FilterMap::Filter && blob_locked(e, b, &what));
            let target = if kind == FilterMap::Mapnew && !blocked {
                Value::blob(b.borrow().bytes.clone())
            } else {
                Value::Blob(b.clone())
            };
            let Value::Blob(target_b) = &target else {
                unreachable!("a Blob")
            };
            let prev_lock = b.borrow().lock;
            if !blocked && prev_lock == Lock::Unlocked {
                b.borrow_mut().lock = Lock::Locked;
            }
            let (mut i, mut idx) = (0usize, 0i64);
            while !blocked && i < b.borrow().bytes.len() {
                let val = i64::from(b.borrow().bytes[i]);
                e.vim_vars.borrow_mut().insert("key".into(), int(idx));
                let r = filter_map_one(e, &int(val), expr, kind);
                e.vim_vars.borrow_mut().remove("key");
                let Some((new, rem)) = r else { break };
                if e.scripts.did_emsg {
                    break;
                }
                if kind != FilterMap::Foreach {
                    let n = match new {
                        Value::Int(n) => n,
                        Value::Bool(v) => i64::from(v),
                        _ => {
                            e.error("E978: Invalid operation for Blob");
                            break;
                        }
                    };
                    if kind != FilterMap::Filter {
                        if n != val {
                            target_b.borrow_mut().bytes[i] = n as u8;
                        }
                    } else if rem {
                        b.borrow_mut().bytes.remove(i);
                        i = i.wrapping_sub(1);
                    }
                }
                i = i.wrapping_add(1);
                idx += 1;
            }
            b.borrow_mut().lock = prev_lock;
            match kind {
                FilterMap::Mapnew if blocked => Value::null_blob(),
                FilterMap::Mapnew => target,
                _ => ret,
            }
        }
        Value::List(l) => {
            let mut out = Vec::new();
            let mut idx = 0usize;
            let mut pos = 0usize;
            let blocked = kind == FilterMap::Filter && list_locked(e, l, &what);
            // The List is locked while the expression runs.
            let prev_lock = l.borrow().lock;
            // `VAR_FIXED` (9.2.1337), so that `:unlockvar` cannot undo it.
            if !blocked {
                l.borrow_mut().lock = Lock::Fixed;
            }
            while !blocked && pos < l.borrow().len() {
                if kind == FilterMap::Map
                    && let Some(m) = value_check_lock(l.borrow().items[pos].lock, Some(&what))
                {
                    e.error(m);
                    break;
                }
                let item = l.borrow()[pos].clone();
                e.vim_vars
                    .borrow_mut()
                    .insert("key".into(), int(idx as i64));
                let r = filter_map_one(e, &item, expr, kind);
                e.vim_vars.borrow_mut().remove("key");
                let Some((new, rem)) = r else { break };
                if e.scripts.did_emsg {
                    break;
                }
                match kind {
                    FilterMap::Map => l.borrow_mut()[pos] = new,
                    FilterMap::Mapnew => out.push(new),
                    _ => {}
                }
                if kind == FilterMap::Filter && rem {
                    l.borrow_mut().remove(pos);
                } else {
                    pos += 1;
                }
                idx += 1;
            }
            l.borrow_mut().lock = prev_lock;
            if kind == FilterMap::Mapnew {
                Value::list(out)
            } else {
                ret
            }
        }
        _ => {
            let s = e.tv_str(&a[0]);
            let mut out = RcString::new();
            for (idx, g) in graphemes::iter(&s).enumerate() {
                e.vim_vars
                    .borrow_mut()
                    .insert("key".into(), int(idx as i64));
                let r = filter_map_one(e, &Value::Str(g.into()), expr, kind);
                e.vim_vars.borrow_mut().remove("key");
                let Some((new, rem)) = r else { break };
                if e.scripts.did_emsg {
                    break;
                }
                match kind {
                    FilterMap::Map | FilterMap::Mapnew => match new {
                        Value::Str(n) => out.push_str(&n),
                        _ => {
                            e.error("E928: String required");
                            break;
                        }
                    },
                    _ if kind == FilterMap::Foreach || !rem => out.push_str(g),
                    _ => {}
                }
            }
            Value::Str(out.into())
        }
    };
    for (k, v) in [("val", save_val), ("key", save_key)] {
        match v {
            Some(v) => {
                e.vim_vars.borrow_mut().insert(k.into(), v);
            }
            None => {
                e.vim_vars.borrow_mut().remove(k);
            }
        }
    }
    e.scripts.did_emsg |= save_did_emsg;
    result
}

// ---- eval(), exists(), has() ---------------------------------------------------------------------

fn f_eval(e: &mut Editor, a: &[Value]) -> Value {
    let Some(s) = e.str_chk(&a[0]) else {
        return int(0);
    };
    let start = skipwhite(&s, 0);
    let src = &s[start..];
    let mut p = 0;
    match e.eval1(src, &mut p, true) {
        Ok(v) => {
            let rest = &src[skipwhite(src, p)..];
            if !rest.is_empty() {
                e.error(format!("E488: Trailing characters: {rest}"));
            }
            v
        }
        Err(f) => {
            if let expr::Fail::Msg(m) = f {
                e.error(m);
            }
            e.error(format!("E15: Invalid expression: \"{src}\""));
            int(0)
        }
    }
}

fn f_garbagecollect(_e: &mut Editor, _a: &[Value]) -> Value {
    dumpster::unsync::collect();
    int(0)
}

/// `execute_common`: runs a command (or the items of a List as lines) and returns what it showed. Without the second
/// argument, or with `silent...`, nothing is shown meanwhile; `silent!` also drops the errors.
pub(super) fn f_execute(e: &mut Editor, a: &[Value]) -> Value {
    let save_msg_silent = e.scripts.msg_silent;
    let save_emsg_silent = e.scripts.emsg_silent;
    let save_emsg_noredir = e.scripts.emsg_noredir;
    // `msg_col` before: where the message being shown has got to. The capture moves the column of `redir_write`, which is one for
    // both, so what is shown after it pads from there back to this one.
    // `msg_puts_display` wraps `msg_col` at the screen width: a line longer than a row leaves it on the last one.
    let shown_col = e.msgs.redir_col % e.msgs.cols.max(1);
    let (save_col, save_silent_col) = (e.msgs.start_col.max(shown_col), e.msgs.silent_col);
    let mut echo_output = false;
    if let Some(m) = a.get(1) {
        let Some(s) = e.str_chk(m) else { return int(0) };
        echo_output = s.is_empty();
        if s.starts_with("silent") {
            e.scripts.msg_silent += 1;
        }
        if s == "silent!" {
            e.scripts.emsg_silent = 1;
            e.scripts.emsg_noredir = true;
        }
    } else {
        e.scripts.msg_silent += 1;
    }
    let saved_cap = e.msgs.cap.replace(String::new());
    if !echo_output {
        // Prevents leading spaces.
        e.msgs.start_col = 0;
        e.msgs.silent_col = 0;
    }
    match &a[0] {
        Value::List(l) => {
            // `listline_T`: an index, not a watched item, so a removed item moves the next ones back under it.
            let next = std::rc::Rc::new(std::cell::Cell::new(0));
            e.scripts.list_cookies.push((l.clone(), next));
            e.scripts.next_base = Some(super::docmd::ReaderBase::List(
                e.scripts.list_cookies.len() - 1,
            ));
            e.do_cmdline(None, false, true, true);
            e.scripts.list_cookies.pop();
        }
        v => {
            let s = e.tv_str(v);
            // `do_cmdline_cmd`: `DOCMD_VERBOSE`, an error names the whole line.
            e.do_cmdline(Some(s), false, false, true);
        }
    }
    e.scripts.msg_silent = save_msg_silent;
    e.scripts.emsg_silent = save_emsg_silent;
    e.scripts.emsg_noredir = save_emsg_noredir;
    // Silently nothing was written, so the column is as it was; else the next message starts at column 0.
    (e.msgs.start_col, e.msgs.silent_col) = if echo_output {
        (0, 0)
    } else {
        (save_col, save_silent_col)
    };
    Value::Str(
        std::mem::replace(&mut e.msgs.cap, saved_cap)
            .unwrap_or_default()
            .into(),
    )
}

fn f_exists(e: &mut Editor, a: &[Value]) -> Value {
    let s = e.tv_str(&a[0]);
    int(e.exists(&s))
}

fn f_has(e: &mut Editor, a: &[Value]) -> Value {
    let name = e.tv_str(&a[0]).to_ascii_lowercase();
    // shortcut: only what rim has is true (Neovim's list holds folding, spell, quickfix...); `vim` and `nvim` are false and `rim` true by design
    let n = (name == "vim_starting" && !e.scripts.started)
        || matches!(
            name.as_str(),
            "rim"
                | "eval"
                | "float"
                | "num64"
                | "multi_byte"
                | "multi_byte_encoding"
                | "fname_case"
                | "timers"
        )
        || (cfg!(unix) && name == "unix")
        || (cfg!(target_os = "macos")
            && matches!(name.as_str(), "mac" | "macunix" | "osx" | "osxdarwin"))
        || (cfg!(target_os = "linux") && name == "linux");
    int(i64::from(n))
}

// ---- positions: getline(), line(), col(), getreg() -----------------------------------------------

/// `buf_byteidx_to_charidx` on the text of a line: the index of the char that holds byte `byteidx`; one past the last char for
/// the end of a line that is not empty (the cursor of Insert mode), the last one past that.
fn byteidx_to_charidx(s: &str, byteidx: i64) -> i64 {
    if s.is_empty() {
        return 0;
    }
    let (mut t, mut count) = (0, 0);
    while t < s.len() && t as i64 <= byteidx {
        t = graphemes::next(s, t);
        count += 1;
    }
    if t == s.len() && byteidx != 0 && t as i64 == byteidx {
        count += 1;
    }
    count - 1
}

/// `buf_charidx_to_byteidx` on the text of a line: the byte where char `charidx - 1` starts (char 0 for 0 and below), the line
/// length past the end.
fn charidx_to_byteidx(s: &str, mut charidx: i64) -> i64 {
    let mut t = 0;
    while t < s.len() && {
        charidx -= 1;
        charidx > 0
    } {
        t = graphemes::next(s, t);
    }
    t as i64
}

/// `var2fpos`: the position a `col()`/`line()`/`getline()` argument names, as (line, byte column), both 0-based.
/// `dollar_lnum`: `"$"` is the last line (else the last column of the cursor line).
fn var2fpos(
    e: &mut Editor,
    v: &Value,
    dollar_lnum: bool,
    winid: Option<usize>,
) -> Option<(usize, usize)> {
    var2fpos_c(e, v, dollar_lnum, winid, false)
}

/// `var2fpos` with `charcol`: the column is a char index (a List gives one, a position is turned into one).
fn var2fpos_c(
    e: &mut Editor,
    v: &Value,
    dollar_lnum: bool,
    winid: Option<usize>,
    charcol: bool,
) -> Option<(usize, usize)> {
    // `switch_win_noblock`: the position is of that window, in its buffer (`line('$', winid)`).
    if let Some(id) = winid.filter(|&id| id != e.win.id && e.windows.iter().any(|w| w.id == id)) {
        return e.with_window(id, |e| var2fpos_c(e, v, dollar_lnum, None, charcol));
    }
    let count = e.line_count();
    // A position the cursor or a mark has: its byte column becomes a char index of its line.
    let conv = |e: &Editor, (l, c): (usize, usize)| {
        if charcol {
            (
                l,
                byteidx_to_charidx(&e.buf.doc.text().line(l.min(count - 1)), c as i64) as usize,
            )
        } else {
            (l, c)
        }
    };
    let r = var2fpos_bytes(e, v, dollar_lnum, winid, charcol)?;
    Some(match r {
        Pos2::Done(p) => p,
        Pos2::Byte(p) => conv(e, p),
    })
}

/// What `var2fpos_bytes` found: a position to give as it is, or one whose byte column `charcol` turns into a char index.
enum Pos2 {
    Done((usize, usize)),
    Byte((usize, usize)),
}

fn var2fpos_bytes(
    e: &mut Editor,
    v: &Value,
    dollar_lnum: bool,
    winid: Option<usize>,
    charcol: bool,
) -> Option<Pos2> {
    use Pos2::{Byte, Done};
    let (cur_line, cur_col) = match winid {
        Some(id) if id != e.win.id => e
            .windows
            .iter()
            .find(|w| w.id == id)
            .map(|w| (w.line, w.col))?,
        _ => (e.win.line, e.win.col),
    };
    let count = e.line_count();
    // A column past the end of the line (a command that does not clamp the cursor) keeps counting: one byte per column.
    let byte_col = |e: &Editor, line: usize, col: usize| -> usize {
        let text = e.buf.doc.text().line(line);
        let chars = crate::editor::graphemes::count(&text);
        crate::editor::graphemes::byte_of(&text, col.min(chars)) + col.saturating_sub(chars)
    };
    if let Value::List(l) = v {
        let l = l.borrow().clone();
        let err = std::cell::Cell::new(false);
        let nr = |e: &mut Editor, i: usize| match l.get(i) {
            Some(x) => e.nr_chk(x).unwrap_or_else(|| {
                err.set(true);
                0
            }),
            None => {
                err.set(true);
                -1
            }
        };
        let lnum = nr(e, 0);
        if err.get() || lnum <= 0 || lnum > count as i64 {
            return None;
        }
        let mut col = nr(e, 1);
        if err.get() {
            return None;
        }
        let len = {
            let l = e.buf.doc.text().line(lnum as usize - 1);
            (if charcol {
                graphemes::count(&l)
            } else {
                l.len()
            }) as i64
        };
        // "$" for the column: the last one.
        if matches!(l.get(1), Some(Value::Str(s)) if &**s == "$") {
            col = len + 1;
        }
        // A position up to the NUL after the line.
        if col == 0 || col > len + 1 {
            return None;
        }
        return Some(Done((lnum as usize - 1, (col - 1) as usize)));
    }
    let name = e.str_chk(v)?;
    let b = name.as_bytes();
    if b.first() == Some(&b'\'')
        && let Some(m) = name.chars().nth(1).map(|m| if m == '`' { '\'' } else { m })
        && (m.is_ascii_uppercase() || m.is_ascii_digit())
    {
        e.resolve_global_mark(m);
    }
    if b.first() == Some(&b'.') || (b.first() == Some(&b'v') && b.len() == 1) {
        // The start of the Visual area is the cursor when Visual mode is not active (or in another window).
        if b.first() == Some(&b'v')
            && matches!(e.mode, crate::editor::Mode::Visual(_))
            && winid.is_none_or(|id| id == e.win.id)
        {
            let (l, c) = e.anchor;
            return Some(Byte((l, byte_col(e, l, c))));
        }
        return Some(Byte((cur_line, byte_col(e, cur_line, cur_col))));
    }
    if b.first() == Some(&b'\'') {
        // `` ` `` is the same mark as `'`.
        let m = name
            .chars()
            .nth(1)
            .map(|m| if m == '`' { '\'' } else { m })?;
        // Neovim keeps a line and a byte column, also past the end of the line or of the text.
        if let Some(mk) = e.mark_get(m) {
            // `getmark_buf`: a Visual line selection reports its first column and `MAXCOL`.
            if matches!(m, '<' | '>')
                && e.buf
                    .last_visual
                    .is_some_and(|(k, ..)| k == crate::editor::VKind::Line)
            {
                return Some(Byte((mk.line, if m == '<' { 0 } else { 2147483647 })));
            }
            return Some(Byte((mk.line, mk.col)));
        }
        return e.mark(m).map(|off| {
            let text = e.buf.doc.text();
            let l = text.offset_to_line(off);
            Byte((l, off - text.line_to_offset(l)))
        });
    }
    if b.first() == Some(&b'w') && dollar_lnum {
        // `update_topline` for `w0`, `validate_botline_win` for `w$`, in the window the line is asked of.
        let id = winid.unwrap_or(e.win.id);
        match b.get(1) {
            Some(b'0') => {
                return Some(Done((
                    e.with_window(id, |e| {
                        e.update_topline();
                        e.win.top
                    }),
                    0,
                )));
            }
            Some(b'$') => {
                let botline = e.with_window(id, |e| {
                    e.validate_botline();
                    e.win.view.botline
                });
                // A first line that does not fit has no last line shown: 0.
                return (botline >= 2).then(|| Done((botline as usize - 2, 0)));
            }
            _ => {}
        }
    } else if b.first() == Some(&b'$') {
        return Some(Done(if dollar_lnum {
            (count.saturating_sub(1), 0)
        } else {
            let l = e.buf.doc.text().line(cur_line);
            (
                cur_line,
                if charcol {
                    graphemes::count(&l)
                } else {
                    l.len()
                },
            )
        }));
    }
    None
}

pub(in crate::editor) fn tv_get_lnum(e: &mut Editor, v: &Value) -> i64 {
    let before = e.scripts.emsg_count;
    // `(linenr_T)tv_get_number_chk(tv, NULL)`: 32 bits, -1 after an error.
    let n = i64::from(e.nr_chk(v).unwrap_or(-1) as i32);
    if n <= 0
        && before == e.scripts.emsg_count
        && !matches!(v, Value::Int(_))
        && let Some((l, _)) = var2fpos(e, v, true, None)
    {
        return l as i64 + 1;
    }
    n
}

fn f_getline(e: &mut Editor, a: &[Value]) -> Value {
    let start = tv_get_lnum(e, &a[0]);
    let (end, retlist) = match a.get(1) {
        None => (start, false),
        Some(b) => (tv_get_lnum(e, b), true),
    };
    let count = e.line_count() as i64;
    // A NUL of the buffer is a line break to a script (`ml_get` stores NL for it).
    let line = |e: &Editor, n: i64| e.buf.doc.text().line(n as usize - 1).replace('\0', "\n");
    if start < 0 || end < start {
        return if retlist {
            Value::list(Vec::new())
        } else {
            Value::Str(String::new().into())
        };
    }
    if retlist {
        let (s, en) = (start.max(1), end.min(count));
        return Value::list((s..=en).map(|n| Value::Str(line(e, n).into())).collect());
    }
    Value::Str(if (1..=count).contains(&start) {
        line(e, start).into()
    } else {
        String::new().into()
    })
}

/// The window `id` names, as `win_id2wp`: None when there is none.
pub(super) fn win_id(e: &Editor, id: i64) -> Option<usize> {
    let id = usize::try_from(id).ok()?;
    (id == e.win.id || e.windows.iter().any(|w| w.id == id)).then_some(id)
}

/// `f_wincol`: `validate_cursor(curwin)`, then the column of the cursor in the window, from 1.
fn f_wincol(e: &mut Editor, _: &[Value]) -> Value {
    e.validate_cursor();
    int(e.win.wcol as i64 + 1)
}

/// `f_winsaveview`: the cursor and the view of the current window. `topline` is the top line as the last `update_topline` left it.
fn f_winsaveview(e: &mut Editor, _: &[Value]) -> Value {
    const MAXCOL: i64 = 0x7fff_ffff;
    let byte =
        crate::editor::graphemes::byte_of(&e.buf.doc.text().line(e.win.line), e.win.col) as i64;
    let coladd = e.win.coladd as i64;
    e.update_curswant();
    let curswant = if e.win.want_col == usize::MAX {
        MAXCOL
    } else {
        e.win.want_col as i64
    };
    let skipcol = if e.win.opts.wrap {
        e.win.top_sub as i64
    } else {
        0
    };
    let mut d = DictMap::new();
    for (k, v) in [
        ("lnum", e.win.line as i64 + 1),
        ("col", byte),
        ("coladd", coladd),
        ("curswant", curswant),
        ("topline", e.win.top as i64 + 1),
        ("topfill", e.win.topfill),
        ("leftcol", e.win.left as i64),
        ("skipcol", skipcol),
    ] {
        d.insert(k.into(), int(v));
    }
    Value::dict(d)
}

/// `f_winrestview`: puts back what `winsaveview()` gave; the keys the Dictionary has.
fn f_winrestview(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Dict(d) = &a[0] else {
        e.check_arg(false, "E1206: Dictionary", 0);
        return int(0);
    };
    let get = |e: &mut Editor, k: &str| {
        let v = d.borrow().get(k).cloned();
        v.map(|v| e.nr(&v))
    };
    let nl = e.line_count() as i64;
    if let Some(n) = get(e, "lnum") {
        // `check_cursor`: the line is in the text.
        e.win.line = (n.clamp(1, nl) - 1) as usize;
        e.win.col = e.win.col.min(e.line_chars(e.win.line));
    }
    if let Some(n) = get(e, "col") {
        let text = e.buf.doc.text().line(e.win.line);
        let col = crate::editor::graphemes::col_of(&text, (n.max(0) as usize).min(text.len()));
        e.win.col = col.min(e.line_chars(e.win.line));
    }
    if let Some(n) = get(e, "coladd") {
        e.win.coladd = n.max(0) as usize;
    }
    if let Some(n) = get(e, "curswant") {
        e.win.want_col = if n >= 0x7fff_ffff {
            usize::MAX
        } else {
            n.max(0) as usize
        };
        e.win.want_set = false;
    }
    if let Some(n) = get(e, "topline") {
        // `set_topline`; the checks at the end keep it in the text.
        e.set_topline(n.clamp(1, nl) as isize);
    }
    if let Some(n) = get(e, "topfill") {
        e.win.topfill = n;
    }
    if let Some(n) = get(e, "leftcol") {
        e.win.left = n.max(0) as usize;
    }
    if let Some(n) = get(e, "skipcol")
        && e.win.opts.wrap
        && e.win.text_w > 0
    {
        e.win.top_sub = n.max(0) as isize;
    }
    e.check_cursor_col();
    // `changed_window_setting`: the top line is checked again.
    e.changed_window_setting();
    int(0)
}

/// `f_winheight` and `f_winwidth`: `w_view_height` (without the status row) and `w_view_width` of a window, -1 when there is none.
fn f_winheight(e: &mut Editor, a: &[Value]) -> Value {
    let Some(id) = find_win_by_nr_or_id(e, &a[0]) else {
        return int(-1);
    };
    int(e.win_box(id).map_or(-1, |r| r.3 as i64))
}

fn f_winwidth(e: &mut Editor, a: &[Value]) -> Value {
    let Some(id) = find_win_by_nr_or_id(e, &a[0]) else {
        return int(-1);
    };
    int(e.win_box(id).map_or(-1, |r| r.2 as i64))
}

/// `foldclosed_both`: the first (or last) line of the closed fold that holds `lnum`, -1 when there is none.
fn foldclosed_both(e: &mut Editor, a: &[Value], end: bool) -> Value {
    let lnum = tv_get_lnum(e, &a[0]);
    if lnum >= 1 && lnum <= e.line_count() as i64 {
        e.fold_checkupdate();
        if let Some((first, last)) = e.has_folding(lnum) {
            return int(if end { last } else { first });
        }
    }
    int(-1)
}

fn f_foldclosed(e: &mut Editor, a: &[Value]) -> Value {
    foldclosed_both(e, a, false)
}

fn f_foldclosedend(e: &mut Editor, a: &[Value]) -> Value {
    foldclosed_both(e, a, true)
}

/// `f_foldlevel`: the fold level of line `lnum`; 0 for a line that is not there.
fn f_foldlevel(e: &mut Editor, a: &[Value]) -> Value {
    let lnum = tv_get_lnum(e, &a[0]);
    if lnum >= 1 && lnum <= e.line_count() as i64 {
        e.fold_checkupdate();
        return int(e.fold_level(lnum));
    }
    int(0)
}

/// `f_indent`: the indent of line `lnum` in cells, -1 for a line that is not there.
fn f_indent(e: &mut Editor, a: &[Value]) -> Value {
    let lnum = tv_get_lnum(e, &a[0]);
    if lnum >= 1 && lnum <= e.line_count() as i64 {
        let line = e.buf.doc.text().line(lnum as usize - 1).to_string();
        let blanks = line.len() - line.trim_start_matches([' ', '\t']).len();
        return int(e.buf.opts.indent_width(&line[..blanks]) as i64);
    }
    int(-1)
}

/// `f_cindent`: the indent `get_c_indent` gives line `lnum`, -1 for a line that is not there.
fn f_cindent(e: &mut Editor, a: &[Value]) -> Value {
    let lnum = tv_get_lnum(e, &a[0]);
    if lnum >= 1 && lnum <= e.line_count() as i64 {
        return int(e.cindent_at(lnum - 1));
    }
    int(-1)
}

/// `f_foldtext`: the default text of a closed fold, from `v:foldstart`, `v:foldend` and `v:folddashes`.
fn f_foldtext(e: &mut Editor, _: &[Value]) -> Value {
    let (start, end, dashes) = {
        let v = e.vim_vars.borrow();
        let n = |k: &str| match v.get(k) {
            Some(Value::Int(n)) => *n,
            _ => 0,
        };
        (
            n("foldstart"),
            n("foldend"),
            v.get("folddashes").map_or(String::new(), |d| {
                if let Value::Str(s) = d {
                    s.to_string()
                } else {
                    String::new()
                }
            }),
        )
    };
    if start <= 0 || end > e.line_count() as i64 {
        return Value::Str(String::new().into());
    }
    let white = |c: char| c == ' ' || c == '\t';
    let line = |e: &Editor, n: i64| e.buf.doc.text().line(n as usize - 1).to_string();
    // The first non-empty line of the fold.
    let mut lnum = start;
    while lnum < end && e.linewhite(lnum - 1) {
        lnum += 1;
    }
    // The interesting text of the line: after a C comment start.
    let l = line(e, lnum);
    let mut s = l.trim_start_matches(white).to_string();
    if s.starts_with("/*") || s.starts_with("//") {
        s = s[2..].trim_start_matches(white).to_string();
        if s.is_empty() && lnum + 1 < end {
            s = line(e, lnum + 1).trim_start_matches(white).to_string();
            if let Some(r) = s.strip_prefix('*') {
                s = r.trim_start_matches(white).to_string();
            }
        }
    }
    let count = end - start + 1;
    let head = format!(
        "+-{dashes}{count:>3} line{}: ",
        if count == 1 { "" } else { "s" }
    );
    Value::Str(format!("{head}{}", e.foldtext_cleanup(&s)).into())
}

/// `f_foldtextresult`: the text shown for the closed fold at `lnum`.
fn f_foldtextresult(e: &mut Editor, a: &[Value]) -> Value {
    if e.in_foldtextresult {
        return Value::Str(String::new().into());
    }
    e.in_foldtextresult = true;
    let lnum = tv_get_lnum(e, &a[0]).max(0);
    e.fold_checkupdate();
    let info = e.fold_info(lnum);
    let r = if info.lines > 0 {
        e.get_foldtext(lnum, lnum + info.lines - 1, info.level)
            .joined()
    } else {
        String::new()
    };
    e.in_foldtextresult = false;
    Value::Str(r.into())
}

/// `f_winline`: the row of the cursor in the window, from 1.
fn f_winline(e: &mut Editor, _: &[Value]) -> Value {
    e.validate_cursor();
    int(e.win.wrow as i64 + 1)
}

/// `mode()`: the mode the editor is in; with a non-zero argument the full name (`niI` for the one command of `Ctrl+O`).
fn f_mode(e: &mut Editor, a: &[Value]) -> Value {
    // `non_zero_arg`: a non-zero Number, `v:true` or a non-empty String; nothing else is an error.
    let full = a.first().is_some_and(|v| match v {
        Value::Int(n) => *n != 0,
        Value::Bool(b) => *b,
        Value::Str(s) => !s.is_empty(),
        _ => false,
    });
    let mut m = e.get_mode();
    if !full {
        m.truncate(1);
    }
    Value::Str(m.as_str().into())
}

fn f_line(e: &mut Editor, a: &[Value]) -> Value {
    let winid = match a.get(1) {
        Some(w) => {
            let id = e.nr(w);
            match win_id(e, id) {
                Some(id) => Some(id),
                None => return int(0),
            }
        }
        None => None,
    };
    if let Value::Str(s) = &a[0]
        && let Some(m) = s.strip_prefix('\'').and_then(|m| {
            m.chars()
                .next()
                .filter(|c| c.is_ascii_uppercase() || c.is_ascii_digit())
        })
    {
        e.resolve_global_mark(m);
    }
    // A file mark in another buffer has a line here (`col()` of it is 0).
    if let Value::Str(s) = &a[0]
        && let Some(l) = s
            .strip_prefix('\'')
            .and_then(|m| m.chars().next().filter(|_| m.chars().count() == 1))
            .and_then(|m| e.file_mark_line_elsewhere(m))
    {
        return int(l as i64 + 1);
    }
    // With 'splitkeep' not `cursor`, or both windows in diff mode, the other window does not scroll: it keeps its top line.
    if let Some(id) = winid
        && (!e.spk_cursor() || e.win.opts.diff && e.window_by_id(id).is_some_and(|w| w.opts.diff))
    {
        e.skip_update_topline = true;
    }
    let r = var2fpos(e, &a[0], true, winid).map_or(0, |(l, _)| l as i64 + 1);
    e.skip_update_topline = false;
    int(r)
}

fn f_col(e: &mut Editor, a: &[Value]) -> Value {
    get_col(e, a, false)
}

fn f_charcol(e: &mut Editor, a: &[Value]) -> Value {
    get_col(e, a, true)
}

/// `get_col`: `col()`, and `charcol()` with `charcol`.
fn get_col(e: &mut Editor, a: &[Value], charcol: bool) -> Value {
    if !e.check_arg(
        matches!(a[0], Value::Str(_) | Value::List(_)),
        "E1222: String or List",
        0,
    ) {
        return int(0);
    }
    let mut winid = None;
    if let Some(w) = a.get(1) {
        if !e.check_arg(matches!(w, Value::Int(_)), "E1210: Number", 1) {
            return int(0);
        }
        let id = e.nr(w);
        match win_id(e, id) {
            Some(id) => winid = Some(id),
            None => return int(0),
        }
    }
    // `MAXCOL` (a line yank's `']`) is the end of its line.
    // (A mark on a line the text no longer has keeps `MAXCOL`: `get_col` cannot ask for the length of that line.)
    let col = var2fpos_c(e, &a[0], false, winid, charcol).map(|(l, c)| {
        if c == 2147483647 && l < e.line_count() {
            e.buf.doc.text().line(l).len()
        } else {
            c
        }
    });
    int(col.map_or(0, |c| {
        if c == 2147483647 {
            c as i64
        } else {
            c as i64 + 1
        }
    }))
}

/// `find_win_by_nr_or_id`: a Number from `FIRST_WIN_ID` is a window id, any other is a window number of the current tab
/// (0 is the current window, then the windows in layout order, a negative one or one past the last is none). The
/// number is read twice, as the C code does, so a List or a Dictionary gives its error twice.
pub(in crate::editor) fn find_win_by_nr_or_id(e: &mut Editor, v: &Value) -> Option<usize> {
    // `(int)tv_get_number_chk(vp, NULL)`: 32 bits, -1 after an error.
    let nr = i64::from(e.nr_chk(v).unwrap_or(-1) as i32);
    if nr >= crate::editor::FIRST_WIN_ID as i64 {
        return win_id(e, nr);
    }
    find_win_by_nr(e, v)
}

/// `find_win_by_nr` in the current tab: a window number (0 is the current window) or, from `FIRST_WIN_ID`, a window id.
pub(super) fn find_win_by_nr(e: &mut Editor, v: &Value) -> Option<usize> {
    let cur = e.cur_tab;
    find_win_by_nr_tp(e, v, cur)
}

/// `find_win_by_nr(vp, tp)`: a window of tab page `tab` by number or id; 0 is the current window, of any tab page.
pub(super) fn find_win_by_nr_tp(e: &mut Editor, v: &Value, tab: usize) -> Option<usize> {
    let nr = i64::from(e.nr_chk(v).unwrap_or(-1) as i32);
    let ids = e.tab_win_list(tab);
    match nr {
        ..0 => None,
        0 => Some(e.win.id),
        n if n >= crate::editor::FIRST_WIN_ID as i64 => ids.into_iter().find(|&id| id as i64 == n),
        // 0.13 `win_find_nr`: only the windows that have a number count.
        n => ids
            .into_iter()
            .filter(|&w| e.win_has_winnr_tp(w, tab))
            .nth(n as usize - 1),
    }
}

/// The scopes of `getcwd()` and `haslocaldir()` (`CdScope`), narrowest first.
#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
enum CdScope {
    Buffer,
    Window,
    Tabpage,
    Global,
    Invalid,
}

/// `getcwd_scope_args`: the `{win}`, `{tab}` and `{buf}` arguments of `getcwd()` and `haslocaldir()`: the narrowest scope asked for
/// (`default` without arguments), the window, the tab page and the buffer; None after the error is given.
fn cd_scope(
    e: &mut Editor,
    a: &[Value],
    default: CdScope,
) -> Option<(CdScope, usize, usize, usize)> {
    const WIN: usize = 0;
    const TAB: usize = 1;
    const BUF: usize = 2;
    let mut argv = [0i64; 3];
    for (i, v) in a.iter().enumerate() {
        let Value::Int(n) = v else {
            e.error("E474: Invalid argument");
            return None;
        };
        argv[i] = i64::from(*n as i32);
        if argv[i] < -1 {
            e.error("E474: Invalid argument");
            return None;
        }
    }
    // An argument may only be -1 if all preceding arguments are -1.
    let mut explicit = false;
    for &n in &argv[..a.len()] {
        explicit = explicit || n >= 0;
        if explicit && n < 0 {
            e.error("E5001: Argument cannot be -1 if preceding argument is >= 0.");
            return None;
        }
    }
    let scope = match a.len() {
        0 => default,
        1 if argv[WIN] >= 0 => CdScope::Window,
        1 => CdScope::Tabpage,
        2 if argv[WIN] >= 0 => CdScope::Window,
        2 if argv[TAB] >= 0 => CdScope::Tabpage,
        2 => CdScope::Global,
        _ if argv[BUF] >= 0 => CdScope::Buffer,
        _ => CdScope::Global,
    };
    let mut buf = e.buf.id;
    if scope == CdScope::Buffer {
        if argv[WIN] >= 0 || argv[TAB] >= 0 {
            e.error("E5006: Window and tab scope must be -1 when using buffer scope");
            return None;
        }
        if argv[BUF] > 0 {
            if e.buffer(argv[BUF] as usize).is_none() {
                e.error("E5007: Cannot find buffer number.");
                return None;
            }
            buf = argv[BUF] as usize;
        }
    }
    let mut tp = e.cur_tab;
    if argv[TAB] > 0 {
        match e.find_tabpage(argv[TAB]) {
            Some(i) => tp = i,
            None => {
                e.error("E5000: Cannot find tab number.");
                return None;
            }
        }
    }
    let mut win = e.win.id;
    if argv[WIN] > 0 {
        match find_win_by_nr_tp(e, &a[0], tp) {
            Some(id) => win = id,
            None => {
                e.error("E5002: Cannot find window number.");
                return None;
            }
        }
    }
    Some((scope, win, tp, buf))
}

/// The local directory of window `id` (`w_localdir`).
fn win_localdir(e: &Editor, id: usize) -> Option<String> {
    if id == e.win.id {
        e.win.localdir.clone()
    } else {
        e.windows
            .iter()
            .find(|w| w.id == id)
            .and_then(|w| w.localdir.clone())
    }
}

/// `getcwd([{win} [, {tab} [, {buf}]]])` (`f_getcwd`): the local directory of the window, else of the tab page, else the global one;
/// with a buffer its `:bcd` directory, else the global one; without arguments the directory of the process.
fn f_getcwd(e: &mut Editor, a: &[Value]) -> Value {
    let Some((scope, win, tp, buf)) = cd_scope(e, a, CdScope::Invalid) else {
        return Value::Str(String::new().into());
    };
    let mut from = None;
    if scope == CdScope::Window {
        from = win_localdir(e, win);
    }
    if from.is_none() && matches!(scope, CdScope::Window | CdScope::Tabpage) {
        from = e.tab_localdir(tp);
    }
    // A buffer belongs to no particular window or tab page: those are skipped.
    if from.is_none() && scope == CdScope::Buffer {
        from = e.buffer(buf).and_then(|b| b.localdir.clone());
    }
    if from.is_none() && scope != CdScope::Invalid {
        from = e.globaldir.clone();
    }
    Value::Str(
        from.or_else(super::super::buffers::cwd)
            .unwrap_or_default()
            .into(),
    )
}

/// `haslocaldir([{win} [, {tab} [, {buf}]]])` (`f_haslocaldir`): the window by default.
fn f_haslocaldir(e: &mut Editor, a: &[Value]) -> Value {
    let Some((scope, win, tp, buf)) = cd_scope(e, a, CdScope::Window) else {
        return int(0);
    };
    int(i64::from(match scope {
        CdScope::Window | CdScope::Invalid => win_localdir(e, win).is_some(),
        CdScope::Buffer => e.buffer(buf).is_some_and(|b| b.localdir.is_some()),
        CdScope::Tabpage => e.tab_localdir(tp).is_some(),
        CdScope::Global => false,
    }))
}

/// `argc([{winid}])` (`f_argc`): the length of the argument list of the window, the global list with `-1`, `-1` for a window that is
/// not there.
fn f_argc(e: &mut Editor, a: &[Value]) -> Value {
    match a.first() {
        None => int(e.alist().len() as i64),
        Some(Value::Int(-1)) => int(e.arglist_len() as i64),
        Some(v) => match find_win_by_nr_or_id(e, v) {
            Some(id) => int(e.alist_of(id).map_or(-1, |l| l.len() as i64)),
            None => int(-1),
        },
    }
}

/// `arglistid([{winnr} [, {tabnr}]])` (`f_arglistid`): the id of the argument list of a window, 0 for the global one, -1 for a window
/// that is not there.
fn f_arglistid(e: &mut Editor, a: &[Value]) -> Value {
    let Some(w) = a.first() else {
        return int(e.win.alist as i64);
    };
    // `find_tabwin`: a tab page that is not there gives no window.
    let tab = match a.get(1) {
        Some(t) => {
            let n = i64::from(e.nr(t) as i32);
            match (n >= 0).then(|| e.find_tabpage(n)).flatten() {
                Some(i) => i,
                None => return int(-1),
            }
        }
        None => e.cur_tab,
    };
    match find_win_by_nr_tp(e, w, tab) {
        Some(id) if id == e.win.id => int(e.win.alist as i64),
        Some(id) => int(e
            .windows
            .iter()
            .find(|x| x.id == id)
            .map_or(-1, |x| x.alist as i64)),
        None => int(-1),
    }
}

/// `getcurpos([winid])`: `[0, lnum, col, coladd, curswant]`, the column and `curswant` 1-based (`MAXCOL` after `$`).
/// `getpos_both` calls `update_curswant()` and saves `w_curswant`/`w_set_curswant` back (Neovim does not keep the change).
fn f_getcurpos(e: &mut Editor, a: &[Value]) -> Value {
    getcurpos(e, a, false)
}

fn f_getcursorcharpos(e: &mut Editor, a: &[Value]) -> Value {
    getcurpos(e, a, true)
}

/// `getpos_both` with `getcurpos`: `getcurpos()`, and `getcursorcharpos()` with `charcol` (the column a char index).
fn getcurpos(e: &mut Editor, a: &[Value], charcol: bool) -> Value {
    const MAXCOL: i64 = 0x7fff_ffff;
    let id = match a.first() {
        None => e.win.id,
        Some(v) => match find_win_by_nr_or_id(e, v) {
            Some(id) => id,
            // `fp` is NULL and so is `wp`: all zeros.
            None => return Value::list(vec![int(0); 5]),
        },
    };
    let (line, col, want, coladd) = if id == e.win.id {
        // `update_curswant`: `validate_virtcol`, which keeps the column it worked out while the cursor did not move.
        let saved = (
            e.win.want_col,
            e.win.want_set,
            e.win.view.virtcol,
            e.win.view.valid,
        );
        e.update_curswant();
        let want = e.win.want_col;
        // `getpos_both`: a `w_set_curswant` that was set is given back with `w_curswant` and `w_virtcol`;
        // `w_valid` loses `VALID_VIRTCOL`.
        if saved.1 {
            (
                e.win.want_col,
                e.win.want_set,
                e.win.view.virtcol,
                e.win.view.valid,
            ) = saved;
            e.win.view.valid &= !super::super::topline::VALID_VIRTCOL;
        }
        (e.win.line, e.win.col, want, e.win.coladd)
    } else {
        let w = e
            .windows
            .iter()
            .find(|w| w.id == id)
            .expect("win_id found it");
        (w.line, w.col, w.want_col, w.coladd)
    };
    let byte = e.with_window(id, |e| {
        let text = e.buf.doc.text().line(line);
        let byte = graphemes::byte_of(&text, col) as i64;
        if charcol {
            byteidx_to_charidx(&text, byte)
        } else {
            byte
        }
    });
    let curswant = if want == usize::MAX {
        MAXCOL
    } else {
        want as i64 + 1
    };
    Value::list(vec![
        int(0),
        int(line as i64 + 1),
        int(byte + 1),
        int(coladd as i64),
        int(curswant),
    ])
}

/// `f_virtcol`: the virtual column (`getvvcol`) of a position, or `[start, end]` with a true second argument.
/// `getpos({expr})`: `[bufnum, lnum, col, off]` of `.`, `$`, `v`, `'m`, `w0`, `w$` (zeros when there is none). The buffer number is
/// only given for a file mark.
fn f_getpos(e: &mut Editor, a: &[Value]) -> Value {
    getpos(e, a, false)
}

fn f_getcharpos(e: &mut Editor, a: &[Value]) -> Value {
    getpos(e, a, true)
}

/// `getpos_both` without `getcurpos`: `getpos()`, and `getcharpos()` with `charcol`.
fn getpos(e: &mut Editor, a: &[Value], charcol: bool) -> Value {
    // A List is a position (`list2fpos`); anything else is read as the name of one (`tv_get_string_chk`).
    let named;
    let a = if matches!(a[0], Value::List(_)) {
        a
    } else {
        let Some(s) = e.str_chk(&a[0]) else {
            return Value::list(vec![int(0); 4]);
        };
        named = [Value::Str(s.into())];
        &named[..]
    };
    if let Value::Str(s) = &a[0]
        && let Some(m) = s.strip_prefix('\'').and_then(|m| {
            m.chars()
                .next()
                .filter(|c| c.is_ascii_uppercase() || c.is_ascii_digit())
        })
    {
        e.resolve_global_mark(m);
    }
    let buf = match &a[0] {
        Value::Str(s) => s
            .strip_prefix('\'')
            .and_then(|m| {
                m.chars()
                    .next()
                    .filter(|c| c.is_ascii_uppercase() || c.is_ascii_digit())
            })
            .and_then(|m| e.file_mark_owner.get(&m).copied())
            .map_or(0, |b| b as i64),
        _ => 0,
    };
    // `var2fpos`: a file mark in another buffer is its position there, unchecked; a char column is counted in the current buffer.
    if let Value::Str(s) = &a[0]
        && let Some(m) = s.strip_prefix('\'').and_then(|m| m.chars().next())
        && let Some(id) = e.file_mark_elsewhere(m)
    {
        let Some(mk) = e.buffer(id).and_then(|b| b.marks.get(&m)).copied() else {
            return Value::list(vec![int(0); 4]);
        };
        let mut col = mk.col as i64;
        if charcol {
            let text = e.buf.doc.text();
            col = byteidx_to_charidx(&text.line(mk.line.min(text.line_count() - 1)), col);
        }
        return Value::list(vec![
            int(buf),
            int(mk.line as i64 + 1),
            int(col + 1),
            int(0),
        ]);
    }
    match var2fpos_c(e, &a[0], true, None, charcol) {
        Some((l, c)) => {
            let coladd = match &a[0] {
                Value::List(items) => match items.borrow().get(2) {
                    Some(v) => e.nr_chk(v).filter(|&n| n >= 0).unwrap_or(0),
                    None => 0,
                },
                Value::Str(s) if &**s == "." => e.win.coladd as i64,
                Value::Str(s) if &**s == "v" => {
                    if matches!(e.mode, crate::editor::Mode::Visual(_)) {
                        e.anchor_add as i64
                    } else {
                        e.win.coladd as i64
                    }
                }
                Value::Str(s) => {
                    if let Some(m) = s.strip_prefix('\'').and_then(|m| m.chars().next()) {
                        let m = if m == '`' { '\'' } else { m };
                        if matches!(m, '<' | '>')
                            && e.buf
                                .last_visual
                                .is_some_and(|(k, ..)| k == crate::editor::VKind::Line)
                        {
                            0
                        } else {
                            e.mark_get(m).map_or(0, |mk| mk.coladd as i64)
                        }
                    } else {
                        0
                    }
                }
                _ => 0,
            };
            Value::list(vec![
                int(buf),
                int(l as i64 + 1),
                int(if c == 2147483647 {
                    c as i64
                } else {
                    c as i64 + 1
                }),
                int(coladd),
            ])
        }
        None => Value::list(vec![int(0); 4]),
    }
}

/// `setpos({expr}, {list})` (`set_position`): `.` is the cursor, `'x` a mark (`setmark_pos`); `{list}` is `[bufnum, lnum, col, off]`
/// with a fifth `curswant` for the cursor. 0 when it worked, -1 when not.
fn f_setpos(e: &mut Editor, a: &[Value]) -> Value {
    set_position(e, a, false)
}

fn f_setcharpos(e: &mut Editor, a: &[Value]) -> Value {
    set_position(e, a, true)
}

/// `set_position`: `setpos()`, and `setcharpos()` with `charpos` (the column a char index of the line in the buffer of the List).
fn set_position(e: &mut Editor, a: &[Value], charpos: bool) -> Value {
    let Some(name) = e.str_chk(&a[0]) else {
        return int(-1);
    };
    // `list2fpos`: three to five numbers; a missing one is -1 (no `coladd`, no `curswant`).
    let Value::List(l) = &a[1] else {
        return int(-1);
    };
    let items = l.borrow().to_vec();
    if !(3..=5).contains(&items.len()) {
        return int(-1);
    }
    let mut n = [0i64; 5];
    for (i, slot) in n.iter_mut().enumerate() {
        *slot = match items.get(i) {
            Some(v) => e.nr_chk(v).unwrap_or(-1),
            None => -1,
        };
    }
    if n[0] < 0 || n[1] < 0 || n[2] < 0 {
        return int(-1);
    }
    if charpos {
        // `list2fpos`: the buffer must be loaded; line 0 is the cursor line.
        let id = if n[0] == 0 { e.buf.id } else { n[0] as usize };
        let lnum = if n[1] == 0 {
            e.win.line as i64 + 1
        } else {
            n[1]
        };
        let Some(b) = e.buffer(id).filter(|b| !b.unloaded) else {
            return int(-1);
        };
        let text = b.doc.text();
        n[2] = charidx_to_byteidx(&text.line((lnum as usize).min(text.line_count()) - 1), n[2]) + 1;
    }
    let (lnum, col, curswant) = (
        n[1],
        if n[2] == 0x7fff_ffff {
            0x7fff_ffff
        } else {
            (n[2] - 1).max(0)
        },
        n[4],
    );
    let c: Vec<char> = name.chars().collect();
    if c == ['.'] {
        let last = e.line_count() - 1;
        let line = (lnum as usize).saturating_sub(1).min(last);
        // shortcut: a byte column inside a multibyte character becomes its head cluster (Neovim's setpos keeps the tail byte
        // until mb_adjust), upgrade if positions carry byte columns
        let text = e.buf.doc.text().line(line);
        let byte = col as usize;
        e.win.line = line;
        e.win.col =
            graphemes::col_of(&text, byte.min(text.len())) + byte.saturating_sub(text.len());
        e.win.coladd = n[3].max(0) as usize;
        e.check_cursor_col();
        if curswant >= 0 {
            (e.win.want_col, e.win.want_set) = (curswant as usize - 1, false);
        }
        e.check_cursor_col();
        return int(0);
    }
    if c.len() == 2 && c[0] == '\'' {
        let id = if n[0] == 0 { e.buf.id } else { n[0] as usize };
        let mk = crate::editor::buffers::Mark {
            line: (lnum as usize).saturating_sub(1),
            col: col as usize,
            coladd: n[3].max(0) as usize,
        };
        return int(if e.set_mark_pos(c[1], mk, lnum == 0, id) {
            0
        } else {
            -1
        });
    }
    e.error("E474: Invalid argument");
    int(-1)
}

/// `cursor({lnum}, {col} [, {off}])` and `cursor({list})` (`set_cursorpos`): the cursor goes to the line and byte column; 0, or -1 when the
/// arguments are not usable.
fn f_cursor(e: &mut Editor, a: &[Value]) -> Value {
    set_cursorpos(e, a, false)
}

fn f_setcursorcharpos(e: &mut Editor, a: &[Value]) -> Value {
    set_cursorpos(e, a, true)
}

/// `set_cursorpos`: `cursor()`, and `setcursorcharpos()` with `charcol` (the column a char index of the line).
fn set_cursorpos(e: &mut Editor, a: &[Value], charcol: bool) -> Value {
    let invarg = |e: &mut Editor| {
        e.error("E474: Invalid argument");
        int(-1)
    };
    let (lnum, col, mut curswant, mut coladd): (i64, i64, i64, i64);
    curswant = -1;
    coladd = 0;
    if let Value::List(l) = &a[0] {
        // `list2fpos` without a buffer number: `[lnum, col, off, curswant]`.
        let items = l.borrow().to_vec();
        if !(2..=4).contains(&items.len()) {
            return invarg(e);
        }
        let mut n = [0i64; 4];
        for (i, slot) in n.iter_mut().enumerate() {
            *slot = match items.get(i) {
                // `tv_list_find_nr`: an item that is no Number is -1 (its message given); only the first two make it an error.
                Some(v) => match e.nr_chk(v) {
                    Some(x) => x,
                    None if i < 2 => return invarg(e),
                    None => -1,
                },
                None => -1,
            };
        }
        if n[0] < 0 || n[1] < 0 {
            return invarg(e);
        }
        if charcol {
            // `list2fpos`: line 0 is the cursor line.
            let l = if n[0] == 0 {
                e.win.line
            } else {
                (n[0] as usize).min(e.line_count()) - 1
            };
            n[1] = charidx_to_byteidx(&e.buf.doc.text().line(l), n[1]) + 1;
        }
        (lnum, col) = (n[0], n[1]);
        coladd = n[2].max(0);
        if n[3] >= 0 {
            curswant = n[3];
        }
    } else if a.len() >= 2
        && matches!(a[0], Value::Int(_) | Value::Str(_))
        && matches!(a[1], Value::Int(_) | Value::Str(_))
    {
        let mut l = tv_get_lnum(e, &a[0]);
        if l < 0 {
            let s = e.str_chk(&a[0]).unwrap_or_default();
            e.error(format!("E475: Invalid argument: {s}"));
        } else if l == 0 {
            l = e.win.line as i64 + 1;
        }
        let c = match e.nr_chk(&a[1]) {
            Some(c) => c,
            None if !charcol => return int(-1),
            // `tv_get_number_chk` gave -1, which the char index turns into the first column.
            None => -1,
        };
        // A line below 0 fails below; its text is not read.
        let c = if charcol && l >= 0 {
            charidx_to_byteidx(
                &e.buf.doc.text().line((l as usize).min(e.line_count()) - 1),
                c,
            ) + 1
        } else {
            c
        };
        (lnum, col) = (l, c);
        if let Some(off) = a.get(2) {
            match e.nr_chk(off) {
                Some(n) => coladd = n,
                None => return int(-1),
            }
        }
    } else {
        return invarg(e);
    }
    if lnum < 0 || col < 0 || coladd < 0 {
        return int(-1);
    }
    if lnum > 0 {
        e.win.line = (lnum as usize).min(e.line_count()).saturating_sub(1);
    }
    // The column is a byte index from 1; the cursor holds chars.
    let line = e.buf.doc.text().line(e.win.line);
    let byte = if col == 0x7fff_ffff {
        usize::MAX
    } else {
        (col - 1).max(0) as usize
    };
    // `mb_adjust_cursor`: a byte inside a cluster is the cluster. The raw column past the text is kept for `check_cursor_col`.
    let raw = graphemes::col_of(&line, byte.min(line.len())) + byte.saturating_sub(line.len());
    e.win.col = raw;
    e.win.coladd = coladd as usize;
    e.check_cursor_col();
    if e.win.coladd == 1 && e.win.col < e.line_chars(e.win.line) {
        let ch = e.char_at((e.win.line, e.win.col));
        if ch != '\t' && !ch.is_control() && e.cell_of((e.win.line, e.win.col)).1 > 1 {
            e.win.coladd = 0;
        }
    }
    if curswant >= 0 {
        (e.win.want_col, e.win.want_set) = (curswant as usize - 1, false);
    } else {
        e.win.want_set = true;
    }
    int(0)
}

/// `visualmode([expr])`: the kind of the last Visual selection (`v`, `V` or CTRL-V), empty before any; a true `expr` forgets it
/// until Visual mode ends again.
fn f_visualmode(e: &mut Editor, a: &[Value]) -> Value {
    use crate::editor::VKind;
    let kind = if e.buf.visual_mode_cleared {
        None
    } else {
        e.buf
            .visual_eval
            .or_else(|| e.buf.last_visual.map(|(k, ..)| k))
    };
    // `non_zero_arg`
    if let Some(v) = a.first()
        && matches!(v, Value::Int(n) if *n != 0)
            | matches!(v, Value::Bool(true))
            | matches!(v, Value::Str(s) if !s.is_empty())
    {
        e.buf.visual_mode_cleared = true;
    }
    Value::Str(
        match kind {
            Some(VKind::Char) => "v",
            Some(VKind::Line) => "V",
            Some(VKind::Block) => "\x16",
            None => "",
        }
        .into(),
    )
}

/// `f_changenr`: the number of the change the text is at (`b_u_seq_cur`).
fn f_changenr(e: &mut Editor, _a: &[Value]) -> Value {
    int(e.buf.undo.seq_cur as i64)
}

/// `u_eval_tree`: the changes from `first` to the newer ones, with the alternate branches of each.
fn undo_entries(t: &super::super::undo::UndoTree, first: Option<usize>) -> Value {
    let mut list = Vec::new();
    let mut uhp = first;
    while let Some(id) = uhp {
        let h = &t.headers[id];
        let mut d = DictMap::new();
        d.insert("seq".into(), int(h.seq as i64));
        d.insert("time".into(), int(h.time));
        if t.newhead == Some(id) {
            d.insert("newhead".into(), int(1));
        }
        if t.curhead == Some(id) {
            d.insert("curhead".into(), int(1));
        }
        if h.save_nr > 0 {
            d.insert("save".into(), int(h.save_nr as i64));
        }
        if h.alt_next.is_some() {
            d.insert("alt".into(), undo_entries(t, h.alt_next));
        }
        list.push(Value::dict(d));
        uhp = h.prev;
    }
    Value::list(list)
}

/// `getjumplist([{winnr} [, {tabnr}]])`: `[entries, index]` after `cleanup_jumplist`; an entry is `{lnum, col, coladd, bufnr}` (`col` 0-based).
fn f_getjumplist(e: &mut Editor, a: &[Value]) -> Value {
    let id = match a.first() {
        None => e.win.id,
        Some(w) => {
            // `find_tabwin`: a tab page number other than 1 (or 0) finds none.
            if let Some(t) = a.get(1) {
                let tab = e.nr(t);
                if tab != 0 && tab != 1 {
                    return Value::list(Vec::new());
                }
            }
            match find_win_by_nr_or_id(e, w) {
                Some(id) => id,
                None => return Value::list(Vec::new()),
            }
        }
    };
    let (jumps, idx) = e.with_window(id, |e| {
        e.cleanup_jumplist(true);
        (e.win.jumps.clone(), e.win.jump_idx)
    });
    let mut items = Vec::with_capacity(jumps.len());
    for (buf, mk, _, _fname) in jumps {
        let mut d = DictMap::new();
        for (k, v) in [
            ("lnum", mk.line as i64 + 1),
            ("col", mk.col as i64),
            ("coladd", 0),
            ("bufnr", buf as i64),
        ] {
            d.insert(k.into(), int(v));
        }
        items.push(Value::dict(d));
    }
    Value::list(vec![Value::list(items), int(idx as i64)])
}

/// `f_undotree`: the undo tree of the current buffer or of the one `{buf}` names (`get_buf_arg`: `E158` for none).
fn f_undotree(e: &mut Editor, a: &[Value]) -> Value {
    let mut d = DictMap::new();
    let id = match a.first() {
        None => e.buf.id,
        Some(v) => match e.tv_get_buf(v) {
            Some(id) => id,
            None => {
                let name = e.tv_str(v);
                e.error(format!("E158: Invalid buffer name: {name}"));
                return Value::dict(d);
            }
        },
    };
    let t = &e.buffer(id).expect("tv_get_buf found it").undo;
    for (k, v) in [
        ("synced", i64::from(t.synced)),
        ("seq_last", t.seq_last as i64),
        ("save_last", t.save_nr_last as i64),
        ("seq_cur", t.seq_cur as i64),
        ("time_cur", t.time_cur),
        ("save_cur", t.save_nr_cur as i64),
    ] {
        d.insert(k.into(), int(v));
    }
    d.insert("entries".into(), undo_entries(t, t.oldhead));
    Value::dict(d)
}

fn f_virtcol(e: &mut Editor, a: &[Value]) -> Value {
    let (mut start, mut end) = (0, 0);
    let mut winid = None;
    let mut found = true;
    if a.len() > 2 {
        let id = e.nr(&a[2]);
        match win_id(e, id) {
            Some(id) => winid = Some(id),
            None => found = false,
        }
    }
    let is_cursor_arg = matches!(&a[0], Value::Str(s) if &**s == ".");
    if found && let Some((line, byte)) = var2fpos(e, &a[0], false, winid) {
        let coladd = if is_cursor_arg {
            match winid {
                Some(id) if id != e.win.id => e
                    .windows
                    .iter()
                    .find(|w| w.id == id)
                    .map_or(0, |w| w.coladd),
                _ => e.win.coladd,
            }
        } else {
            0
        };
        let (s, e_) = e.with_window(winid.unwrap_or(e.win.id), |e| {
            let text = e.buf.doc.text().line(line);
            let col = graphemes::col_of(&text, byte.min(text.len()));
            let (s, e_, _) = e.vvcol(line, col, coladd);
            (s, e_)
        });
        // `getvvcol` gives the last cell of the cluster; both are 1-based.
        (start, end) = (s as i64 + 1, e_ as i64);
    }
    // `tv_get_bool(&argvars[1])` is `tv_get_number_chk(tv, NULL)`: -1 (true) after an error.
    if a.len() > 1 && e.nr_chk(&a[1]).unwrap_or(-1) != 0 {
        return Value::list(vec![int(start), int(end)]);
    }
    int(end)
}

/// The line ending of the buffer in bytes (`get_fileformat`): 2 for `dos`.
fn eol_size(e: &Editor) -> i64 {
    if e.buf.opts.fileformat == "dos" { 2 } else { 1 }
}

/// Whether the last line has no line break when written (`!b_p_eol && (b_p_bin || !b_p_fixeol)`).
fn no_last_eol(e: &Editor) -> bool {
    let o = &e.buf.opts;
    !o.endofline && (o.binary || !o.fixendofline)
}

/// `line2byte({lnum})` (`ml_find_line_or_offset`): the byte of the buffer where line `lnum` starts, counting line breaks of
/// 'fileformat'; one past the last line is the size of the buffer, -1 for a line that is not there.
fn f_line2byte(e: &mut Editor, a: &[Value]) -> Value {
    let lnum = tv_get_lnum(e, &a[0]);
    let count = e.line_count() as i64;
    // A buffer that never had a line has no chunk sizes to count with (`ml_chunksize == NULL`).
    if lnum < 1 || lnum > count + 1 || !e.buf.chunks {
        return int(-1);
    }
    let text = e.buf.doc.text();
    let ffdos = eol_size(e) - 1;
    let mut size = if lnum <= count {
        text.line_to_offset(lnum as usize - 1) as i64
    } else {
        text.len() as i64 + 1
    };
    size += ffdos * (lnum - 1);
    if lnum > count && no_last_eol(e) {
        size -= ffdos + 1;
    }
    int(size + 1)
}

/// `byte2line({byte})`: the line that holds byte `byte` (from 1) of the buffer, its line break included; -1 past the end.
fn f_byte2line(e: &mut Editor, a: &[Value]) -> Value {
    let boff = i64::from(e.nr(&a[0]) as i32) - 1;
    if boff < 0 || !e.buf.chunks {
        return int(-1);
    }
    if boff == 0 {
        return int(1);
    }
    let text = e.buf.doc.text();
    let ffdos = eol_size(e) - 1;
    // Line `l` takes its bytes and its line break: `l` CRs of 'fileformat' dos come before its start.
    let l = text.offset_to_line((boff as usize).min(text.len()));
    let start = text.line_to_offset(l) as i64 + ffdos * l as i64;
    let end = text.line_end(l) as i64 + ffdos * l as i64 + 1 + ffdos;
    if boff >= end || boff < start {
        // Inside the CR of 'fileformat' dos of the line before, or past the last line break.
        return int(if boff < start {
            l as i64
        } else if l + 1 < text.line_count() {
            l as i64 + 2
        } else {
            -1
        });
    }
    int(l as i64 + 1)
}

/// `nextnonblank({lnum})`: the first line from `lnum` down that has a char other than a space or a Tab; 0 for none.
fn f_nextnonblank(e: &mut Editor, a: &[Value]) -> Value {
    let count = e.line_count() as i64;
    let mut lnum = tv_get_lnum(e, &a[0]);
    loop {
        if lnum < 0 || lnum > count {
            return int(0);
        }
        // Line 0 is read as line 1 (`ml_get`).
        if !e
            .buf
            .doc
            .text()
            .line(lnum.max(1) as usize - 1)
            .trim_start_matches([' ', '\t'])
            .is_empty()
        {
            return int(lnum);
        }
        lnum += 1;
    }
}

/// `prevnonblank({lnum})`: the first line from `lnum` up that has a char other than a space or a Tab; 0 for none.
fn f_prevnonblank(e: &mut Editor, a: &[Value]) -> Value {
    let mut lnum = tv_get_lnum(e, &a[0]);
    if lnum < 1 || lnum > e.line_count() as i64 {
        return int(0);
    }
    while lnum >= 1
        && e.buf
            .doc
            .text()
            .line(lnum as usize - 1)
            .trim_start_matches([' ', '\t'])
            .is_empty()
    {
        lnum -= 1;
    }
    int(lnum)
}

/// `shiftwidth([{col}])` (`get_sw_value_col`): 'shiftwidth', else the tab stop at virtual column `col` ('vartabstop').
fn f_shiftwidth(e: &mut Editor, a: &[Value]) -> Value {
    let col = match a.first() {
        Some(v) => {
            let col = i64::from(e.nr_chk(v).unwrap_or(-1) as i32);
            if col < 0 {
                return int(0);
            }
            col as usize
        }
        None => 0,
    };
    let o = &e.buf.opts;
    int(if o.shiftwidth != 0 {
        o.shiftwidth
    } else {
        o.tabs_plain().at(col, false)
    } as i64)
}

/// `virtcol2col({winid}, {lnum}, {col})`: the byte index (from 1) of the char at screen column `col` of line `lnum` in the window, the
/// last char past the end; 0 for an empty line, -1 for arguments that name nothing.
fn f_virtcol2col(e: &mut Editor, a: &[Value]) -> Value {
    for (i, v) in a.iter().enumerate() {
        if !e.check_arg(matches!(v, Value::Int(_)), "E1210: Number", i) {
            return int(-1);
        }
    }
    let Some(id) = find_win_by_nr_or_id(e, &a[0]) else {
        return int(-1);
    };
    let lnum = i64::from(e.nr(&a[1]) as i32);
    let screencol = i64::from(e.nr(&a[2]) as i32);
    e.with_window(id, |e| {
        if lnum < 0 || lnum > e.line_count() as i64 || screencol < 0 {
            return int(-1);
        }
        let line = e.buf.doc.text().line((lnum.max(1) - 1) as usize);
        // `vcol2col`: the clusters whose cells end at or before `col - 1`.
        let vcol = screencol - 1;
        let mut off = 0;
        let inl = e.inline_of((lnum.max(1) - 1) as usize);
        for c in graphemes::cells(
            &line,
            0,
            0,
            graphemes::Tabs {
                inl: &inl,
                ..e.buf.opts.tabs()
            },
            e.wrap_w(),
            usize::MAX,
        ) {
            if c.end() as i64 > vcol {
                break;
            }
            off = c.e;
        }
        if off == line.len() {
            if off == 0 {
                return int(0);
            }
            off = graphemes::prev(&line, off);
        }
        int(off as i64 + 1)
    })
}

/// `getcharsearch()`: the last `f`/`F`/`t`/`T` as `{char, forward, until}`.
fn f_getcharsearch(e: &mut Editor, _a: &[Value]) -> Value {
    let cs = e.last_find;
    let mut d = DictMap::new();
    let text: String = cs
        .ch
        .into_iter()
        .chain(cs.tail.chars().iter().copied())
        .collect();
    d.insert("char".into(), Value::Str(text.into()));
    d.insert("forward".into(), int(i64::from(cs.forward)));
    d.insert("until".into(), int(i64::from(cs.until)));
    Value::dict(d)
}

/// `setcharsearch({dict})`: sets what `;` and `,` repeat; a key that is not there is left as it was, an empty `char` forgets it.
fn f_setcharsearch(e: &mut Editor, a: &[Value]) -> Value {
    if !e.check_arg(matches!(a[0], Value::Dict(_)), "E1206: Dictionary", 0) {
        return int(0);
    }
    let Value::Dict(d) = &a[0] else {
        unreachable!("checked above")
    };
    let get = |k: &str| d.borrow().get(k).cloned();
    if let Some(v) = get("char") {
        let c = e.tv_str(&v);
        // (The composing chars of the first cluster go with it, as `lastc_bytes` holds them.)
        let first = graphemes::iter(&c).next().unwrap_or("");
        e.last_find.ch = first.chars().next();
        e.last_find.tail = Default::default();
        for ch in first.chars().skip(1) {
            e.last_find.tail.push(ch);
        }
    }
    if let Some(v) = get("forward") {
        e.last_find.forward = e.nr(&v) != 0;
    }
    if let Some(v) = get("until") {
        e.last_find.until = e.nr(&v) != 0;
    }
    int(0)
}

/// `getmarklist([{buf}])` (`get_global_marks`, `get_buf_local_marks`): the file marks, or the marks of a buffer, as
/// `{mark, pos [, file]}`.
fn f_getmarklist(e: &mut Editor, a: &[Value]) -> Value {
    // `add_mark`: a mark on line 0 (not set) is left out.
    let add = |list: &mut Vec<Value>,
               name: &str,
               mk: Option<crate::editor::buffers::Mark>,
               buf: usize,
               file: Option<String>| {
        let Some(mk) = mk.filter(|m| m.line != super::super::changemarks::GONE) else {
            return;
        };
        let col = if mk.col >= 0x7fff_ffff {
            0x7fff_ffff
        } else {
            mk.col as i64 + 1
        };
        let mut d = DictMap::new();
        d.insert("mark".into(), Value::Str(name.into()));
        d.insert(
            "pos".into(),
            Value::list(vec![
                int(buf as i64),
                int(mk.line as i64 + 1),
                int(col),
                int(0),
            ]),
        );
        if let Some(f) = file {
            d.insert("file".into(), Value::Str(f.into()));
        }
        list.push(Value::dict(d));
    };
    let mut list = Vec::new();
    let Some(v) = a.first() else {
        for m in ('A'..='Z').chain('0'..='9') {
            if let Some(&id) = e.file_mark_owner.get(&m) {
                let Some(b) = e.buffer(id) else { continue };
                // `buflist_nr2name`: a buffer without a name gives an empty one.
                let file = b
                    .path
                    .as_ref()
                    .map(|p| p.display().to_string())
                    .unwrap_or_default();
                add(
                    &mut list,
                    &format!("'{m}"),
                    b.marks.get(&m).copied(),
                    id,
                    Some(file),
                );
            } else if let Some(p) = e.pending_marks.get(&m).cloned() {
                add(&mut list, &format!("'{m}"), Some(p.mark), 0, Some(p.fname));
            }
        }
        return Value::list(list);
    };
    let Some(id) = e.tv_get_buf_emsg(v) else {
        return Value::list(list);
    };
    let pc = e.mark_get('\'');
    let cur = e.buf.id;
    let b = e.buffer(id).expect("tv_get_buf found it");
    for m in 'a'..='z' {
        add(
            &mut list,
            &format!("'{m}"),
            b.marks.get(&m).copied(),
            id,
            None,
        );
    }
    // `''` is the context mark of the current window, in the current buffer.
    add(&mut list, "''", pc, cur, None);
    for m in ['"', '[', ']', '^', '.', '<', '>'] {
        add(
            &mut list,
            &format!("'{m}"),
            b.marks.get(&m).copied(),
            id,
            None,
        );
    }
    Value::list(list)
}

/// `line_count_info`: the bytes, words and chars of `line` up to byte `limit`, with the line break of `eol` bytes when the line
/// ends first. A word ends at white space, as `wc` counts.
fn line_count_info(line: &str, limit: i64, eol: i64) -> (i64, i64, i64) {
    let b = line.as_bytes();
    let (mut i, mut words, mut chars, mut is_word) = (0usize, 0, 0, false);
    // A NUL of the buffer is a line break in Neovim's lines: white space.
    let space = |c: u8| matches!(c, b' ' | b'\t' | b'\n' | 0x0b | 0x0c | b'\r' | 0);
    while (i as i64) < limit && i < b.len() {
        if is_word {
            if space(b[i]) {
                words += 1;
                is_word = false;
            }
        } else if !space(b[i]) {
            is_word = true;
        }
        chars += 1;
        i = graphemes::next(line, i);
    }
    if is_word {
        words += 1;
    }
    let mut bytes = i as i64;
    if bytes < limit && i >= b.len() {
        bytes += eol;
        chars += eol;
    }
    (bytes, words, chars)
}

/// `wordcount()` (`cursor_pos_info` with a dict): the bytes, chars and words of the buffer, and of the text up to the cursor or of
/// the Visual area.
fn f_wordcount(e: &mut Editor, _a: &[Value]) -> Value {
    use crate::editor::{Mode, VKind};
    const MAXCOL: i64 = 0x7fff_ffff;
    let (mut byte_count, mut char_count, mut word_count) = (0i64, 0i64, 0i64);
    let (mut byte_cur, mut char_cur, mut word_cur) = (0i64, 0i64, 0i64);
    let visual = match e.mode {
        Mode::Visual(k) => Some(k),
        _ => None,
    };
    // (`ML_EMPTY`: `setline()` clears it, even with an empty line.)
    if !(e.buf.doc.text().is_empty() && e.buf.undo.empty) {
        let eol = eol_size(e);
        let text = e.buf.doc.text().clone();
        let bytepos = |(l, c): (usize, usize)| (l, graphemes::byte_of(&text.line(l), c) as i64);
        let (mut min, mut max) = ((0, 0), (0, 0));
        let mut block = None;
        if let Some(k) = visual {
            let (a, c) = (bytepos(e.anchor), bytepos((e.win.line, e.win.col)));
            (min, max) = if a < c { (a, c) } else { (c, a) };
            if e.sel_exclusive() && max.1 > 0 {
                max.1 -= 1;
            }
            if k == VKind::Block {
                block = Some(e.block_oparg(super::super::block::BOp::Yank));
            }
        }
        let last = text.line_count();
        let (cur_line, cur_byte) = bytepos((e.win.line, e.win.col));
        for l in 0..last {
            let line = text.line(l);
            if let Some(k) = visual
                && l >= min.0
                && l <= max.0
            {
                let (s, len): (&str, i64) = match k {
                    VKind::Block => {
                        let op = block.as_ref().expect("made above");
                        let bd = super::super::block::block_prep(
                            &line,
                            e.buf.opts.tabs(),
                            e.wrap_w(),
                            op,
                            false,
                            false,
                        );
                        (
                            &line[bd.textcol..bd.textcol + bd.textlen],
                            bd.textlen as i64,
                        )
                    }
                    VKind::Line => (&line, MAXCOL),
                    VKind::Char => {
                        let start = if l == min.0 { min.1 } else { 0 };
                        let end = if l == max.0 {
                            max.1 - start + 1
                        } else {
                            MAXCOL
                        };
                        (&line[(start as usize).min(line.len())..], end)
                    }
                };
                let (b, w, c) = line_count_info(s, len, eol);
                (byte_cur, word_cur, char_cur) = (byte_cur + b, word_cur + w, char_cur + c);
                if l + 1 == last && no_last_eol(e) && (s.len() as i64) < len {
                    byte_cur -= eol;
                }
            } else if visual.is_none() && l == cur_line {
                let (b, w, c) = line_count_info(&line, cur_byte + 1, eol);
                (word_cur, char_cur) = (word_count + w, char_count + c);
                byte_cur = byte_count + b;
            }
            let (b, w, c) = line_count_info(&line, MAXCOL, eol);
            (byte_count, word_count, char_count) = (byte_count + b, word_count + w, char_count + c);
        }
        if no_last_eol(e) {
            byte_count -= eol;
        }
    }
    let mut d = DictMap::new();
    let what = if visual.is_some() { "visual" } else { "cursor" };
    for (k, v) in [
        ("words", word_count),
        ("chars", char_count),
        ("bytes", byte_count),
    ] {
        d.insert(k.into(), int(v));
    }
    for (k, v) in [
        ("bytes", byte_cur),
        ("chars", char_cur),
        ("words", word_cur),
    ] {
        d.insert(format!("{what}_{k}").into(), int(v));
    }
    Value::dict(d)
}

pub(super) fn f_getreg(e: &mut Editor, a: &[Value]) -> Value {
    let name = match a.first() {
        Some(v) => match e.str_chk(v) {
            Some(s) => s,
            None => return int(0),
        },
        None => String::new(),
    };
    let regname = name.chars().next().unwrap_or('"');
    let mut return_list = false;
    let mut strval = false;
    if a.len() > 1 {
        let Some(n) = e.nr_chk(&a[1]) else {
            return int(0);
        };
        strval = n != 0;
        if let Some(l) = a.get(2) {
            let Some(n) = e.nr_chk(l) else { return int(0) };
            return_list = n != 0;
        }
    }
    // `get_reg_contents`: `=` is its expression with `kGRegExprSrc`, and one item as a List (`get_reg_wrap_one_line`).
    if regname == '=' {
        let text = if strval {
            e.regs.expr_line.clone()
        } else {
            e.reg('=').map(|r| r.text)
        };
        return match (text, return_list) {
            (None, true) => Value::list(Vec::new()),
            (t, true) => Value::list(vec![Value::Str(t.unwrap_or_default().into())]),
            (t, false) => Value::Str(t.unwrap_or_default().into()),
        };
    }
    let reg = e.reg_contents(regname);
    if return_list {
        let Some(r) = reg else {
            return Value::list(Vec::new());
        };
        let mut lines: Vec<&str> = r.text.split('\n').collect();
        if matches!(r.kind, crate::editor::registers::RegKind::Line) && lines.last() == Some(&"") {
            lines.pop();
        }
        return Value::list(lines.into_iter().map(|l| Value::Str(l.into())).collect());
    }
    Value::Str(reg.map_or_else(String::new, |r| r.text).into())
}

/// `feedkeys({keys} [, {mode}])`: with 'x' the keys run now, as typed with 't' (an unfinished command or Insert mode ends as
/// with Esc, as in `:normal`).
// shortcut: the flags 'L' and 'c' do nothing; with '!' (no `ex_normal_busy`) Insert mode or a command line still ends when the keys run out, where Neovim waits for typed keys, when someone needs a mapping or a key that is not run at once
fn f_feedkeys(e: &mut Editor, a: &[Value]) -> Value {
    let Some(keys) = e.str_chk(&a[0]) else {
        return int(0);
    };
    let flags = a.get(1).and_then(|v| e.str_chk(v)).unwrap_or_default();
    let keys = crate::editor::parse::text_keys(&keys);
    let (noremap, typed) = (flags.contains('n'), flags.contains('t'));
    if flags.contains('x') {
        let mut all: Vec<_> = std::mem::take(&mut e.scripts.feedq)
            .into_iter()
            .map(|k| k.0)
            .collect();
        if flags.contains('i') {
            all.splice(0..0, keys);
        } else {
            all.extend(keys);
        }
        // `n`: the keys are not mapped.
        e.keys_noremap = noremap;
        // `!`: not `ex_normal_busy` (`nvim_feedkeys`).
        let dangerous = usize::from(flags.contains('!'));
        e.exec_dangerous += dangerous;
        if typed {
            e.run_typed_keys(&all);
        } else {
            e.run_keys_untyped(&all);
        }
        e.exec_dangerous -= dangerous;
        e.keys_noremap = false;
    } else {
        // The keys wait in the typeahead: they run when the command that is running is done (`run_feedq`).
        let keys = keys.into_iter().map(|k| (k, noremap, typed));
        if flags.contains('i') {
            e.scripts.feedq.splice(0..0, keys);
        } else {
            e.scripts.feedq.extend(keys);
        }
    }
    int(0)
}

/// `getregtype([regname])`: `v`, `V`, or Ctrl-V and the width of a block; an empty String for a register that was
/// never set or is not valid (`get_reg_type`, `format_reg_type`).
pub(super) fn f_getregtype(e: &mut Editor, a: &[Value]) -> Value {
    let empty = || Value::Str("".into());
    let name = match a.first() {
        Some(v) => match e.str_chk(v) {
            Some(s) => s,
            None => return empty(),
        },
        None => String::new(),
    };
    let regname = name.chars().next().unwrap_or('"');
    // Registers that always hold text of no particular shape.
    if matches!(
        regname,
        '%' | '#' | '=' | ':' | '/' | '.' | '\x06' | '\x10' | '\x17' | '\x01' | '_'
    ) {
        return Value::Str("v".into());
    }
    if !(regname.is_ascii_alphanumeric() || matches!(regname, '"' | '-' | '*' | '+')) {
        return empty();
    }
    use crate::editor::registers::RegKind;
    Value::Str(match e.reg(regname).map(|r| r.kind) {
        Some(RegKind::Line) => "V".into(),
        Some(RegKind::Char) => "v".into(),
        Some(RegKind::Block(w)) => crate::rc::format(format_args!("\x16{}", w.wrapping_add(1))),
        None => "".into(),
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn the_table_has_no_duplicate_and_every_arity_is_sane() {
        let mut seen = std::collections::HashSet::new();
        for f in FUNCS {
            assert!(seen.insert(f.name), "{} twice", f.name);
            assert!(f.min <= f.max, "{}", f.name);
        }
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn str2nr_reads_the_base_asked_for() {
        assert_eq!(str2nr_base("0x1F", 16, false), 31);
        assert_eq!(str2nr_base("0x1F", 10, false), 0);
        assert_eq!(str2nr_base("101", 2, false), 5);
        assert_eq!(str2nr_base("1'000", 10, true), 1000);
        assert_eq!(str2nr_base("77", 8, false), 63);
    }

    /// What Neovim cannot be asked in a golden case: it ends the oracle (`:x`), exits with an error status (a length
    /// that `xmemdupz` cannot allocate), or keeps the bytes of a cut char (strings are valid UTF-8 here).
    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn what_the_oracle_cannot_record() {
        let mut e = crate::editor::tests::ed("");
        let mut eval = |s: &str| e.eval_text(s).expect("evaluates");
        // The largest length is clipped to the string (Neovim exits with status 1 here).
        assert_eq!(eval("strpart('abc', 1, 9223372036854775807)"), "bc");
        assert_eq!(
            eval("strpart(1, 9223372036854775807, 9223372036854775807)"),
            ""
        );
        // The smallest start wraps in C's arithmetic into the whole string (Neovim agrees).
        assert_eq!(eval("strpart('abc', -9223372036854775807-1)"), "abc");
        // A cut inside a char: Neovim keeps the byte (`<a9>`), rim has U+FFFD.
        assert_eq!(eval("strpart('é😀', 1)"), "\u{fffd}😀");
        // `foreach()` takes a command: `x` is `:x` (write and quit) in Neovim; here it is run as a command too.
        assert_eq!(eval("string(foreach([7], 'let g:seen = v:val'))"), "[7]");
        assert_eq!(eval("g:seen"), "7");
        // `sort()` calls Neovim's C library `qsort`; the golden corpus `sort` checks the messages one by one. Here: a Float is
        // 0 as a number, so both come first.
        e.command("let g:r = string(sort([3, 1.5, 2, 9, 4.5, 8, 7, 6, 5], 'N'))");
        assert_eq!(
            e.eval_text("g:r").expect("set"),
            "[1.5, 4.5, 2, 3, 5, 6, 7, 8, 9]"
        );
    }
}
