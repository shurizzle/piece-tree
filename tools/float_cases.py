#!/usr/bin/env python3
"""Writes the corpus `float`: floating windows (`nvim_open_win()`, `nvim_win_set_config()`, `nvim_win_get_config()`, `nvim_win_close()`,
`nvim_win_hide()`): the errors of the config, what `nvim_win_get_config()` gives back, the window list (`winnr()`, `win_getid()`,
`getwininfo()`, `win_gettype()`), the places of floats (`anchor`, `zindex`, a float kept inside the screen, `relative` `win` and `cursor`;
what the screen shows is recorded from the same cases by `tools/float_oracle.py`), `Ctrl+W w`/`W`/`p` with floats that cannot be focused or are hidden, `:close`, `:quit`, `:only`, window addresses (`$`, `.`, `%` of a
user command) over floats with no number, the
events of opening and closing, and editing in a float.

Usage: python3 -I tools/float_cases.py > crates/rim/src/editor/script/cases/float.vim (record it with `tools/vimscript_oracle.py`)."""
import random, sys

SCREEN = '"SCREEN'

HELP = [
    # (rim's intro is not Neovim's.)
    "set nonu noru nosc shm+=I",
    "function! T(e) abort",
    "  try",
    "    let r = eval(a:e)",
    "    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])",
    "  catch",
    "    call add(g:log, [a:e, '!!', v:exception])",
    "  endtry",
    "endfunction",
    "function! X(c) abort",
    "  try",
    "    exe a:c",
    "  catch",
    "    call add(g:log, [a:c, '!!', v:exception])",
    "  endtry",
    "endfunction",
    "function! Wins() abort",
    "  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})",
    "endfunction",
    "function! Info(w) abort",
    "  let i = getwininfo(a:w)",
    "  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})",
    "endfunction",
    "let g:ev = []",
    "let g:log = []",
    "function! L(...) abort",
    "  call add(g:log, a:000)",
    "endfunction",
    "function! Out() abort",
    "  for l in g:log",
    "    echo l",
    "  endfor",
    "endfunction",
    "for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']",
    "  exe 'autocmd ' . e . ' * call add(g:ev, \"' . e . ':\" . expand(\"<abuf>\") . \":\" . expand(\"<amatch>\"))'",
    "endfor",
]

# Configs that `nvim_open_win()` refuses, and some it takes.
BAD = [
    "{'relative':'editor','row':'x','col':1,'width':3,'height':2}",
    "{'relative':'editor','row':1,'col':1,'width':3,'height':2,'zindex':'a'}",
    "{'relative':'editor','row':1,'col':1,'width':3,'height':2,'focusable':'a'}",
    "{'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':'xx'}",
    "{'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':''}",
    "{'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':3}",
    "{'relative':'foo','row':1,'col':1,'width':3,'height':2}",
    "{'row':1,'col':1,'width':3,'height':2}",
    "{'relative':'editor','row':1,'width':3,'height':2}",
    "{'relative':'editor','col':1,'width':3,'height':2}",
    "{'relative':'editor','row':1,'col':2,'height':2}",
    "{'relative':'editor','row':1,'col':2,'width':3}",
    "{'relative':'editor','row':1,'col':2,'width':0,'height':2}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':-1}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'single','title':'t','title_pos':'x'}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'single','footer':'t','footer_pos':'mid'}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'title_pos':'left'}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'footer_pos':'left'}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'bad'}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['a','b','c']}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[]}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['ab']}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['','a']}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[1]}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[[]]}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[[1]]}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':3}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':[]}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':[3]}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'foo':1}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':'foo'}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'external':1}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'zindex':0}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'vertical':1}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'split':'left'}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'win':'x'}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'bufpos':3}",
    "{'relative':'win','row':1,'col':2,'width':3,'height':2,'win':99}",
    "{'relative':'win','bufpos':[1],'width':3,'height':2}",
    "{'width':3,'height':2,'win':1000}",
    "{'external':1,'width':3,'height':2}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'noautocmd':'x'}",
    "{'relative':'editor','row':1.5,'col':2.7,'width':3,'height':2}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':''}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':'MINIMAL'}",
    "{'relative':'EDITOR','row':1,'col':2,'width':3,'height':2,'anchor':'se'}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':'t'}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'none','title':'t','title_pos':'right'}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[['x','Search'],'y']}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['a','','b','']}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'shadow'}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'solid','title':[['a','Search'],['b']],'footer':'ft','footer_pos':'center'}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'focusable':0,'mouse':1,'hide':1,'fixed':1,'zindex':7}",
    "{'relative':'cursor','row':1,'col':0,'width':4,'height':1}",
    "{'relative':'win','row':0,'col':0,'width':4,'height':1}",
    "{'relative':'win','win':1000,'row':2,'col':3,'width':4,'height':1,'border':'double'}",
    "{'relative':'laststatus','row':-1,'col':0,'width':4,'height':1}",
    "{'relative':'tabline','row':1,'col':0,'width':4,'height':1}",
    "{'relative':'editor','row':1,'col':2,'width':3,'height':2,'_cmdline_offset':4}",
]
OPEN_ARGS = ["0, 0, 3", "'x', 0, {}", "99, 0, {}", "0, 'x', {}", "0, [], {}", "0, 1, {'relative':'editor','row':0,'col':0,'width':1,'height':1}"]

