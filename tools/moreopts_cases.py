#!/usr/bin/env python3
"""Writes the corpus of the options ported from Neovim 0.13.0 that `:set` did not know (`moreopts`): their values, errors,
`&opt`, `:setlocal`, `:set all` and what they change. The argument picks a batch; none writes all of them.

    python3 -I tools/moreopts_cases.py > crates/rim/src/editor/script/cases/moreopts.vim

Record it with `tools/vimscript_oracle.py`.
"""
import sys

# `is_option_hidden`: immutable, without a variable.
HIDDEN = [
    ('aleph', 'al', 'num', '224'), ('browsedir', 'bsdir', 'str', ''), ('compatible', 'cp', 'bool', '0'),
    ('edcompatible', 'ed', 'bool', '0'), ('guioptions', 'go', 'str', ''), ('guitablabel', 'gtl', 'str', ''),
    ('guitabtooltip', 'gtt', 'str', ''), ('hkmap', 'hk', 'bool', '0'), ('hkmapp', 'hkp', 'bool', '0'),
    ('imcmdline', 'imc', 'bool', '0'), ('imdisable', 'imd', 'bool', '0'), ('insertmode', 'im', 'bool', '0'),
    ('isprint', 'isp', 'str', '@,161-255'), ('mouseshape', 'mouses', 'str', ''), ('opendevice', 'odev', 'bool', '0'),
    ('pastetoggle', 'pt', 'str', ''), ('prompt', None, 'bool', '1'), ('remap', None, 'bool', '1'),
    ('termencoding', 'tenc', 'str', ''), ('terse', None, 'bool', '0'),
]


def case(lines):
    return '\n'.join(lines)


def try_(cmd):
    return f'try | {cmd} | catch | call add(g:r, v:exception) | endtry'


def hidden():
    out = []
    for name, short, kind, dflt in HIDDEN:
        n = short or name
        if kind == 'bool':
            other = '0' if dflt == '1' else '1'
            cmds = [f'set {name}', f'set no{name}', f'set inv{n}', f'set {n}!', f'set {name}&', f'setlocal {n}<',
                    f'let &{name} = {dflt}', f'let &{name} = {other}', f'let &l:{n} = {other}', f'set {name}=1']
        elif kind == 'num':
            cmds = [f'set {name}={dflt}', f'set {n}=225', f'set {name}+=0', f'set {name}+=1', f'set {name}&',
                    f'let &{name} = {dflt}', f'let &{name} = 1', f'let &{name} += 1', f'set no{name}']
        else:
            cmds = [f'set {name}={dflt}', f'set {n}=x', f'set {name}+=', f'set {name}+=y', f'set {name}&',
                    f"let &{name} = '{dflt}'", f"let &{name} = 'z'", f"let &{name} .= ''", f'set no{name}']
        for c in cmds:
            out.append(case([
                'let g:r = []',
                try_(c),
                f"echo g:r execute('set {name}?') string(&{name}) string(&g:{name})",
            ]))
        out.append(case([
            f"echo string(nvim_get_option_info2('{name}', {{}}))",
            f"echo getcompletion('{name[:-1]}', 'option')",
            f"echo execute('filter /^{name}$/ set all')",
            f"call feedkeys(\":set {name[:-1]}\\<C-A>\\<C-B>\\\"\\<CR>\", 'tx')",
            "echo histget(':', -1)",
        ]))
    out.append(case(['set noterse nocp remap aleph=224 isp=@,161-255', "echo execute('filter /^[acipr]/ set')"]))
    return out


def vstr(s):
    """A Vim string in double quotes."""
    return '"' + s.replace('\\', '\\\\').replace('"', '\\"').replace('\t', '\\t') + '"'


def edit(opts, lines, cmds, extra=()):
    """A buffer, options, commands (Ex lines or keys typed with `feedkeys()`), then the text and the cursor."""
    out = ['set nonu noru nosc', f"call setline(1, [{', '.join(vstr(l) for l in lines)}])", 'normal! gg0']
    out += [o for o in opts if o]
    for c in cmds:
        out.append(f"silent call feedkeys(\"{c[1:]}\", 'xt')" if c.startswith('!') else c)
    out.append("echo getline(1, '$') line('.') col('.') virtcol('.')")
    out += list(extra)
    return case(out)


def gdefault():
    out = []
    text = ['a a a', 'b a a', 'a']
    subs = [['s/a/x/'], ['s/a/x/g'], ['s/a/x/gg'], ['%s/a/x/'], ['%s/a/x/g'], ['s/a/x/', '&'], ['s/a/x/g', '&&'],
            ['s/a/x/', 'normal! j&'], ['s/a/x/g', 'normal! jg&'], ['s/a/x/', '~'], ['s/a/y/g', '2&&'], ['s/a/x/i'],
            ['s/A/x/I'], ['s/a/x/gi'], ['%s/a/x/n', 'echo v:statusmsg'], ['%s/a/x/gn', 'echo v:statusmsg'],
            ['s/a/x/e'], ['s/a/x/&'], ['s/a/x/g', '%s//y/&'], ['call search("a")', 's//x/'], ['s/a/\\=submatch(0) . "!"/'],
            ['s/a/x/ 2'], ['s/a/x/g 2'], ['s/a/x/r'], ['let @/ = "b"', 's/a/x/', 's/z/y/g', '~&']]
    for gd in ['set nogd', 'set gd', 'setglobal gd']:
        for s in subs:
            out.append(edit([gd], text, s, ["echo &gd &g:gd"]))
    for c in ['set gdefault?', 'set gd!', 'set invgd', 'setlocal gd', 'let &gd = 1', 'let &l:gd = 1', 'set gd&']:
        out.append(case(['let g:r = []', try_(c), "echo g:r execute('set gd?') &gd &g:gd"]))
    return out


def joinspaces():
    out = []
    texts = [['a.', 'b'], ['a?', 'b'], ['a!', 'b'], ['a. ', 'b'], ['a.)', 'b'], ['a', ')b'], ['a.', '  b'], ['a.', ''],
             ['a.', ')b'], ['x.', 'y.', 'z'], ['a.\t', 'b'], ['\u65e5\u3002', 'b'], ['a.', '\u65e5'], ['a,', 'b'],
             ['a.', '\tb'], ['', 'b'], ['a .', 'b']]
    cmds = [['!J'], ['!3J'], ['!gJ'], ['join'], ['join!'], ['%join'], ['!VjJ'], ['!VjgJ'], ['!Ji\\<Esc>'],
            ['!gqip'], ['!J.']]
    for js in ['set nojs', 'set js']:
        for cpo in ['', 'set cpo+=j']:
            for fo in ['', 'set fo+=M', 'set fo+=B']:
                for t in texts:
                    for c in cmds:
                        if (cpo or fo) and c not in (['!J'], ['%join']):
                            continue
                        out.append(edit([js, cpo, fo], t + ['last.', 'end'], c))
    return out


def tildeop():
    out = []
    text = ['abc Def ghi', 'XyZ w\u00e9', 'last']
    keys = ['~', '3~', '~w', '~~', '2~~', '~$', '3~l', '~iw', '~w.', '~wj.', 'v~', 'vj~', '\\<C-V>jl~', '~j', '~~.', '2~w',
            '~w2.', '~e', '~gg', 'j~G', 'g~w', 'g~~', 'wg~iw', '~0', '$~0', 'w~b', '~fD', 'x~w', '~\\<Esc>', '"a~w',
            'ewdw0~w', '~wb.', '~w$.', '4~']
    for top in ['set notop', 'set top']:
        for k in keys:
            out.append(edit([top], text, ['!' + k], ["echo getpos(\"'[\") getpos(\"']\") &top"]))
    for c in ['set top', 'set tildeop!', 'set top&', 'setlocal top', 'let &top = 1']:
        out.append(case(['let g:r = []', try_(c), "echo g:r execute('set tildeop?') &top &g:top"]))
    return out