# Reconfigurations of a float (and of a window of the layout).
SET = [
    "{'row':3}", "{'col':3}", "{'width':5}", "{'height':4}", "{'relative':'editor','row':4,'col':6}", "{'relative':'cursor','row':0,'col':0}",
    "{'relative':'win','row':1,'col':1}", "{'border':'none'}", "{'border':'rounded'}", "{'border':['x',['y','Search']]}", "{'border':'shadow'}",
    "{'border':3}", "{'title':'yy'}", "{'title':''}", "{'title':'z','title_pos':'center'}", "{'footer':'f','footer_pos':'right'}",
    "{'noautocmd':1}", "{'noautocmd':0}", "{'zindex':90}", "{'hide':1}", "{'hide':0}", "{'focusable':0}", "{'style':'minimal'}", "{'anchor':'SE'}",
    "{'anchor':'NE','relative':'editor','row':2,'col':20}", "{'win':1000}", "{'relative':'win','win':-1,'row':0,'col':0}",
    # (Not `split` or `vertical`: rim does not move a window into the layout.)
    "{'external':1}", "{'title_pos':'left'}", "{'width':-3}", "{'fixed':1}", "{'mouse':0}", "{'bufpos':[0,0]}",
]

TEXTS = [["alpha", "beta", "gamma", "delta", "epsilon"], ["one two three four five six seven eight nine ten eleven twelve"], ["a\tb", "日本語の文", "x"], [""]]
FTEXT = ["['one', 'two']", "['wide 日本語', \"tab\\there\"]", "[]", "['a', 'b', 'c', 'd', 'e', 'f']", "['abcdefghijklmnopqrstuvwxyz0123456789']"]
BORDERS = ["", "'none'", "'single'", "'double'", "'rounded'", "'solid'", "'bold'", "'shadow'", "['+','-','+','|']", "['','=','','']", "[['*','Search'],'~']",
           "['a','b','c','d','e','f','g','h']", "['','','','|']"]
TITLES = ["", "'Title'", "'a very long title that does not fit'", "[['Ti','Search'],['tle']]", "[['日本','Error']]", "'x'"]
POS = ["", "left", "center", "right"]


def scr(r0, r1, c0, c1):
    """The place where the screen is read: by `tools/float_oracle.py`, through a UI of Neovim (what its terminal shows, the floats composed
    over the windows), not by `screenstring()` (which reads the grid under a cell). The corpus `float` leaves it out."""
    return [SCREEN, "call L(win_getid(), winline(), wincol())"]


def cfg(rnd, rel=None):
    rel = rel or rnd.choice(["editor", "editor", "editor", "win", "cursor"])
    d = {"relative": f"'{rel}'", "row": str(rnd.choice([0, 1, 2, 5, 10, 18, 21, 30, -2])), "col": str(rnd.choice([0, 1, 3, 10, 40, 70, 79, 90, -3])),
         "width": str(rnd.choice([1, 3, 6, 10, 20, 40, 85])), "height": str(rnd.choice([1, 2, 3, 5, 8, 30]))}
    if rnd.random() < 0.4:
        d["anchor"] = "'%s'" % rnd.choice(["NW", "NE", "SW", "SE"])
    b = rnd.choice(BORDERS)
    if b:
        d["border"] = b
        if rnd.random() < 0.5:
            t = rnd.choice(TITLES)
            if t:
                d["title"] = t
                p = rnd.choice(POS)
                if p:
                    d["title_pos"] = f"'{p}'"
        if rnd.random() < 0.3:
            d["footer"] = rnd.choice(TITLES[1:])
            p = rnd.choice(POS)
            if p:
                d["footer_pos"] = f"'{p}'"
    if rnd.random() < 0.3:
        d["zindex"] = str(rnd.choice([1, 40, 50, 60, 150, 250]))
    if rnd.random() < 0.2:
        d["style"] = "'minimal'"
    if rnd.random() < 0.15:
        d["focusable"] = "0"
    if rnd.random() < 0.1:
        d["fixed"] = "1"
    return "{" + ",".join(f"'{k}':{v}" for k, v in d.items()) + "}"


def setup(rnd):
    b = HELP + ["call setline(1, [%s])" % ", ".join('"%s"' % l.replace("\t", "\\t") for l in rnd.choice(TEXTS))]
    if rnd.random() < 0.3:
        b.append(rnd.choice(["split", "vsplit", "split | vsplit", "botright split"]))
    if rnd.random() < 0.3:
        b.append("normal! G$")
    b.append("let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, %s)" % rnd.choice(FTEXT))
    # (`bufload()` gives `BufEnter` and `BufWinEnter` in Neovim, not in rim.)
    b.append("let g:ev = []")
    return b


def errors_case(rnd):
    b = setup(rnd)
    for c in rnd.sample(BAD, 6):
        b.append('call T("nvim_open_win(0, 0, %s)")' % c.replace('"', '\\"'))
        b.append('call T("nvim_win_get_config(winnr(\'$\') > 1 ? win_getid(winnr(\'$\')) : 0)")')
    b.append('call T("nvim_open_win(%s)")' % rnd.choice(OPEN_ARGS))
    b += ["call L(Wins())", "call L(g:ev)"]
    return b


def screen_case(rnd):
    b = setup(rnd)
    n = rnd.choice([1, 1, 2, 3])
    for i in range(n):
        enter = rnd.choice(["0", "0", "1"])
        b.append("let g:w%d = nvim_open_win(%s, %s, %s)" % (i, rnd.choice(["0", "g:fb"]), enter, cfg(rnd)))
    b += scr(1, 23, 1, 80) if rnd.random() < 0.3 else scr(1, 12, 1, 40)
    b.append("call L(Wins())")
    b += ["call L(map(range(%d), {_, i -> Info(get(g:, 'w' . i))}))" % n]
    return b


def set_case(rnd):
    b = setup(rnd)
    b.append("let g:w = nvim_open_win(g:fb, %s, %s)" % (rnd.choice(["0", "1"]), cfg(rnd)))
    b.append("call L(Info(g:w))")
    for s in rnd.sample(SET, 4):
        target = rnd.choice(["g:w", "g:w", "g:w", "0", "1000"])
        b.append('call T("nvim_win_set_config(%s, %s)")' % (target, s))
        b.append('call T("nvim_win_get_config(%s)")' % target)
        b.append("call L(Info(g:w))")
    if rnd.random() < 0.5:
        b += scr(1, 14, 1, 50)
    b.append("call L(Wins())")
    return b


NAV = ["wincmd w", "wincmd W", "wincmd p", "2wincmd w", "3wincmd w", "9wincmd w", "wincmd t", "wincmd b", "close", "quit", "only", "only!", "hide",
       "2close", "$close", "call nvim_win_close(g:w0, 0)", "call nvim_win_close(g:w1, 1)", "call nvim_win_hide(g:w0)", "call nvim_win_close(0, 0)",
       "call nvim_win_hide(0)", "call nvim_win_close(1000, 0)", "split", "vsplit", "new", "wincmd x", "wincmd o", "call win_gotoid(g:w0)",
       "call win_gotoid(g:w1)", "call nvim_win_set_config(g:w0, {'hide':1})", "call nvim_win_set_config(g:w1, {'focusable':0})", "enew", "bnext",
       "normal! ix", "set modified", "call setline(1, 'changed')", "edit #", "buffer 1"]