def shiftround():
    out = []
    text = ['   a', '\t  b', '      c', 'x', '', '\t\t d']
    cmds = [['!>>'], ['!<<'], ['!3>>'], ['!>j'], ['!Vj>'], ['!V2>'], ['!jV3<'], ['>'], ['>>'], ['<'], ['%>'], ['%<<'],
            ['!j>>.'], ['!A\\<C-T>\\<Esc>'], ['!A\\<C-D>\\<Esc>'], ['!jA\\<C-T>\\<C-T>\\<Esc>'],
            ['!jjA\\<C-D>\\<C-D>\\<Esc>'], ['!i\\<C-T>\\<Esc>'], ['!jjjA0\\<C-D>\\<Esc>'], ['!>ip'],
            ['!\\<C-V>2j>'], ['!\\<C-V>2j<']]
    for sr in ['set nosr', 'set sr']:
        for ind in ['set sw=4', 'set sw=3', 'set sw=0 ts=4', 'set sw=4 et', 'set sw=0 vts=2,4,8', 'set sw=3 vts=4 et',
                    'set sw=0 sts=2 vsts=3']:
            for c in cmds:
                out.append(edit([sr, ind], text, c))
    return out


def preserveindent():
    out = []
    text = ['\t  a', '  \t b', '    \tc', ' \t \tx', '\t\ty']
    cmds = [['!>>'], ['!<<'], ['!3>>'], ['!5<<'], ['!jA\\<C-T>\\<Esc>'], ['!jjA\\<C-D>\\<Esc>'],
            ['!3jI\\<C-T>\\<C-D>\\<C-D>\\<Esc>'], ['%>'], ['%<'], ['!yyj]p'], ['!yy3j[p'], ['!jyyk]P'],
            ['setl inde=4', '!=G'], ['setl inde=indent(v:lnum)+2', '!==j=='], ['set tw=5', '!gqj'],
            ['!jA x y z\\<CR>w\\<Esc>'], ['set ai', '!oq\\<Esc>'], ['set ai', '!jjOq\\<Esc>']]
    for pi in ['set nopi', 'set pi', 'setl pi']:
        for ind in ['set ts=8 sw=4', 'set ts=4 sw=2 et', 'set ts=4 sw=4 noet', 'set vts=3,5 sw=0', 'set ts=8 sw=8 sts=4']:
            for c in cmds:
                out.append(edit([pi, ind], text, c, ["echo &pi &l:pi"]))
    return out


def smartindent():
    out = []
    texts = [['  if (x) {', 'end'], ['  foo;', 'end'], ['  if x', 'end'], ['\tfor (;;)', 'end'], ['#define X', '  y'],
             ['  a {', '    b', '  }'], ['  }', 'end'], ['{', '}'], ['  else', 'b'], ['    x = (1,', '2'],
             ['  # x', '  y'], ['  /* c {', 'x'], ['  // a {', 'x'], ['  foo bar', 'end'], ['', 'z']]
    keys = ['A\\<CR>x\\<Esc>', 'ox\\<Esc>', 'Ox\\<Esc>', 'o}\\<Esc>', 'o{\\<Esc>', 'O{\\<Esc>', 'O}\\<Esc>',
            'o#x\\<Esc>', 'A\\<CR>}\\<Esc>', 'jO#\\<Esc>', '$i\\<CR>\\<Esc>', 'o\\<Esc>', 'ccx}\\<Esc>',
            'cc}\\<Esc>', 'S#\\<Esc>', 'R\\<CR>x\\<Esc>', 'gR\\<CR>x\\<Esc>', 'jo }\\<Esc>']
    opts = ['set si sw=4', 'set si sw=2 et', 'set si ai sw=4', 'set si cin sw=4', 'set si inde=0 sw=4',
            'set si sw=0 ts=4 sr', 'set si cinw=foo,bar sw=4', 'set nosi ai sw=4', 'set si sw=4 fo+=ro']
    for o in opts:
        for t in texts:
            for k in keys:
                out.append(edit([o], t, ['!' + k]))
    for o in ['set si sw=4 tw=8', 'set si ai sw=4 tw=8 fo+=c com=b://', 'set si ci sw=4 tw=8']:
        for t in [['  if x {', 'e'], ['  // a {', 'e'], ['\t foo', 'e']]:
            for k in ['A x y z w\\<Esc>', 'A ab cd ef\\<CR>}\\<Esc>', 'A\\<CR>ab cd ef gh\\<Esc>']:
                out.append(edit([o], t, ['!' + k]))
    for c in ['set si', 'set si!', 'setlocal si', 'setglobal si', 'set si&', 'let &si = 1', 'set ci', 'setl ci', 'set ci&']:
        out.append(case(['let g:r = []', try_(c), "echo g:r execute('set si? ci?') &si &l:si &g:si &ci &l:ci &g:ci"]))
    return out


def copyindent():
    out = []
    texts = [['\t  a', 'b'], ['  \t b', 'x'], [' \t \tx', ''], ['        y', 'z'], ['\t\t  // c', 'w'],
             ['  \t{', 'q']]
    keys = ['ox\\<Esc>', 'Ox\\<Esc>', 'A\\<CR>x\\<Esc>', 'o\\<C-T>x\\<Esc>', 'o\\<C-D>x\\<Esc>',
            'A\\<CR>\\<CR>x\\<Esc>', '$i\\<CR>\\<Esc>', 'R\\<CR>x\\<Esc>', 'gR\\<CR>x\\<Esc>',
            'jox\\<Esc>', 'o{\\<CR>x\\<Esc>', 'A x y z w\\<Esc>', 'o  x\\<Esc>']
    opts = ['set ai ci ts=8 sw=4', 'set ai ci ts=8 sw=4 et', 'set ai ci ts=4 sw=4 pi', 'set ai ci si sw=4',
            'set ai noci ts=8 sw=4', 'set ci cin sw=4', 'set ai ci vts=3,5 sw=0', 'set ai ci sw=4 tw=6',
            'set ai ci sw=4 fo+=ro', 'set ai ci et sts=2 sw=2', 'set ai ci et cin sw=4',
            'set ai ci inde=indent(v:lnum-1)+&pi*3', 'set ai noci inde=indent(v:lnum-1)+&pi*3']
    for o in opts:
        for t in texts:
            for k in keys:
                out.append(edit([o], t, ['!' + k]))
    return out


def magic():
    """'magic' where Neovim reads p_magic: the end of a pattern (`skip_regexp`), `&` and `~` of a replacement, file patterns."""
    out = []
    text = ['a/b ab', 'b a', 'a.b axb']
    cmds = [['s/a/[&]/'], ['s/a/[\\&]/g'], ['s/a/x/', 's/b/[~]/'], ['s/a/x/', 's/b/[\\~]/'], ['s/a/x~/', '2s/b/~/'],
            ['s/a\\/b/[&]/'], ['s#a/b#[&]#'], ['s/[/]/=/'], ['g/[/]/s/b/X/'], ['/a.b/s//[&]/'], ['s/a/x/', '&'],
            ['s/a/~&/', '%&&'], ['s/b/x/', 'normal! jg&'], ['s/a/\\=submatch(0) . "~&"/'], ['2;/x/s/b/[&]/'],
            ['s/a/[\\&]/', '2s'], ['s/b/~~/']]
    for m in ['set magic', 'set nomagic']:
        for c in cmds:
            # Under 'nomagic' the pattern of this `:g` is a lone `[`: a literal in Vim, an invalid Rust regex in rim (whose
            # patterns are Rust regexes); `s/[/]/=/` still covers where 'nomagic' ends such a pattern.
            if m == 'set nomagic' and c == ['g/[/]/s/b/X/']:
                continue
            out.append(edit([m], text, c, ['echo &magic']))
        for c in ['s/a/[&]/', 's/a/[\\&]/', 's?a?[&]?']:
            out.append(case([m, f"echo substitute('a/b', 'a', '{c[2:-1].split(c[1])[1]}', '')",
                             f"echo fnamemodify('a/b', ':{c}')"]))
        out.append(case([m, 'edit a.b', 'edit axb', 'edit ab', 'let g:r = []', try_('buffer a.b'), 'echo g:r bufname()',
                         "echo getcompletion('a.b', 'buffer') getcompletion('a*', 'buffer')", 'args a.b axb ab',
                         'argdelete a.b', 'echo argv()', '%bwipeout!']))
    for c in ['set magic?', 'set nomagic', 'set magic!', 'setlocal nomagic', 'let &magic = 0', 'set magic&']:
        out.append(case(['let g:r = []', try_(c), "echo g:r execute('set magic?') &magic &g:magic", 'set magic']))
    return out


# Replacements of `:s` and `substitute()` (`regtilde`, `vim_regsub_both`).
REGSUB = ['[&]', '[\\&]', '[\\0]', '[\\1]', '[\\9]', '\\u&', '\\U&x\\Ey', '\\L&', '\\l&', '\\u\\L&', '\\U\\l&z',
          '\\L\\u&', '\\U&\\e&', '\\uxy', '\\Uxy\\lZ', '\\r', 'x\\ry', '\\n', 'x\\ty', '\\\\', '\\/', '\\b', '$1',
          '${0}', '$$', '$&', '\\z', '\\x41', '\\u', '\\e', '\\U', '\\Uß&', '\\u\\é', '\\é', 'é\\u&', '\\Ué', '~',
          '\\~', '[&&]', '&\\r&', '\\U\\r&', '\\u\\\\&', '\\\\&', 'a\\']


def regsub():
    out = []
    text = ['abc dbe', '\u00e9b\u00df be', 'x\\y b']
    pats = ['b', 'b.', '.', '^', '$', '[\\\\]']
    for m in ['set magic', 'set nomagic']:
        for r in REGSUB:
            # rim's patterns are Rust regexes: `.` and `[` are atoms whatever 'magic' is, so 'nomagic' takes the patterns that
            # mean the same in both.
            for pat in pats if m == 'set magic' else ['b', '^', '$']:
                for fl in ['', 'g']:
                    if fl and pat in ('^', '$'):
                        continue
                    out.append(edit([m, 's/zz/P~Q/e'], text, [f'%s/{pat}/{r}/{fl}e'], ['echo &magic']))
            rv = r.replace("'", "''")
            out.append(case([m, f"echo substitute('abc dbe', 'b', '{rv}', 'g')",
                             f"echo substitute('\u00e9b\u00df', '.', '{rv}', 'g')",
                             f"echo fnamemodify('abc/b', ':gs?b?{rv}?')"]))
    # A backslash before a typed CR puts the CR in the line (`do_sub`), where rim breaks the line by design: a CR is always a
    # line end (docs/design/decisions.md). Only the CR that breaks the line is a case.
    for r in ['x\\ry']:
        out.append(edit([], text, [f'execute "s/b/{r}/"']))
    for k in ['!:s/b/[\\\\u&]/gc\\ryn', '!:%s/b./\\\\U&/c\\ryya', '!:s/b/x/\\r:s/c/[~]/c\\ry']:
        out.append(edit([], text, [k]))
    return out


# Options of group (2) with their values and errors: (name, short, kind, values tried).
GROUP2 = [
    ('fileignorecase', 'fic', 'bool', []), ('cdhome', 'cdh', 'bool', []), ('paste', None, 'bool', []),
    ('casemap', 'cmp', 'str', ['internal', 'keepascii', 'internal,keepascii', '', 'x', 'internal,internal']),
    ('maxfuncdepth', 'mfd', 'num', ['1', '0', '-1', '1000']), ('maxcombine', 'mco', 'num', ['1', '7', '-1', '0']),
    ('regexpengine', 're', 'num', ['0', '1', '2', '3', '-1']), ('helpheight', 'hh', 'num', ['0', '5', '-1']),
    ('synmaxcol', 'smc', 'num', ['0', '10', '-1']),
    ('splitkeep', 'spk', 'str', ['cursor', 'screen', 'topline', 'x', 'screen,topline']),
    ('errorbells', 'eb', 'bool', None), ('mousetime', 'mouset', 'num', ['0', '200', '-1']),
    ('writedelay', 'wd', 'num', ['0', '3', '-5']), ('maxmempattern', 'mmp', 'num', ['0', '5000', '-1']),
    ('emoji', 'emo', 'bool', None), ('ambiwidth', 'ambw', 'str', ['single', 'double', 'x', '', 'single,double']),
    ('keywordprg', 'kp', 'str', [':Man', 'man\\ -s', '', ':help!', '$XKP']), ('lazyredraw', 'lz', 'bool', None),
    ('mousemoveevent', 'mousemev', 'bool', None),
]


def values():
    """Values, errors and `&opt` of the options of group (2); 'fileignorecase' is set first (its default is the system's)."""
    out = []
    for name, short, kind, vals in GROUP2:
        n = short or name
        if kind == 'bool':
            cmds = [f'set {name}', f'set no{name}', f'set inv{n}', f'set {n}!', f'setlocal {n}', f'let &{name} = 1',
                    f'let &{name} = 0', f'set {name}=1']
        else:
            cmds = [f'set {name}={v}' for v in vals] + [f'set {n}&', f'setlocal {n}<', f'set {name}+=1' if kind == 'num'
                                                        else f'set {name}+=keepascii', f'set no{name}']
        for c in cmds:
            out.append(case([
                'set nofic', 'let g:r = []',
                try_(c),
                f"echo g:r execute('set {name}?') string(&{name}) string(&g:{name})",
                'set nopaste',
            ]))
    out.append(case(["echo execute('set casemap? maxfuncdepth? maxcombine? regexpengine? helpheight? synmaxcol? cdhome?')",
                     *(f"echo execute('filter /^{n}$/ set all')" for n in ('cmp', 'mfd', 'casemap', 'cdhome', 'paste'))]))
    return out