def nav_case(rnd):
    b = setup(rnd)
    n = rnd.choice([1, 2, 2, 3])
    for i in range(n):
        c = "{'relative':'editor','row':%d,'col':%d,'width':10,'height':3%s}" % (i * 4 + 1, i * 12 + 2, rnd.choice(["", "", ",'focusable':0", ",'hide':1", ",'border':'single'"]))
        b.append("let g:w%d = nvim_open_win(%s, %s, %s)" % (i, rnd.choice(["0", "g:fb"]), rnd.choice(["0", "0", "1"]), c))
    if n < 2:
        b.append("let g:w1 = 0")
    b.append("let g:ev = []")
    b.append("call L(win_getid(), Wins())")
    for cmd in rnd.sample(NAV, 5):
        b.append('call X(%s)' % repr(cmd))
        b.append("call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())")
    b.append("call L(g:ev)")
    return b


EDIT = ["ihello\\<Esc>", "Gdd", "ggyyp", "A more\\<Esc>", "jjj", "10j", "\\<C-E>", "\\<C-D>", "G", "zt", "x", "o\\<CR>\\<CR>\\<CR>new\\<Esc>", "u"]


def edit_case(rnd):
    b = setup(rnd)
    b.append("call setbufline(g:fb, 1, map(range(1, 30), 'printf(\"line %d\", v:val)'))")
    c = cfg(rnd, "editor")
    b.append("let g:w = nvim_open_win(g:fb, 1, %s)" % c)
    keys = "".join(rnd.sample(EDIT, 3))
    b.append('silent call feedkeys("%s", "xt")' % keys)
    b.append("call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))")
    b += scr(1, 23, 1, 80) if rnd.random() < 0.3 else scr(1, 12, 1, 50)
    return b


WINHL = ["Normal:Search", "EndOfBuffer:", "NormalFloat:Visual", "LineNr:Error,CursorLineNr:Search", "Search:IncSearch", "Normal:Search,EndOfBuffer:",
         "NonText:Error", "Normal:", "Visual:Error", "Folded:Search", "WinSeparator:Error", "Normal:NoSuchGroup", "EndOfBuffer:Normal",
         "Normal", ":Search", "Normal:Se arch", "Normal:Search,", "a:b:c", "Normal:Search,,LineNr:Error", ""]


def winhl_case(rnd):
    """'winhighlight' of the windows of the layout and of floats: its value, its errors and what the screen draws."""
    b = setup(rnd)
    b.append(rnd.choice(["set nu", "set nu cul", "set list", "set hls | let @/ = 'a'", "", ""]))
    if rnd.random() < 0.5:
        b.append("let g:w = nvim_open_win(g:fb, %s, %s)" % (rnd.choice(["0", "1"]), cfg(rnd, "editor")))
    for _ in range(rnd.randint(1, 3)):
        v = rnd.choice(WINHL)
        cmd = rnd.choice(["set", "setlocal", "setglobal"])
        if rnd.random() < 0.3 and "g:w" in "".join(b):
            b.append("call X(\"call setwinvar(g:w, '&winhl', '%s')\")" % v)
        else:
            b.append("call X(%s)" % repr("%s winhl=%s" % (cmd, v.replace(" ", "\\ "))))
        b.append("call L(&winhl, &l:winhl, &g:winhl)")
    if rnd.random() < 0.3:
        b.append(rnd.choice(["split", "vsplit", "wincmd w"]))
        b.append("call L(&winhl)")
    b += scr(1, 23, 1, 80) if rnd.random() < 0.3 else scr(1, 12, 1, 40)
    return b