def paste():
    """What 'paste' turns off and gives back (`did_set_paste`), and what it stops: mappings, abbreviations, formatting,
    indenting, `InsertCharPre`."""
    out = []
    show = "echo &tw &wm &sts &ai &et &vsts &sm &sta &ru &paste"
    for pre in [[], ['set tw=20 wm=3 sts=4 ai et vsts=2 sm sta ru'], ['setlocal tw=7 sts=3', 'setglobal tw=9 noai']]:
        out.append(case(pre + [show, 'set paste', show, 'set paste', show, 'set nopaste', show, 'echo &g:tw &g:sts']))
        out.append(case(pre + ['new', 'setlocal tw=5 et', 'set paste', show, 'wincmd p', show, 'setlocal tw=33',
                               'set nopaste', show, 'wincmd p', show]))
        out.append(case(pre + ['set paste', 'new', show, 'set nopaste', show, 'enew', show]))
        out.append(case(pre + ['set paste', 'set tw=11 ai', 'set nopaste', show, 'set paste!', show, 'set invpaste',
                               show]))
    out.append(case(['let &paste = 1', 'echo &tw &paste', 'let &paste = 0', 'echo &paste', 'setlocal paste',
                     'echo &paste &l:paste', 'set nopaste']))
    text = ['  if (x) {', 'abc']
    for p in ['set nopaste', 'set paste']:
        out.append(edit([p, 'inoremap ab XY', 'cnoremap ab ZW'], text,
                        ['!Aab\\<Esc>', '!:let g:c = "ab"\\<CR>'], ['echo g:c', 'set nopaste']))
        out.append(edit([p, 'iabbrev foo bar', 'cabbrev foo bar'], text,
                        ['!A foo \\<Esc>', '!:let g:c = "foo "\\<CR>'], ['echo g:c', 'set nopaste']))
        out.append(edit([p, 'set tw=12 fo=tcq'], text, ['!Gox xxxx yyyy zzzz wwww\\<Esc>'], ['set nopaste']))
        out.append(edit([p, 'set fo+=r', 'set comments=://'], ['// abc'], ['!A\\<CR>x\\<Esc>'], ['set nopaste']))
        out.append(edit([p, 'set cindent'], text, ['!ox;\\<CR>}\\<Esc>'], ['set nopaste']))
        out.append(edit([p, 'set smartindent'], text, ['!o{\\<CR>x\\<Esc>'], ['set nopaste']))
        out.append(edit([p, 'set indentexpr=8'], text, ['!ox\\<Esc>'], ['set nopaste']))
        out.append(edit([p, 'let g:n = 0', 'autocmd InsertCharPre * let g:n += 1'], text, ['!Axyz\\<Esc>'],
                        ['echo g:n', 'set nopaste']))
        out.append(edit([p, 'set ai'], ['  ab', '    cd'], ['!o\\<C-X>\\<C-L>\\<C-X>\\<C-L>\\<Esc>'], ['set nopaste']))
        out.append(edit([p, 'set cindent'], ['int f()', '{', 'x;', '}'], ['2,4>', '!3Gddp'], ['set nopaste']))
    return out


def maxfuncdepth():
    out = []
    fn = ['function! F(n)', '  return a:n <= 0 ? 0 : 1 + F(a:n - 1)', 'endfunction']
    for v in ['3', '10', '100', '250']:
        for d in ['2', '9', '99', '240']:
            out.append(case(fn + [f'set mfd={v}', 'let g:r = []', try_(f'echo F({d})'), 'echo g:r']))
    out.append(case(['set mfd=300', 'let g:r = []', 'let g:n = 0',
                     try_('execute repeat("execute ", 220) . "let g:n = 1"'), 'echo g:r g:n']))
    out.append(case(['set mfd=10', 'let g:r = []', 'let g:n = 0',
                     try_('execute repeat("execute ", 150) . "let g:n = 1"'), 'echo g:r g:n']))
    return out


def cdhome():
    """`:cd` without a name: home with 'cdhome', the directory shown without (`ex_pwd`)."""
    out = []
    for o in ['set cdh', 'set nocdh']:
        for c in ['cd', 'lcd', 'tcd', 'chdir']:
            out.append(case([o, 'let g:d = getcwd()', 'let g:pre = []',
                             "autocmd DirChangedPre * call add(g:pre, v:event.directory ==# $HOME)",
                             f"let g:m = execute('{c}')", "echo g:m ==# \"\\n\" . g:d getcwd() ==# $HOME g:pre",
                             'execute "cd" fnameescape(g:d)']))
        out.append(case([o, 'let g:d = getcwd()', "let g:p = chdir('')", 'echo g:p ==# g:d getcwd() ==# $HOME',
                         'execute "cd" fnameescape(g:d)']))
    return out


def casemap():
    out = []
    for o in ['internal,keepascii', 'internal', 'keepascii', '']:
        out.append(case([f'set cmp={o}', "echo toupper('abcxyz') tolower('ABCXYZ') toupper('a1b') tolower('Q-r')",
                         "echo 'abc' ==? 'ABC' 'xY' =~? 'Xy' matchstr('ABC', '\\cb')"]))
    return out


def fileignorecase():
    """'fileignorecase' where Neovim reads p_fic: buffer names, autocommand patterns, `:.`, the longest common text of
    file names, the argument list, `rename()`."""
    out = []
    for o in ['set fic', 'set nofic']:
        out.append(case([o, 'edit Foo.txt', 'edit bar.txt', "echo bufnr('foo.txt') bufnr('FOO') bufnr('Bar')",
                         'let g:r = []', try_('buffer FOO.TXT'), "echo g:r bufname()", '%bwipeout!']))
        out.append(case([o, 'let g:n = 0', 'autocmd BufEnter *.TXT let g:n += 1', 'autocmd BufEnter A* let g:n += 10',
                         'edit a.txt', 'edit A.TXT', 'echo g:n', "echo exists('#BufEnter#*.txt')", '%bwipeout!']))
        out.append(case([o, "echo fnamemodify(toupper(getcwd()) . '/x', ':.') ==# 'x'",
                         "echo fnamemodify(getcwd() . '/x', ':.')"]))
        out.append(case([o, "call writefile([], 'Abc1')", "call writefile([], 'abd2')", "call writefile([], 'ABE3')",
                         "call feedkeys(\":e a\\<C-L>\\<C-B>\\\"\\<CR>\", 'tx')", "echo histget(':', -1)",
                         "call feedkeys(\":e A\\<Tab>\\<C-B>\\\"\\<CR>\", 'tx')", "echo histget(':', -1)",
                         "echo glob('a*', 0, 1) getcompletion('a', 'file')"]))
        out.append(case([o, 'args x.txt X.TXT y.txt', 'argdedupe', 'echo argv()', 'argdelete X.txt', 'echo argv()']))
        out.append(case([o, "call writefile(['a'], 'Ren')", "echo rename('Ren', 'REN') rename('Ren', 'Ren')",
                         "echo readdir('.', {n -> n =~? '^ren'})", "echo readfile('REN') readfile('Ren')"]))
    return out


SPK_TEXTS = {
    'short': 'call setline(1, map(range(1, 100), "\\"l\\" . v:val"))',
    'wrapped': 'call setline(1, map(range(1, 100), "repeat(\\"w\\", (v:val * 37) % 170 + 1)"))',
}
# Every window: number, top line, bottom line, height, row; then the cursor of the current one and the first window by id.
SPK_SHOW = ("echo map(getwininfo(), {_, w -> [w.winnr, w.topline, w.botline, w.height, w.winrow]}) "
            "winline() line('.') line('w0') line('w$') line('.', win_getid(1)) line('w0', win_getid(1)) "
            "line('w$', win_getid(1))")
SPK_STEPS = [
    ['split'], ['belowright split'], ['new', 'wincmd p'], ['vsplit', 'split'], ['split', 'resize 5'],
    ['split', 'resize +4', 'wincmd j', 'resize 3'], ['split', 'wincmd j', 'close'], ['split', 'close'],
    ['split', 'split', 'only'], ['split', 'wincmd j', 'quit'], ['set cmdheight=6', 'set cmdheight=1'],
    ['split', 'set cmdheight=8', 'wincmd j', 'set cmdheight=1'], ['split', 'wincmd =', 'wincmd _'],
    ['split', 'set laststatus=0', 'set laststatus=2'], ['set laststatus=0', 'split', 'close'],
    ['split', '3wincmd -', '2wincmd +'], ['split', "call win_move_statusline(1, 4)", "call win_move_statusline(1, -7)"],
    ['split', 'wincmd j', 'wincmd k', 'wincmd j'], ['split', 'tabnew', 'tabprevious'],
    ['split', 'set noequalalways', 'split', 'wincmd j', 'close'], ['set splitbelow', 'split', 'wincmd k'],
    ['split', 'wincmd x'], ['split', 'wincmd J', 'wincmd K'], ['split', 'set showtabline=2', 'set showtabline=1'],
    ['split', 'wincmd j', 'execute "normal! 60G"', 'wincmd k'], ['split', 'resize 3', 'normal! j', 'wincmd j'],
]
SPK_STARTS = ['normal! 30Gzt', 'normal! 30Gzb', 'normal! 50Gzz', 'normal! G', 'normal! 40GztL', 'normal! 40GzbH']


def splitkeep():
    """'splitkeep': the windows keep their text (`screen`) or their top line (`topline`) when the layout changes
    (`win_fix_scroll`), the cursor moves into the window when it is entered (`win_fix_cursor`), `line()` of another window."""
    out = []
    for spk in ['cursor', 'screen', 'topline']:
        for text in SPK_TEXTS:
            for start in SPK_STARTS:
                for steps in SPK_STEPS:
                    lines = ['set nosol', SPK_TEXTS[text], f'set splitkeep={spk}', start, 'redraw', SPK_SHOW]
                    for st in steps:
                        lines += [st, SPK_SHOW, 'redraw', SPK_SHOW]
                    out.append(case(lines))
        # 'scrolloff', the jump list of `win_fix_cursor`, Insert mode.
        for so in ['0', '5', '999']:
            out.append(case(['set nosol', SPK_TEXTS['short'], f'set splitkeep={spk} so={so}', 'normal! 50Gzt',
                             'redraw', 'split', 'redraw', SPK_SHOW, 'wincmd j', SPK_SHOW, "echo getjumplist()[0][-1:]",
                             'resize 4', 'redraw', SPK_SHOW, 'wincmd k', SPK_SHOW]))
        out.append(case(['set nosol', SPK_TEXTS['short'], f'set splitkeep={spk}', 'normal! 50Gzt', 'redraw',
                         "call feedkeys(\":split\\<CR>ix\\<C-O>:resize 4\\<CR>\\<Esc>\", 'tx')", SPK_SHOW]))
        # `<Cmd>` keeps Insert mode: the text scrolls to the cursor instead (`win_fix_cursor(false)`).
        out.append(case(['set nosol', SPK_TEXTS['short'], f'set splitkeep={spk}', 'normal! 50Gzt', 'redraw',
                         "call feedkeys(\":split\\<CR>ix\\<Cmd>resize 4\\<CR>\\<Esc>\", 'tx')", SPK_SHOW]))
        # Setting it syncs the previous heights (`did_set_splitkeep`).
        out.append(case(['set nosol', SPK_TEXTS['short'], 'normal! 40Gzt', 'split', 'redraw',
                         f'set splitkeep={spk}', 'resize 3', 'redraw', SPK_SHOW, 'set splitkeep=cursor', 'resize 9',
                         f'set splitkeep={spk}', 'wincmd j', 'redraw', SPK_SHOW]))
    return out


WIDTH_CHARS = [r'\U1F600', r'\U1F321', r'\U1F170', r'\u2764', r'\u2764\ufe0f', r'\U1F321\ufe0f', r'\u00a1', r'\u2502',
               r'\U1F1EE\U1F1F9', r'\u231a', r'\u00e9', r'\u2026', r'\u00b7', r'\U1F3FB', r'\u03b1', r'\U1F004']
# Commands run in turn after the defaults, each in `execute "..."` (a Vim string: `\u` escapes).
WIDTH_SETS = [
    [r'set ambw=double fcs=vert:\u2502'], [r'set fcs=vert:\u2502', 'set ambw=double'],
    [r'set lcs=tab:\u00a1\u00a1', 'set ambw=double'], ['set ambw=double', r'set lcs=tab:\u00a1\u00a1'],
    [r'set fcs=eob:\U1F321'], ['set noemoji', r'set fcs=eob:\U1F321', 'set emoji'],
    ['set noemoji', r'set fcs=eob:\U1F321', 'let &emoji = 1'], [r'set lcs=eol:\u2026', 'set ambw=double'],
    [r'set lcs=eol:\u2026', r'let &ambw = \"double\"'], [r'set lcs=space:\u00b7', 'set ambw=double', 'set ambw=single'],
    [r'setlocal fcs=fold:\u00b7', 'set ambw=double'], ['set ambw=double noemoji', 'set emoji ambw=single'],
    # `check_chars_options` looks at the local values of every window of every tab page.
    ['split', r'setlocal lcs=eol:\u2026', 'wincmd w', 'set ambw=double', 'only'],
    ['split', r'setlocal fcs=fold:\u00b7', 'wincmd w', 'let &ambw = \\"double\\"', 'only'],
    ['tabnew', r'setlocal fcs=vert:\u2502', 'tabprevious', 'set ambw=double', 'tabonly'],
    ['set noemoji', 'tabnew', r'setlocal lcs=eol:\U1F321', 'tabprevious', 'set emoji', 'let &emoji = 1', 'tabonly'],
    ['split', r'setlocal lcs=eol:\u2026 fcs=fold:\u00b7', 'wincmd w', r'set lcs=eol:\u00b7 ambw=double', 'only'],
]


def widths():
    """'ambiwidth' and 'emoji': the cells of chars (`utf_char2cells`, `utf_ClusterInfo`), `E834`/`E835` against 'listchars' and
    'fillchars'."""
    out = []
    chars = ', '.join(f'"{c}"' for c in WIDTH_CHARS)
    for o in ['emoji', 'noemoji']:
        for a in ['single', 'double']:
            out.append(case([f'set {o} ambw={a}', f'let g:s = [{chars}]',
                             "echo map(copy(g:s), 'strwidth(v:val)') map(copy(g:s), 'strdisplaywidth(v:val)')",
                             'call setline(1, join(g:s, "x"))', 'normal! $', "echo virtcol('.') col('.') virtcol('$')",
                             'set ambw& emoji&']))
    for cmds in WIDTH_SETS:
        out.append(case(['let g:r = []', *(try_(f'execute "{c}"') for c in cmds),
                         'echo g:r &fcs &lcs &ambw &emoji', 'set fcs& lcs& ambw& emoji&']))
    return out