WINHL2 = ["Normal:Search", "NormalFloat:Visual", "FloatBorder:Error", "Error:Search", "WinSeparator:Error", "Normal:", "CursorLine:Search",
          "CursorLineNr:Error,LineNr:Search", "Search:IncSearch", "VertSplit:Error", "Title:Error", "FloatTitle:Search"]


def winhl2_case(rnd):
    """'winhighlight' over the groups of a `border` given with the chars, the separators of 'laststatus' 3 and the cursor line of
    'rightleft'."""
    b = setup(rnd)
    kind = rnd.choice(["border", "border", "laststatus", "rightleft"])
    if kind == "border":
        groups = rnd.choice([["Error", "Search"], ["Search"], ["NormalFloat", "Error"], ["Title"]])
        chars = ["[%s, %s]" % (repr(c), repr(rnd.choice(groups))) if rnd.random() < 0.7 else repr(c) for c in "abcdefgh"]
        title = rnd.choice(["", ",'title':'T'", ",'title':[['Ti','Error']]", ",'footer':'F'"])
        b.append(rnd.choice(["set nu cul", "set cul", ""]))
        b.append("let g:w = nvim_open_win(g:fb, %s, {'relative':'editor','row':%d,'col':%d,'width':%d,'height':%d,'border':[%s]%s})"
                 % (rnd.choice(["0", "1"]), rnd.randint(1, 6), rnd.randint(2, 30), rnd.randint(4, 12), rnd.randint(2, 4), ",".join(chars), title))
        target = "g:w"
    elif kind == "laststatus":
        b.append("set laststatus=3")
        b.append(rnd.choice(["vsplit", "split | vsplit", "vsplit | split", "vsplit | vsplit"]))
        target = None
    else:
        b.append("set rightleft " + rnd.choice(["nu cul", "cul", "nu rnu cul"]))
        if rnd.random() < 0.5:
            b.append("vsplit")
        target = None
    for _ in range(rnd.randint(1, 2)):
        v = rnd.choice(WINHL2)
        if target and rnd.random() < 0.6:
            b.append("call X(\"call setwinvar(g:w, '&winhl', '%s')\")" % v)
        else:
            b.append("call X(%s)" % repr("%s winhl=%s" % (rnd.choice(["set", "setlocal"]), v)))
        b.append("call L(&winhl, &l:winhl)")
    if kind != "border" and rnd.random() < 0.5:
        b.append("wincmd w")
    b += scr(1, 23, 1, 80)
    return b


# Cases written out: 'winhighlight' over the groups a `border` names (directly and through a link), a separator of 'laststatus' 3 of a
# window that is not the first, the cursor line of a 'rightleft' window that is not current.
FIXED = [
    ["let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':2,'col':4,'width':8,'height':2,'border':[['a','Error'],['b','Error'],['c','Search'],'d','e','f','g','h']})",
     "call setwinvar(g:w, '&winhl', 'Error:Search')"],
    ["let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':3,'col':10,'width':8,'height':2,'border':[['a','FloatTitle'],['b','Title'],'c','d','e','f','g','h'],'title':'T'})",
     "setlocal winhl=Title:Error"],
    ["set laststatus=3", "vsplit | split", "wincmd w", "setlocal winhl=WinSeparator:Error"],
    ["set laststatus=3", "split | vsplit", "wincmd l", "setlocal winhl=Normal:Search"],
    ["set rightleft nu cul", "vsplit", "setlocal winhl=Normal:Search,CursorLine:Error", "wincmd w"],
    ["set rightleft cul", "let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':2,'col':20,'width':12,'height':3,'border':'single'})",
     "setlocal winhl=CursorLine:Search"],
    # `{hl-to}` `Normal`: a group of the namespace that links to `Normal`, an attribute other than the default colors.
    ["set hls cul | let @/ = 'a'", "set winhl=Search:Normal"],
    ["set hls cul | let @/ = 'a'", "set winhl=Normal:Normal"],
    ["set hls cul nu | let @/ = 'a'", "set winhl=CursorLine:Normal,LineNr:Normal"],
    ["set hls | let @/ = 'a'", "set winhl=EndOfBuffer:Normal"],
    ["let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':2,'col':4,'width':8,'height':2,'border':'single'})",
     "call setwinvar(g:w, '&winhl', 'NormalFloat:Normal,FloatBorder:Normal')"],
    # The cursor line over a group whose background is only a `gui` one, with no 'winhighlight'; a float over the cursor line.
    ["hi Search ctermfg=NONE ctermbg=NONE guibg=Red", "set hls cul | let @/ = 'a'"],
    ["hi X ctermfg=1 guibg=Blue", "set cul | match X /e/"],
    ["hi Search ctermfg=NONE ctermbg=NONE guibg=Red", "set hls cul | let @/ = 'a'",
     "let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':4,'width':8,'height':2,'border':'single'})"],
]