def keywordprg():
    """`K` (`nv_ident`, `nv_K_getcmd`): an Ex command with the count and the escaped word, the errors; 'keywordprg' global-local.
    (No `:help` cases: rim has no help; a program runs in a `:terminal` in Neovim, so only its errors are here.)"""
    out = []
    rec = 'command! -nargs=* -count KP let g:k += [[<q-args>, <count>]]'
    text = ['foo bar-baz q|x', '  a%b "c" #d', '--- ...', 'élan x', '   ']
    keys = ['K', '3K', 'wK', '$K', 'jK', 'j$K', '2jK', '2j0K', '3jK', 'veK', 'v$K', 'VK', 'vjK', '0vK', '2j0vlK', 'j0v4lK',
            'jfavfcK', 'j0lvK', '2jK', 'dK', '"aK']
    for k in keys:
        for kp in ['set kp=:KP', 'setlocal kp=:KP\\ x']:
            out.append(edit([rec, 'let g:k = []', kp], text, [f'!{k}'],
                            ['echo g:k v:errmsg mode()', 'set kp&', 'setlocal kp<']))
    # Only the errors given before the program or `:help` runs (white space up to the end of the line: `*skipwhite(ptr) == NUL`): rim has neither `:terminal` nor help files.
    for kp, k in [('set kp=echo', '2j0vlK'), ('set kp=man', '2j0vlK'), ('set kp=man\\ -s', '2j0vlK'),
                  ('set kp=:help', '5G0vlK'), ('setlocal kp=:he', '5G0vlK'), ('set kp=', '5G0vlK')]:
        out.append(edit(['let v:errmsg = ""', kp], text, [f'!{k}'],
                        ['echo v:errmsg tabpagenr("$")', 'set kp&', 'setlocal kp<']))
    # The default ':Man' is a plugin command: without plugins it is not an editor command.
    out.append(edit(['let g:r = []'], text, [try_('normal! K')], ['echo g:r']))
    out.append(edit(['let g:r = []', 'set kp=:NoSuch'], text, [try_('normal! 2K')], ['echo g:r', 'set kp&']))
    out.append(case(['setlocal kp=:A', 'echo &kp &l:kp &g:kp', 'new', 'echo &kp &l:kp &g:kp', 'set kp=:B',
                     'echo &kp &l:kp &g:kp', 'wincmd p', 'echo &kp &l:kp &g:kp', 'setlocal kp<', 'echo &kp &l:kp',
                     'only!', 'set kp&']))
    return out


def autochdir():
    """'autochdir' (`do_autochdir`): the directory of the current buffer's file, `DirChanged` with the pattern `auto`."""
    out = []
    pre = ["call mkdir('acd1/sub', 'p')", "call mkdir('acd2', 'p')", 'let g:base = getcwd()', 'let g:ev = []',
           "autocmd DirChangedPre,DirChanged * call add(g:ev, [expand('<amatch>'), v:event.scope, v:event.changed_window])"]
    # (No case can see the directory change: the oracle runs them while starting, when `do_autochdir` does nothing.)
    show = "echo getcwd() == g:base fnamemodify(bufname('%'), ':t') g:ev"
    post = ['set noacd', 'autocmd! DirChangedPre,DirChanged', 'execute "cd" fnameescape(g:base)', '%bwipeout!']
    cmds = [
        ['edit acd1/sub/a.txt', 'set acd', show],
        ['set acd', 'edit acd1/sub/a.txt', show, 'edit ../../acd2/b.txt', show],
        ['set acd', 'split acd1/sub/a.txt', show, 'wincmd p', show, 'wincmd p', show],
        ['set acd', 'edit acd1/sub/a.txt', 'file ../../acd2/c.txt', show],
        ['set acd', 'new', 'write acd2/d.txt', show, 'call delete("d.txt")'],
        ['set acd', 'edit acd1/sub/a.txt', 'saveas ../e.txt', show, 'call delete("../e.txt")'],
        ['set acd', 'edit acd1/sub/a.txt', 'cd ' + '..', "echo getcwd() == fnamemodify(g:base, ':h') g:ev", "echo execute('verbose pwd') =~ 'autochdir'"],
        ['set acd', 'edit acd1/sub/a.txt', "echo execute('verbose pwd') =~ '^\\n\\[autochdir\\]'", 'set noacd', 'cd ..',
         "echo execute('verbose pwd') =~ 'global'"],
        ['edit acd1/sub/a.txt', 'split acd2/f.txt', 'set acd', show, "call win_execute(win_getid(2), 'let g:w = getcwd()')",
         "echo g:w == g:base", show],
        ['set acd', 'edit acd1/sub/a.txt', 'lcd ' + '..', show, 'new', show, 'wincmd p', show],
        ['set acd', 'edit acd1/sub/a.txt', 'let b = bufnr()', 'enew', show, 'execute "buffer" b', show],
        ['set acd', 'edit acd1/sub/a.txt', 'tabnew acd2/g.txt', show, 'tabprevious', show, 'tabonly'],
    ]
    for c in cmds:
        out.append(case(pre + c + post))
    return out


def debug():
    """'debug' (`emsg_not_now`, `emsg_multiline`, `vim_beep`): the errors `emsg_off` hides given with `msg`, thrown with `throw`,
    `Beep!` with `beep`; the sites: 'foldtext', 'foldexpr', 'indentexpr', 'formatexpr', `expandcmd()`, `:args`."""
    out = []
    out.append(case(['let g:r = []', 'set debug=msg', 'echo &debug', 'set debug=msg,throw,beep', 'echo &debug',
                     try_('set debug=bogus'), try_('set debug=msg,'), 'set debug=throw', 'set debug+=beep', 'echo &debug',
                     'set debug-=throw', 'echo &debug', 'setlocal debug=msg', 'echo &l:debug &g:debug', 'set debug&',
                     'echo &debug g:r']))
    text = ['a', 'b', 'c']
    post = ['echo v:errmsg', 'set debug&']
    for dbg in ['', 'msg', 'throw', 'msg,throw']:
        pre = ['let g:r = []', 'let v:errmsg = ""', f'set debug={dbg}']
        out.append(edit(pre + ['setlocal fdm=manual fdt=NoSuch()', '1,2fold'], text,
                        ['echo foldtextresult(1)', try_('echo foldtextresult(1)')], ['echo g:r'] + post + ['setlocal fdt& fdm&']))
        out.append(edit(pre + ['setlocal fdm=expr fde=NoSuch()'], text,
                        ['echo foldlevel(1)', try_('echo foldlevel(2)')], ['echo g:r'] + post + ['setlocal fdm& fde&']))
        out.append(edit(pre + ['setlocal inde=NoSuch()'], text,
                        ['normal! ==', try_('normal! j==')], ['echo g:r'] + post + ['setlocal inde&']))
        out.append(edit(pre + ['setlocal inde=[]'], text, ['normal! ==', try_('normal! j==')],
                        ['echo g:r'] + post + ['setlocal inde&']))
        out.append(edit(pre + ['setlocal fex=NoSuch()'], text,
                        ['normal! gqj', try_('normal! gqj')], ['echo g:r'] + post + ['setlocal fex&']))
        out.append(edit(pre, text,
                        ["echo expandcmd('<cfile> %')", try_("echo expandcmd('<cfile> #9')")], ['echo g:r'] + post))
        out.append(edit(pre + ['set nohidden', 'enew', 'call setline(1, "x")'], text,
                        [try_('args nosuch1 nosuch2'), 'echo argc() bufname()'],
                        ['echo g:r'] + post + ['set hidden&', 'argglobal', '%argdelete', 'enew!']))
    # The folds of 'foldexpr' are worked out when first asked for (`foldUpdateAll` marks them, `checkupdate` computes them).
    for setcmd in ['setlocal fdm=expr fde=G(v:lnum)', 'setlocal fde=G(v:lnum) fdm=expr', 'setlocal fdm=expr | setlocal fde=G(v:lnum)']:
        out.append(edit(['let g:c = []', 'function! G(l)\n call add(g:c, a:l)\n return a:l > 1\n endfunction'], text,
                        [setcmd, 'echo g:c', 'echo foldlevel(2) g:c', 'setlocal fdl=0', 'echo len(g:c)'],
                        ['setlocal fdm& fde& fdl&', 'delfunction G']))
    # `expandcmd()` returns what it expanded before an error.
    for arg in ["'<cfile> %'", "'<cfile> % x'", "'x #9 <cfile>'", "'%:p #5', #{errmsg: v:true}", "'<cword> <cfile> #2'"]:
        out.append(edit(['let g:r = []'], text, [try_(f'echo expandcmd({arg})')], ['echo g:r']))
    # The character classes of patterns (Vim's, ASCII; a negated one takes no line break). (`*` only: rim's patterns are Rust
    # regexes otherwise.)
    for k in 'sSdDwWaAlLuUxXoOhH':
        for pat in [f'\\{k}', f'\\{k}\\{k}*', f'\\_{k}\\_{k}*']:
            out.append(case([f"echo substitute(\"Vim(setlocal):E117: x09 Ab_7z\\tE\\nq\", '{pat}', '#', 'g')",
                             f"echo matchstr('éx Ab 9_7', '{pat}') 'a1' =~ '{pat}'"]))
    # `\\i \\k \\f \\p` follow 'isident', the buffer's 'iskeyword', 'isfname' and `vim_isprintc`, multibyte chars too.
    text = "['x-y_z 9a', 'b.c/\u00e9 \u00e4\u20ac\tq', '\u00ad\u200b\u0101 \u4e00\u3001']"
    for opts in ['', 'setlocal isk=@,48-57,_,192-255,-,^a', 'set isf=@,48-57,/,.,^_', 'set isi=@,48-57,_,-,^x',
                 'setlocal isk+=^b | set isi=a-z,233']:
        for k in 'iIkKfFpP':
            for pat in [f'\\{k}\\{k}*', f'\\_{k}\\_{k}*']:
                out.append(case([opts, f"echo substitute(\"x-y_z 9a b.c/\u00e9 \u00e4\u20ac\\tq\\nr\", '{pat}', '#', 'g')",
                                 f"call setline(1, {text})", 'call cursor(1, 1)',
                                 f"echo searchpos('{pat}', 'cW') searchpos('{pat}', 'W') searchpos('{pat}', 'W')",
                                 f"%s/{pat}/#/g", "echo getline(1, '$')", 'set isk& isf& isi&']))
    # Collections as `nfa_regatom` reads them.
    colls = ['[[:alpha:]]', '[[:lower:]\u00e9]', '[[:upper:]]', '[^[:space:]]', '[\\d65-]', '[\\x41\\u00e9]', '[a-c\\]]',
             '[]x]', '[^]x]', '[-a]', '[a-]', '[\\t\\e]', '[[=e=]]', '[[.a.]-c]', '[[:keyword:]]', '[[:ident:]]', '[[:fname:]]',
             '[[:print:]]', '[\\n]', '[^a]', '\\_[a]', '\\_[^a]', '[\\o101]', '[[:digit:][:punct:]]', '[a[]', 'x[y', '[\\d]',
             '[\\\\x]', '[\\]]', '[[:cntrl:][:blank:]]', '[[:xdigit:]]', '[^\\n]', '[[:graph:]]', '[\\u0100-\\u0102]']
    for ic in ['noic', 'ic']:
        for pat in colls + ['\\u', '\\l', '\\U', '[a-c]', '[^a-c]', '\\k']:
            out.append(case([f'set {ic}', f"echo substitute(\"aB-\u00e9\\t\u00c9\\n]x[\\e1\u0101\", '{pat}', '#', 'g')",
                             "call setline(1, ['aB-\u00e9', '\u00c9]x[1', 'zz'])", 'call cursor(1, 1)',
                             f"echo searchpos('{pat}', 'cW') searchpos('{pat}', 'W') searchpos('{pat}', 'W')",
                             f"silent! %s/{pat}/#/g", "echo getline(1, '$')", 'set ic&']))
    for dbg in ['', 'beep', 'msg,beep']:
        out.append(case(['let g:r = []', f'set debug={dbg} eb', 'messages clear', 'normal! 0h', 'call NoSuch()',
                         'echo execute("messages")', 'set debug& eb&']))
    return out


def matchkw():
    """A window match compiles its pattern for the window's buffer at each redraw (`prepare_search_hl`, `rex.reg_buf`): `\\k`,
    `\\i`, `\\f` follow 'iskeyword', 'isident', 'isfname' as they are when drawn, also after the window shows another buffer."""
    rows = ["function! Rows() abort", "  redraw!", "  let seen = {}",
            "  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}",
            "  return map(range(1, 3), {_, r -> join(map(range(1, 16), {_, k -> screenstring(r, k)}), '') . '|'"
            " . join(map(range(1, 16), {_, k -> Att(screenattr(r, k))}), '')})",
            "endfunction"]
    text = "hi M1 ctermfg=1 guifg=Red | call setline(1, ['ab-cd x_y', 'p/q.r e#f', '12 a-b'])"
    out = []
    for add in ["call matchadd('M1', '\\k\\k*')", "match M1 /\\k\\k*/", "call matchadd('M1', '\\i\\i*')",
                "call matchadd('M1', '\\f\\f*')", "call matchadd('M1', '[[:keyword:]][[:keyword:]]*', 10, 7)"]:
        for change in ['setlocal isk+=-', 'setlocal isk=a-c', 'set isi+=-,#', 'set isf-=/,.', 'set isk+=#']:
            out.append(case(rows + [text, add, 'echo Rows()', change, 'echo Rows()', 'echo map(getmatches(), "v:val.pattern")',
                                    'set isk& isi& isf&']))
    # The default `Search` group.
    for add in ["call matchadd('Search', '\\k\\k*')", "match Search /\\k\\k*/"]:
        out.append(case(rows + [text, add, 'echo Rows()', 'setlocal isk+=-', 'echo Rows()', 'set isk& hls&']))
    # 'hlsearch', `n`, `searchcount()` compile the last pattern again with the options as they are when used (`last_pat_prog`).
    # (`n` from the middle of a word: with 'cpoptions' `c` the match the cursor is in is skipped from its end.)
    for at in ['3, 3', '1, 2', '1, 4']:
        out.append(case(rows + [text, "set hls | let @/ = '\\k\\k*'", 'echo Rows()', 'setlocal isk+=-', 'echo Rows()',
                                f'call cursor({at})', 'normal! n', "echo line('.') col('.') searchcount()", 'set isk& hls&']))
    text2 = "call setline(1, ['xab AB', 'Ab-cd aB', 'q ab'])"
    for pat in ['ab', 'Ab', '\\cAB']:
        out.append(case(rows + [text2, f"set hls | let @/ = '{pat}'", 'echo Rows()', 'set ic', 'echo Rows()', 'set scs',
                                'echo Rows()', 'normal! gg0nn', "echo line('.') col('.') searchcount()", 'set noscs',
                                'normal! gg0nn', "echo line('.') col('.') searchcount()", 'set ic& scs& hls&']))
    for keys in ['/ab', '4|*', '4|#', '/Ab']:
        out.append(case(rows + [text2, 'set hls', f'exe "normal! gg0{keys}' + ('\\<CR>' if keys[0] == '/' else '') + '"',
                                "echo line('.') col('.') @/", 'set ic scs', 'normal! n', "echo line('.') col('.')",
                                'echo Rows()', 'set noscs', 'normal! n', "echo line('.') col('.')", 'echo Rows()',
                                'set ic& scs& hls&']))
    # The window switches to a buffer with another 'iskeyword'.
    out.append(case(rows + [text, "call matchadd('M1', '\\k\\k*')", 'echo Rows()', 'enew', 'setlocal isk=@,-',
                            "call setline(1, ['ab-cd x_y', 'q-r'])", 'echo Rows()', 'buffer 1', 'echo Rows()']))
    # A match added from another window takes the options of its own window's buffer when drawn.
    out.append(case(rows + [text, 'vnew', 'setlocal isk=@,-', "call setline(1, ['zz'])",
                            "call matchadd('M1', '\\k\\k*', 10, -1, {'window': win_getid(2)})", 'wincmd l',
                            'echo Rows()', 'setlocal isk+=_', 'echo Rows()']))
    return out