# Window addresses with floats that have no number (`focusable` 0, `hide`): `$` counts only those with a number for `:quit` and the
# `%` of a user command, all the windows for the other commands (`current_win_nr`); `.` is 0 in a window with no number.
ADDR = ["$close", "$hide", "$quit", "$quit!", ".close", "+close", "-close", "$wincmd w", "4close", "5close", "9close", "4quit", "3hide",
        "Wr", "%Wr", "$Wr", ".Wr", "+Wr", "2,$Wr", "Wd", "$Wd", "Wc", "$Wc", "windo call L('windo', win_getid())", "$only", "2only",
        "call win_gotoid(g:w0)", "call win_gotoid(g:w1)", "wincmd w"]


def addr_case(rnd):
    b = setup(rnd)
    b += ["command! -addr=windows -range Wr call L('Wr', <line1>, <line2>, <count>, <range>)",
          "command! -addr=windows -range=% Wd call L('Wd', <line1>, <line2>, <count>, <range>)",
          "command! -addr=windows -count Wc call L('Wc', <line1>, <line2>, <count>, <range>)"]
    n = rnd.choice([2, 2, 3])
    for i in range(n):
        c = "{'relative':'editor','row':%d,'col':%d,'width':10,'height':3%s}" % (i * 4 + 1, i * 12 + 2, rnd.choice(["", ",'focusable':0", ",'focusable':0", ",'hide':1"]))
        b.append("let g:w%d = nvim_open_win(%s, %s, %s)" % (i, rnd.choice(["0", "g:fb"]), rnd.choice(["0", "0", "1"]), c))
    b.append("let g:ev = []")
    b.append("call L(win_getid(), Wins())")
    for cmd in rnd.sample(ADDR, 5):
        b.append('call X(%s)' % repr(cmd))
        b.append("call L(win_getid(), winnr(), winnr('$'), bufnr(), Wins())")
    return b


def fixed_case(lines):
    b = HELP + ['call setline(1, ["alpha beta", "gamma", "delta"])', "let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two', 'three'])"]
    return b + lines + scr(1, 23, 1, 80)


def all_cases():
    """The cases as lists of lines; `SCREEN` marks where the screen is read."""
    rnd = random.Random(11)
    kinds = [errors_case] * 3 + [screen_case] * 6 + [set_case] * 4 + [nav_case] * 4 + [edit_case] * 2
    cases = [rnd.choice(kinds)(rnd) + ["call Out()"] for _ in range(400)]
    # 'winhighlight', from a generator of its own: the cases above stay as they were.
    rnd = random.Random(12)
    cases += [winhl_case(rnd) + ["call Out()"] for _ in range(120)]
    # 'winhighlight' over explicit border groups, 'laststatus' 3 and 'rightleft'.
    rnd = random.Random(13)
    cases += [winhl2_case(rnd) + ["call Out()"] for _ in range(60)]
    cases += [fixed_case(c) + ["call Out()"] for c in FIXED]
    # Window addresses over floats with no number (0.13 `current_win_nr`, `win_find_nr`).
    rnd = random.Random(14)
    cases += [addr_case(rnd) + ["call Out()"] for _ in range(60)]
    return cases


def screens():
    """The scripts of `tools/float_oracle.py`: each case up to where it reads the screen (nothing it runs before that echoes)."""
    return [c[:c.index(SCREEN)] for c in all_cases() if SCREEN in c]


def main():
    print('\n"---\n'.join("\n".join(l for l in c if l != SCREEN) for c in all_cases()))


if __name__ == "__main__":
    main()