def cpoc():
    """`searchit` in the line of the cursor: a match that starts before the cursor (or on it, unless `SEARCH_START`) is passed over
    from its end with 'cpoptions' `c`, from one char after its start without; backward the last of those matches before the cursor
    is taken. `n`, `N`, a count, `e` and `s` offsets, `/` and `?` typed, and the message of `n` in `:redir`."""
    out = []
    text = "call setline(1, ['aaaa aa abab', 'xaaay  aaa', 'aa'])"
    moves = [('aa', '1, 2', 'n'), ('aa', '1, 1', 'n'), ('aa', '1, 3', 'N'), ('aa', '1, 4', 'N'), ('aa', '1, 2', '3n'),
             ('aa', '2, 9', '2N'), ('aa', '2, 3', 'n'), ('aa', '2, 10', 'N'), ('aa', '3, 2', 'n'), ('\\k\\k*', '1, 3', 'n'),
             ('\\k\\k*', '1, 3', 'N'), ('a*', '1, 2', 'n'), ('a*', '1, 6', 'N'), ('ab', '1, 10', 'n'), ('ab', '1, 12', 'N'),
             ('a\\n', '2, 10', 'n'), ('a\\na', '3, 1', 'N'), ('$', '1, 12', 'n'), ('^', '1, 1', 'N')]
    for cpo in ['', 'set cpo-=c']:
        for pat, at, keys in moves:
            out.append(case([l for l in [text, cpo, f"let @/ = '{pat}'", f'call cursor({at})', f'silent! normal! {keys}',
                             "echo line('.') col('.') v:errmsg", 'set cpo&'] if l]))
        for at in ['1, 2', '1, 3', '2, 3', '2, 10']:
            for keys in ['/aa/e', '?aa?e', '/aa/s+1', '?aa?s-1', '/aa/e-1', '2/aa/e', '2?aa?e', '/aa*/e', '?aa*?e']:
                out.append(case([l for l in [text, cpo, f'call cursor({at})', f'exe "silent! normal! {keys}\\<CR>"',
                                 "echo line('.') col('.') v:errmsg", 'set cpo&'] if l]))
        out.append(case([l for l in [text, cpo, 'set nows', "let @/ = 'aa'", 'call cursor(3, 1)', 'silent! normal! n',
                         "echo line('.') col('.') v:errmsg", 'call cursor(1, 2)', 'silent! normal! N', "echo line('.') col('.') v:errmsg",
                         'set ws& cpo&'] if l]))
    # The message `n` writes, as `:redir` gets it.
    # (`msg_row` is on the first row of the last message: after a scroll the room is all the rows of that message.)
    long = "echo repeat('x', 120)"
    for pre in ['', 'redraw!', 'set shm+=S', 'set ch=2', 'set ch=2 | redraw!', 'set columns=40', 'set ls=0 | redraw!',
                long, "echo repeat('x', 200)", f'{long} | echo "a"', f'echo "a" | {long}', f'{long} | redraw!',
                "echo \"a\" | echon repeat('x', 120)", 'echo "a\\nb"', 'set ch=2 | echo "a" | echo "b" | echo "c"',
                f'set ch=2 | {long}', f'set ch=2 | echo "a" | {long}', "echomsg repeat('x', 120)", 'echo "a" "b"', 'echo "a" | echo "b"']:
        for keys in ['n', 'N', '2n']:
            out.append(case([l for l in [text, pre, "let @/ = 'aa'", 'call cursor(1, 2)', 'redir => g:o', f'normal! {keys}', 'redir END',
                             'echo string(g:o)', 'set shm& ch& columns& ls&'] if l]))
    return out


def givewarn():
    """`give_warning` turns `msg_didout` off: the next message overwrites the warning (no scroll), also after `:normal`, whose
    `restore_current_state` only ors in the `msg_didout` from before the keys."""
    out = []
    text = "call setline(1, ['aa', 'b', 'aa'])"
    warns = ['set shm+=S | call cursor(3, 1) | exe "normal! n"', 'set shm+=S | call cursor(1, 1) | exe "normal! N"',
             'set nomod ro | exe "normal! ix"', 'set shm+=S | call cursor(3, 1) | exe "normal! /aa\\<CR>"', '']
    for w in warns:
        for after in ['echo "e"', 'echo "e" | echo "f"', "echo repeat('y', 100)", 'echomsg "m"']:
            for pre in ['', 'echo "p"']:
                out.append(case([l for l in [text, "let @/ = 'aa'", pre, w, after, 'set shm& ro&', 'normal! n',
                                 "echo line('.') v:warningmsg"] if l]))
            out.append(case([l for l in [text, "let @/ = 'aa'", f'{w} | {after}' if w else after, 'set shm& ro&', 'normal! n',
                             "echo line('.') v:warningmsg"] if l]))
    return out



def normaldidout():
    """`restore_current_state` after the keys of `:normal`: `msg_didout |= save_msg_didout`, what was on the row before the keys
    counts for the next message whatever the keys did (a message, a warning, a redraw, nothing)."""
    out = []
    text = "call setline(1, ['aa', 'b', 'aa'])"
    keys = ['set nomod ro | exe "normal! ix"', 'set mod ro | exe "normal! ix"', "exe \"normal! :echo 'k'\\<CR>\"",
            "exe \"normal! :echon 'k'\\<CR>\"", 'normal! 0', 'exe "normal! \\<C-L>"', 'exe "normal! :redraw\\<CR>"',
            'exe "normal! :\\<Esc>"']
    for pre in ['', 'echo "p"', 'echon "p"', 'echo ""']:
        for k in keys:
            for after in ['echo "e"', 'echon "e"', 'echomsg "m"', 'echo "e" | echo "f"']:
                out.append(case([l for l in [text, pre, k, after, 'set ro&', "echo v:warningmsg"] if l]))
    return out

BATCHES = {'hidden': hidden, 'gdefault': gdefault, 'joinspaces': joinspaces, 'tildeop': tildeop, 'shiftround': shiftround,
           'preserveindent': preserveindent, 'smartindent': smartindent, 'copyindent': copyindent,
           'magic': magic, 'regsub': regsub, 'values': values, 'paste': paste,
           'maxfuncdepth': maxfuncdepth, 'cdhome': cdhome, 'casemap': casemap, 'fileignorecase': fileignorecase,
           'splitkeep': splitkeep, 'widths': widths, 'keywordprg': keywordprg,
           'autochdir': autochdir, 'debug': debug, 'matchkw': matchkw, 'cpoc': cpoc, 'givewarn': givewarn,
           'normaldidout': normaldidout}

if __name__ == '__main__':
    names = sys.argv[1:] or list(BATCHES)
    print('\n"---\n'.join(c for b in names for c in BATCHES[b]()))
