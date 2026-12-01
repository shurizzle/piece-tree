call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! u"
"---
call setline(1, ['a', ''])
"attach
:1d
execute "normal! 1GD"
execute "normal! 2G\<C-v>jlx"
"---
call setline(1, ['only'])
"attach
execute "normal! 1G~"
:g/x/d
execute "normal! 1Gcip-\<Esc>"
"---
call setline(1, [''])
"attach
execute "normal! 1GO{\<Esc>"
execute "normal! \<C-r>"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:g/^$/d
execute "normal! 11G\<C-v>jIx\<Esc>"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 12GVjy"
execute "normal! 13G~"
execute "normal! 6G~"
execute "normal! 8G2J"
"---
call setline(1, ['only'])
"attach
execute "normal! 1Gvjd"
:2,3>
:r!echo hi
execute "normal! 1Gcip-\<Esc>"
"---
call setline(1, ['only'])
"attach
execute "normal! 1Gvjd"
execute "normal! 1Gdj"
execute "normal! 1GVjc-\<Esc>"
"---
call setline(1, [''])
"attach
execute "normal! 1GS\<Esc>"
:$put =['p']
execute "normal! 1GS\<Esc>"
"---
call setline(1, ['a', ''])
"attach
:g/^$/d
execute "normal! 1GgJ"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 2GA\<CR>x\<Esc>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 1G>>"
"---
call setline(1, [''])
"attach
execute "normal! 1Ga\<C-h>\<Esc>"
:%s/\n//
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 1GD"
execute "normal! 7Gp"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:s/x/y/
execute "normal! 2Gix\<Esc>"
execute "normal! 1Gp"
"---
call setline(1, ['a', ''])
"attach
:3,5d
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:2,4m$
:m0
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 1G2cc"
execute "normal! 11GA\<CR>x\<Esc>"
"---
call setline(1, ['a', ''])
"attach
:2,3>
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:0put =['p']
execute "normal! 1Gcip-\<Esc>"
:%j
"---
call setline(1, [''])
"attach
:s/x/y/
execute "normal! uu"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! u"
"---
call setline(1, [''])
"attach
:g/x/d
execute "normal! \<C-r>"
:m-2
execute "normal! 1Go\<Esc>"
"---
call setline(1, [''])
"attach
execute "normal! 1Gp"
execute "normal! u"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 9GO\<Esc>"
execute "normal! 4GO{\<Esc>"
execute "normal! 2Gdap"
execute "normal! u"
"---
call setline(1, [''])
"attach
:2,3j
:0put =['p']
execute "normal! u"
"---
call setline(1, ['only'])
"attach
execute "normal! uu"
execute "normal! 1Gx"
execute "normal! u"
execute "normal! 1Go}\<Esc>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:t0
execute "normal! 4GddkP"
execute "normal! 4Gi\<CR>\<Esc>"
execute "normal! 7GVjd"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 9Gyyjp"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 8G~"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 5Go\<Esc>"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! uu"
:%d
:r!echo hi
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1GrX"
"---
call setline(1, ['a', ''])
"attach
:%s/$/\r/
execute "normal! 1Gdd"
:g/^$/d
:2put =['p','q']
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 4Gix\<Esc>"
execute "normal! 7GO\<Esc>"
"---
call setline(1, ['only'])
"attach
execute "normal! 1GVjc-\<Esc>"
execute "normal! u"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 6Gdgg"
"---
call setline(1, ['only'])
"attach
execute "normal! 1G2yyP"
execute "normal! 1Gi\<CR>\<Esc>"
"---
call setline(1, ['a', ''])
"attach
:g/^/t.
:$put =['p']
:2,3>
:2,3>
"---
call setline(1, ['a', ''])
"attach
execute "normal! 2GgUl"
execute "normal! \<C-r>"
execute "normal! 2Go\<Esc>"
execute "normal! 1Gyyjp"
"---
call setline(1, ['a', ''])
"attach
execute "normal! u"
"---
call setline(1, [''])
"attach
execute "normal! 1G5x"
execute "normal! uu"
"---
call setline(1, ['a', ''])
"attach
execute "normal! \<C-r>"
"---
call setline(1, ['only'])
"attach
execute "normal! 1Gdw"
execute "normal! \<C-r>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:g/^/t.
execute "normal! 7Gx"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 3G2J"
execute "normal! 4GO\<Esc>"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 6GgJ"
execute "normal! 12G3dd"
:2put =['p','q']
execute "normal! uu"
"---
call setline(1, ['only'])
"attach
:m0
:%j
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 4G~"
execute "normal! 3GO\<Esc>"
execute "normal! 6GyyP"
execute "normal! 7Gi\<CR>\<Esc>"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:2,3normal ddp
:%s/$/\r/
"---
call setline(1, ['a', ''])
"attach
:t.
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1GJ"
:1d
execute "normal! 2Gcip-\<Esc>"
execute "normal! u"
"---
call setline(1, ['only'])
"attach
:g/a/m0
execute "normal! 1Gvjd"
"---
call setline(1, [''])
"attach
execute "normal! uu"
:%s/a/b/
"---
call setline(1, [''])
"attach
:1d
execute "normal! 1G2cc"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:2,3normal ddp
execute "normal! 10Gvjd"
execute "normal! 6Gd}"
:t.
"---
call setline(1, ['only'])
"attach
execute "normal! 1G3J"
"---
call setline(1, ['only'])
"attach
execute "normal! 1GP"
execute "normal! \<C-r>"
execute "normal! 1G3dd"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 1G~"
execute "normal! \<C-r>"
execute "normal! 4GccZ\<Esc>"
"---
call setline(1, ['a', ''])
"attach
:3,5d
:t0
execute "normal! 2Gyyp"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:%normal Ax
execute "normal! 3Gdgg"
execute "normal! 5Gdk"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:t.
execute "normal! 3G5x"
"---
call setline(1, [''])
"attach
:s/x/y/
"---
call setline(1, ['only'])
"attach
:m0
execute "normal! 1GddkP"
"---
call setline(1, ['only'])
"attach
execute "normal! \<C-r>"
execute "normal! \<C-r>"
:2,3>
"---
call setline(1, ['only'])
"attach
:3,5d
execute "normal! 1GdGu"
execute "normal! \<C-r>"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! u"
:0put =['p']
"---
call setline(1, ['a', ''])
"attach
execute "normal! u"
execute "normal! 1G>>"
execute "normal! 2GgUl"
"---
call setline(1, ['a', ''])
"attach
:2put =['p','q']
execute "normal! 2GA\<CR>x\<Esc>"
:1,2d|3d
"---
call setline(1, ['a', ''])
"attach
:%normal Ax
execute "normal! 2GS\<Esc>"
:$d
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:1,2t$
execute "normal! 2GSx\<Esc>"
execute "normal! 2GJ"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! u"
execute "normal! 7Gdd"
:s/x/y/
"---
call setline(1, [''])
"attach
:2,3>
execute "normal! 1G~"
:g/a/m0
:3,5d
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:2,3j
:1,2t$
:s/x/y/
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1Gcc"
execute "normal! 1GccZ\<Esc>"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 7Gdw"
execute "normal! 3GSx\<Esc>"
"---
call setline(1, [''])
"attach
:0put =['p']
"---
call setline(1, ['a', ''])
"attach
execute "normal! u"
:2,3>
:%s/\n//
:r!echo hi
"---
call setline(1, [''])
"attach
execute "normal! 1GgUl"
"---
call setline(1, ['a', ''])
"attach
execute "normal! \<C-r>"
:m0
execute "normal! 2Gyyjp"
execute "normal! uu"
"---
call setline(1, [''])
"attach
execute "normal! \<C-r>"
:1,2d|3d
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! \<C-r>"
execute "normal! u"
execute "normal! uu"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 8GP"
execute "normal! 8Gox\<C-c>"
execute "normal! u"
"---
call setline(1, [''])
"attach
execute "normal! uu"
"---
call setline(1, [''])
"attach
execute "normal! uu"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 4GA {\<Esc>"
:2,4m$
execute "normal! u"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:$put =['p']
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 6G2yyP"
execute "normal! 7Gcip-\<Esc>"
"---
call setline(1, ['a', ''])
"attach
:r!echo hi
execute "normal! 1G3J"
"---
call setline(1, ['only'])
"attach
:2,3j
execute "normal! u"
"---
call setline(1, ['only'])
"attach
execute "normal! 1G\<C-v>jIx\<Esc>"
execute "normal! \<C-r>"
:0put =['p']
"---
call setline(1, ['only'])
"attach
execute "normal! uu"
execute "normal! uu"
execute "normal! 1Gddjp"
"---
call setline(1, [''])
"attach
execute "normal! \<C-r>"
execute "normal! 1GdGu"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 8G\<C-v>jlx"
execute "normal! u"
execute "normal! 10GSx\<Esc>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 3GdGu"
execute "normal! 3Ga\<C-h>\<Esc>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 4G2J"
execute "normal! 5GcwZ\<Esc>"
execute "normal! 10Gyyp"
:2,3j
"---
call setline(1, ['a', ''])
"attach
:2,3normal ddp
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 1Go}\<Esc>"
:%s/a/b/
:%j
"---
call setline(1, [''])
"attach
:3,5d
execute "normal! 1GccZ\<Esc>"
"---
call setline(1, ['only'])
"attach
:m-2
:1d
execute "normal! 1Gddp"
"---
call setline(1, ['only'])
"attach
:$d
:%normal Ax
execute "normal! 1Gi\<C-h>\<Esc>"
"---
call setline(1, [''])
"attach
execute "normal! 1GccZ\<Esc>"
execute "normal! \<C-r>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 1Gddp"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:%s/a/b/
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1GrX"
:1,2d|3d
execute "normal! uu"
"---
call setline(1, [''])
"attach
execute "normal! u"
execute "normal! 1Gi\<CR>\<Esc>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 2Gvjd"
:$put =['p']
execute "normal! 3Gddu"
:g/^/t.
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 6Gyyjp"
execute "normal! 7GVjy"
"---
call setline(1, ['only'])
"attach
execute "normal! 1Gdap"
execute "normal! 1G2yyP"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1Gd}"
:2,3>
execute "normal! 2Go}\<Esc>"
execute "normal! u"
"---
call setline(1, [''])
"attach
execute "normal! 1GP"
"---
call setline(1, ['only'])
"attach
:t.
:g/^$/d
:t.
execute "normal! 1Gyyjp"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 4G>>"
execute "normal! \<C-r>"
execute "normal! uu"
execute "normal! \<C-r>"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 11G<<"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 3GD"
"---
call setline(1, ['a', ''])
"attach
execute "normal! uu"
execute "normal! 2GP"
"---
call setline(1, [''])
"attach
execute "normal! 1Gddjp"
:m-2
execute "normal! 1GgJ"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 2GVjd"
execute "normal! 1GJ"
execute "normal! \<C-r>"
"---
call setline(1, ['a', ''])
"attach
:t0
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1Go\<Esc>"
"---
call setline(1, [''])
"attach
:s/x/y/
execute "normal! 1G2yyP"
execute "normal! uu"
execute "normal! 1GddkP"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! u"
execute "normal! 10GgJ"
execute "normal! 4GgUl"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! uu"
execute "normal! 4GO{\<Esc>"
execute "normal! 2Gdd"
"---
call setline(1, ['a', ''])
"attach
execute "normal! \<C-r>"
execute "normal! 1GP"
:t.
execute "normal! 2GgJ"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:>
execute "normal! 1Gddu"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 10Gdj"
execute "normal! 11Gdw"
execute "normal! uu"
execute "normal! 6G3dd"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 3GdGu"
:%normal Ax
:>
"---
call setline(1, ['only'])
"attach
execute "normal! \<C-r>"
:s/x/y/
:%normal Ax
execute "normal! 1G2yyP"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:r!echo hi
execute "normal! uu"
:%s/a/b/
execute "normal! 4Gd}"
"---
call setline(1, ['a', ''])
"attach
:%s/\n//
execute "normal! 1G\<C-v>jIx\<Esc>"
execute "normal! 1Gd}"
:g/a/m0
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! uu"
execute "normal! 6Gdgg"
execute "normal! 4Gix\<Esc>"
:>
"---
call setline(1, [''])
"attach
execute "normal! uu"
execute "normal! 1Gdw"
execute "normal! 1G5x"
execute "normal! 1G3dd"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:2,3>
execute "normal! 12G5x"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:g/x/d
execute "normal! 7GS\<Esc>"
execute "normal! 13Gcip-\<Esc>"
:g/x/d
"---
call setline(1, ['a', ''])
"attach
:m0
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! u"
execute "normal! 6GSx\<Esc>"
execute "normal! 12GgUl"
execute "normal! \<C-r>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:g/a/m0
execute "normal! u"
execute "normal! 6GJ"
:3,5d
"---
call setline(1, ['a', ''])
"attach
execute "normal! \<C-r>"
"---
call setline(1, ['only'])
"attach
execute "normal! 1GO{\<Esc>"
"---
call setline(1, ['a', ''])
"attach
execute "normal! \<C-r>"
execute "normal! 2Gddu"
execute "normal! 2Gd}"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:m+1
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:g/^$/d
execute "normal! 2Gcip-\<Esc>"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! \<C-r>"
execute "normal! \<C-r>"
"---
call setline(1, [''])
"attach
:$d
execute "normal! \<C-r>"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1Gi\<CR>\<Esc>"
execute "normal! 1GcwZ\<Esc>"
:2,4m$
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1Gdd"
execute "normal! 2Gi\<C-h>\<Esc>"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 2GgUl"
execute "normal! 1Gdd"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:m+1
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:1,2t$
execute "normal! 2G3dd"
execute "normal! 7Gd}"
execute "normal! 6Gyyp"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 5Gyyp"
execute "normal! 5GO\<Esc>"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 5GVjc-\<Esc>"
execute "normal! 1GrX"
execute "normal! 2Gyyjp"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 7Gp"
execute "normal! 4GgJ"
execute "normal! u"
execute "normal! 3GdGu"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 2Gdj"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:%s/a/b/
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 9G5x"
execute "normal! 10GA {\<Esc>"
:g/^/t.
"---
call setline(1, ['only'])
"attach
:0put =['p']
execute "normal! u"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 7G\<C-v>jlx"
execute "normal! 2GA\<CR>x\<Esc>"
"---
call setline(1, ['only'])
"attach
execute "normal! 1Gxp"
:1,2t$
execute "normal! 1GA\<CR>x\<Esc>"
execute "normal! u"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 12G3dd"
execute "normal! 13Gddu"
execute "normal! 9GA {\<Esc>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 4G5x"
:1,2t$
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! uu"
execute "normal! 6GD"
execute "normal! 11G\<C-v>jIx\<Esc>"
:$d
"---
call setline(1, [''])
"attach
execute "normal! 1GA {\<Esc>"
"---
call setline(1, ['a', ''])
"attach
execute "normal! uu"
execute "normal! \<C-r>"
execute "normal! 1GyyP"
:m+1
"---
call setline(1, ['a', ''])
"attach
execute "normal! uu"
execute "normal! 1G\<C-v>jlx"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:s/x/y/
execute "normal! 6GgUl"
"---
call setline(1, ['only'])
"attach
:m0
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:m+1
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:s/x/y/
:s/x/y/
execute "normal! u"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:%d
execute "normal! 13GD"
"---
call setline(1, ['only'])
"attach
execute "normal! u"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1GD"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 7Gdj"
:3,5d
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 13Gdap"
execute "normal! 9Gdj"
:m+1
"---
call setline(1, ['only'])
"attach
:r!echo hi
:sort
execute "normal! 1Gdgg"
execute "normal! 1GgJ"
"---
call setline(1, [''])
"attach
:m+1
execute "normal! 1Gddu"
execute "normal! \<C-r>"
execute "normal! 1Gi\<CR>\<Esc>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:%s/a/b/
execute "normal! u"
:%d
execute "normal! 4GD"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:%s/$/\r/
execute "normal! 2GS\<Esc>"
"---
call setline(1, ['only'])
"attach
execute "normal! 1GA\<CR>x\<Esc>"
:$d
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:m0
"---
call setline(1, ['only'])
"attach
execute "normal! u"
execute "normal! 1Gcip-\<Esc>"
execute "normal! 1Gddu"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 10Gdap"
execute "normal! uu"
execute "normal! 7GVjd"
"---
call setline(1, ['a', ''])
"attach
execute "normal! \<C-r>"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 12Gcip-\<Esc>"
execute "normal! 8Gcc"
execute "normal! u"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:2put =['p','q']
:2,3normal ddp
:%s/a/b/
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! uu"
execute "normal! \<C-r>"
execute "normal! 8GA {\<Esc>"
"---
call setline(1, ['only'])
"attach
execute "normal! u"
execute "normal! 1GrX"
execute "normal! 1G\<C-v>jlx"
"---
call setline(1, [''])
"attach
execute "normal! \<C-r>"
execute "normal! uu"
"---
call setline(1, ['a', ''])
"attach
:2,3normal ddp
execute "normal! 2Gx"
execute "normal! 1Go}\<Esc>"
execute "normal! uu"
"---
call setline(1, [''])
"attach
execute "normal! \<C-r>"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! uu"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 2GgUU"
execute "normal! 3GrX"
execute "normal! u"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:m0
execute "normal! 2Gox\<C-c>"
execute "normal! 1Go}\<Esc>"
execute "normal! 4GddkP"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! u"
"---
call setline(1, [''])
"attach
execute "normal! 1Gcc"
execute "normal! 1GdGu"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 6Gvjd"
execute "normal! 4Go}\<Esc>"
"---
call setline(1, ['only'])
"attach
execute "normal! u"
execute "normal! 1Gdgg"
:t0
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 1Gd3w"
"---
call setline(1, [''])
"attach
execute "normal! 1G<<"
execute "normal! 1Gddjp"
"---
call setline(1, ['only'])
"attach
execute "normal! 1Gdgg"
"---
call setline(1, [''])
"attach
execute "normal! 1Gyyp"
:m-2
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! \<C-r>"
execute "normal! \<C-r>"
:3,5d
:1d
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:2,3j
execute "normal! uu"
:$put =['p']
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 7Gp"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! u"
"---
call setline(1, ['only'])
"attach
execute "normal! u"
execute "normal! u"
"---
call setline(1, ['only'])
"attach
:g/a/m0
"---
call setline(1, [''])
"attach
execute "normal! 1Ga\<C-h>\<Esc>"
execute "normal! 1G3J"
execute "normal! u"
execute "normal! 1Gcip-\<Esc>"
"---
call setline(1, ['a', ''])
"attach
:t0
execute "normal! 1Gi\<C-h>\<Esc>"
execute "normal! 1Gi\<C-h>\<Esc>"
"---
call setline(1, [''])
"attach
execute "normal! uu"
execute "normal! uu"
execute "normal! 1Gxp"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:%normal Ax
execute "normal! 1Gdk"
execute "normal! 4Gdj"
execute "normal! 2Gox\<C-c>"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1G2J"
execute "normal! 1GD"
execute "normal! 2GcwZ\<Esc>"
"---
call setline(1, ['only'])
"attach
:m-2
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:m+1
execute "normal! 4GcwZ\<Esc>"
:%d
"---
call setline(1, ['only'])
"attach
execute "normal! 1GO\<Esc>"
execute "normal! 1Gp"
:2put =['p','q']
execute "normal! 1G5x"
"---
call setline(1, [''])
"attach
execute "normal! 1GgJ"
execute "normal! 1G>>"
execute "normal! \<C-r>"
:g/^/t.
"---
call setline(1, ['only'])
"attach
execute "normal! 1GVjc-\<Esc>"
execute "normal! 1Ga\<C-h>\<Esc>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:3,5d
:2,3j
execute "normal! 1GddkP"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1GP"
execute "normal! 1Gdj"
"---
call setline(1, ['a', ''])
"attach
:r!echo hi
execute "normal! \<C-r>"
execute "normal! 1GO\<Esc>"
"---
call setline(1, ['only'])
"attach
execute "normal! \<C-r>"
execute "normal! uu"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! u"
execute "normal! 4GddkP"
:t.
"---
call setline(1, ['a', ''])
"attach
:0put =['p']
execute "normal! 1GS\<Esc>"
:t.
execute "normal! 1Gdj"
"---
call setline(1, ['only'])
"attach
:t.
"---
call setline(1, ['a', ''])
"attach
execute "normal! 2G2yyP"
execute "normal! 1GVjy"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:$put =['p']
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 7GSx\<Esc>"
execute "normal! 10Gddu"
execute "normal! 2Gddu"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 6GO\<Esc>"
:%s/$/\r/
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! u"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:3,5d
execute "normal! 10Gdgg"
:g/x/d
execute "normal! uu"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:$put =['p']
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:g/a/m0
execute "normal! 4Gi\<CR>\<Esc>"
execute "normal! 3G\<C-v>jIx\<Esc>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 10Gx"
"---
call setline(1, ['only'])
"attach
:>
execute "normal! 1GrX"
execute "normal! 1Gdap"
execute "normal! u"
"---
call setline(1, [''])
"attach
execute "normal! u"
execute "normal! 1G<<"
execute "normal! 1GP"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 5G3J"
execute "normal! 3Gdap"
:t.
"---
call setline(1, [''])
"attach
:g/x/d
:m+1
execute "normal! 1GD"
"---
call setline(1, ['only'])
"attach
:g/a/m0
"---
call setline(1, [''])
"attach
execute "normal! \<C-r>"
:%s/\n//
"---
call setline(1, ['a', ''])
"attach
execute "normal! 2Gdw"
"---
call setline(1, [''])
"attach
execute "normal! 1GJ"
:r!echo hi
:%normal Ax
"---
call setline(1, ['only'])
"attach
execute "normal! 1Gdd"
execute "normal! uu"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:g/^/t.
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 7Go\<Esc>"
execute "normal! uu"
:t.
:%j
"---
call setline(1, ['only'])
"attach
execute "normal! u"
execute "normal! 1Gddp"
execute "normal! u"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 7GddkP"
execute "normal! 4Gyyjp"
execute "normal! u"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:%d
:3,5d
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 1GddkP"
execute "normal! 7GrX"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! u"
"---
call setline(1, ['a', ''])
"attach
:1,2d|3d
:m-2
execute "normal! 2Gd}"
execute "normal! \<C-r>"
"---
call setline(1, ['a', ''])
"attach
execute "normal! \<C-r>"
execute "normal! 2GJ"
:%s/a/b/
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! uu"
:1,2t$
execute "normal! u"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:t0
execute "normal! u"
execute "normal! 11Gyyp"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:g/x/d
:3,5d
execute "normal! 4Gix\<Esc>"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 4GdGu"
execute "normal! 5Gcc"
:3,5d
:2,4m$
"---
call setline(1, ['only'])
"attach
execute "normal! u"
execute "normal! 1G<<"
:%s/$/\r/
:%normal Ax
"---
call setline(1, ['only'])
"attach
execute "normal! \<C-r>"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 2Gcc"
:$put =['p']
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 3Gyyjp"
execute "normal! 2GdGu"
"---
call setline(1, [''])
"attach
execute "normal! uu"
"---
call setline(1, ['a', ''])
"attach
execute "normal! uu"
execute "normal! u"
execute "normal! uu"
:%j
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 6G3dd"
execute "normal! 11Gdd"
execute "normal! 10Gi\<C-h>\<Esc>"
"---
call setline(1, ['only'])
"attach
:2put =['p','q']
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! u"
:g/x/d
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:%d
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! uu"
execute "normal! uu"
:2,3j
execute "normal! 2Gdj"
"---
call setline(1, ['only'])
"attach
execute "normal! uu"
execute "normal! uu"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:2,3>
:%s/a/b/
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 9G>>"
:r!echo hi
execute "normal! uu"
:g/x/d
"---
call setline(1, [''])
"attach
execute "normal! u"
execute "normal! \<C-r>"
"---
call setline(1, ['a', ''])
"attach
:2,3normal ddp
:2,4m$
:2,3normal ddp
execute "normal! 1GS\<Esc>"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 5Go\<Esc>"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1Go\<Esc>"
:2,3>
execute "normal! 1GyyP"
:2,3>
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1Gox\<C-c>"
"---
call setline(1, ['a', ''])
"attach
:r!echo hi
execute "normal! 2Gddjp"
:2,3normal ddp
"---
call setline(1, ['a', ''])
"attach
execute "normal! 2GrX"
execute "normal! 1GgJ"
:3,5d
execute "normal! uu"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! u"
:%j
"---
call setline(1, [''])
"attach
execute "normal! \<C-r>"
execute "normal! u"
execute "normal! \<C-r>"
execute "normal! 1Gi\<C-h>\<Esc>"
"---
call setline(1, [''])
"attach
execute "normal! 1Gix\<Esc>"
execute "normal! u"
execute "normal! 1Gcc"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:t.
execute "normal! 9G3dd"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:sort
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:2put =['p','q']
execute "normal! uu"
"---
call setline(1, ['only'])
"attach
:%j
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:m0
execute "normal! uu"
execute "normal! \<C-r>"
execute "normal! uu"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! \<C-r>"
:1,2d|3d
:s/x/y/
:1,2t$
"---
call setline(1, [''])
"attach
execute "normal! \<C-r>"
:g/^/t.
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:0put =['p']
:m-2
execute "normal! 5Gdk"
:%s/$/\r/
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! \<C-r>"
"---
call setline(1, ['a', ''])
"attach
:sort
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 3G2cc"
execute "normal! 6Gdgg"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:%d
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 4Gdd"
execute "normal! 5Gyyjp"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:r!echo hi
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:>
execute "normal! 10GP"
execute "normal! 4GgUl"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 2G3J"
execute "normal! 2Gcc"
execute "normal! \<C-r>"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! uu"
"---
call setline(1, ['only'])
"attach
execute "normal! 1G~"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:3,5d
execute "normal! 3GO\<Esc>"
:$d
:g/a/m0
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 1Gdj"
:%j
"---
call setline(1, ['only'])
"attach
execute "normal! 1GrX"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:m0
:sort
execute "normal! uu"
"---
call setline(1, ['a', ''])
"attach
execute "normal! uu"
execute "normal! \<C-r>"
execute "normal! 2GVjy"
execute "normal! 2Gdj"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 1Gcip-\<Esc>"
execute "normal! u"
execute "normal! uu"
:2,4m$
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 9GdGu"
execute "normal! 13GO\<Esc>"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! \<C-r>"
execute "normal! \<C-r>"
"---
call setline(1, ['only'])
"attach
execute "normal! u"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:2,4m$
execute "normal! 10Gcc"
:%j
"---
call setline(1, ['only'])
"attach
:2,3normal ddp
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:m0
:2,4m$
"---
call setline(1, [''])
"attach
:0put =['p']
execute "normal! 1Go\<Esc>"
"---
call setline(1, [''])
"attach
:>
:m-2
:$put =['p']
execute "normal! 1G3dd"
"---
call setline(1, ['a', ''])
"attach
:%s/a/b/
execute "normal! 2GVjd"
execute "normal! 2Gcip-\<Esc>"
execute "normal! 2Gxp"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 11GA {\<Esc>"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:2,3>
execute "normal! uu"
execute "normal! 3GddkP"
execute "normal! 3Gix\<Esc>"
"---
call setline(1, ['a', ''])
"attach
:%s/\n//
execute "normal! 1Gcip-\<Esc>"
execute "normal! 2Gi\<CR>\<Esc>"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 2GdGu"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! \<C-r>"
execute "normal! 5Go\<Esc>"
execute "normal! 6G~"
"---
call setline(1, ['only'])
"attach
execute "normal! uu"
execute "normal! 1Gox\<C-c>"
:r!echo hi
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 10Gddjp"
execute "normal! 4Gix\<Esc>"
execute "normal! 9G3dd"
:%j
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 13Gdd"
:%normal Ax
:sort
execute "normal! uu"
"---
call setline(1, ['a', ''])
"attach
:2,4m$
execute "normal! 2GJ"
:g/a/m0
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 7GD"
execute "normal! uu"
execute "normal! uu"
:>
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:2,3>
:m0
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:2,3j
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:%normal Ax
:2,3j
execute "normal! u"
"---
call setline(1, ['a', ''])
"attach
execute "normal! uu"
:2,3j
"---
call setline(1, [''])
"attach
execute "normal! 1GgJ"
execute "normal! 1GrX"
"---
call setline(1, [''])
"attach
execute "normal! 1G>>"
execute "normal! uu"
execute "normal! u"
:g/a/m0
"---
call setline(1, [''])
"attach
execute "normal! uu"
"---
call setline(1, ['only'])
"attach
execute "normal! 1G2J"
execute "normal! 1G5x"
:2,3j
execute "normal! \<C-r>"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:t0
execute "normal! 8G\<C-v>jlx"
:1d
execute "normal! 13Gddjp"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 1GVjc-\<Esc>"
execute "normal! 2GA {\<Esc>"
execute "normal! 3Gd}"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 7Gix\<Esc>"
execute "normal! 3Gdd"
:sort
execute "normal! 5Go}\<Esc>"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 3GcwZ\<Esc>"
execute "normal! \<C-r>"
execute "normal! 5GgJ"
"---
call setline(1, [''])
"attach
execute "normal! 1G~"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:%normal Ax
execute "normal! 7Gxp"
:1,2d|3d
execute "normal! 2GdGu"
"---
call setline(1, [''])
"attach
execute "normal! \<C-r>"
execute "normal! 1GcwZ\<Esc>"
execute "normal! 1GA {\<Esc>"
execute "normal! 1GJ"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 11Gdd"
execute "normal! 10GA {\<Esc>"
execute "normal! u"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:2,4m$
:g/^$/d
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:1,2d|3d
"---
call setline(1, ['a', ''])
"attach
execute "normal! 2Gox\<C-c>"
execute "normal! 1G2J"
"---
call setline(1, ['a', ''])
"attach
execute "normal! \<C-r>"
:2,3j
execute "normal! 1GgJ"
"---
call setline(1, ['only'])
"attach
execute "normal! 1GgUl"
execute "normal! 1GO{\<Esc>"
execute "normal! u"
:2,3>
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! u"
"---
call setline(1, ['only'])
"attach
execute "normal! 1G~"
execute "normal! 1Gdk"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 4Gdk"
:$d
execute "normal! 5Gd3w"
"---
call setline(1, [''])
"attach
execute "normal! 1GA\<CR>x\<Esc>"
execute "normal! u"
execute "normal! \<C-r>"
execute "normal! 1Gcc"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 5GgUl"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:%d
execute "normal! 5GgUU"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! \<C-r>"
:1,2t$
execute "normal! 2GO\<Esc>"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 2Gox\<C-c>"
:$d
execute "normal! \<C-r>"
execute "normal! 5GVjc-\<Esc>"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 2GO\<Esc>"
:0put =['p']
:2,4m$
"---
call setline(1, ['only'])
"attach
:%s/a/b/
execute "normal! 1G>>"
execute "normal! 1GP"
"---
call setline(1, [''])
"attach
execute "normal! 1Gddjp"
:g/x/d
execute "normal! uu"
:%s/$/\r/
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:3,5d
execute "normal! uu"
:1,2t$
"---
call setline(1, ['only'])
"attach
execute "normal! u"
:2,3>
"---
call setline(1, [''])
"attach
execute "normal! 1Gxp"
execute "normal! 1Gcc"
execute "normal! 1G2yyP"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! \<C-r>"
execute "normal! uu"
:2,3j
execute "normal! 9Gvjd"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 2G5x"
execute "normal! 1Gdj"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! uu"
execute "normal! 5Gox\<C-c>"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:1,2t$
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 7GO\<Esc>"
execute "normal! 2Gx"
:g/a/m0
execute "normal! 5Go\<Esc>"
"---
call setline(1, [''])
"attach
:2,3normal ddp
:r!echo hi
"---
call setline(1, [''])
"attach
execute "normal! uu"
execute "normal! 1Gi\<CR>\<Esc>"
:g/^$/d
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:2,3>
execute "normal! uu"
execute "normal! 2GS\<Esc>"
execute "normal! 7G2cc"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 10Go}\<Esc>"
execute "normal! 9GccZ\<Esc>"
:>
"---
call setline(1, ['a', ''])
"attach
execute "normal! 2Gddjp"
execute "normal! 2G\<C-v>jlx"
"---
call setline(1, [''])
"attach
execute "normal! uu"
:0put =['p']
execute "normal! 1Go}\<Esc>"
"---
call setline(1, ['only'])
"attach
:m0
"---
call setline(1, ['only'])
"attach
:%j
execute "normal! 1GA\<CR>x\<Esc>"
"---
call setline(1, [''])
"attach
execute "normal! \<C-r>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 4GO\<Esc>"
execute "normal! \<C-r>"
"---
call setline(1, ['a', ''])
"attach
:%s/$/\r/
"---
call setline(1, [''])
"attach
execute "normal! u"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1G2cc"
execute "normal! 2G2yyP"
execute "normal! 1GddkP"
execute "normal! 2G2yyP"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 3Gcc"
:$put =['p']
execute "normal! uu"
execute "normal! 12G3dd"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1Gd}"
execute "normal! 2GO{\<Esc>"
"---
call setline(1, ['only'])
"attach
execute "normal! uu"
execute "normal! u"
execute "normal! \<C-r>"
"---
call setline(1, ['only'])
"attach
:%s/\n//
execute "normal! u"
:2,3j
execute "normal! uu"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! uu"
execute "normal! u"
:s/x/y/
"---
call setline(1, [''])
"attach
:r!echo hi
execute "normal! 1Gddu"
:2,3j
:%s/$/\r/
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 1Gcc"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! \<C-r>"
execute "normal! \<C-r>"
execute "normal! u"
:g/a/m0
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 13GVjy"
:m+1
"---
call setline(1, ['only'])
"attach
:$put =['p']
:s/x/y/
execute "normal! 1Gdk"
execute "normal! 1Gp"
"---
call setline(1, [''])
"attach
execute "normal! 1GA\<CR>x\<Esc>"
:g/x/d
execute "normal! 1Gcc"
execute "normal! uu"
"---
call setline(1, ['a', ''])
"attach
execute "normal! \<C-r>"
:g/x/d
execute "normal! u"
execute "normal! 1Gix\<Esc>"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:%s/a/b/
execute "normal! u"
execute "normal! uu"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 5G\<C-v>jlx"
execute "normal! 12G2yyP"
execute "normal! 8G5x"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:r!echo hi
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 1Gi\<CR>\<Esc>"
execute "normal! \<C-r>"
execute "normal! 3GA\<CR>x\<Esc>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:1,2t$
execute "normal! 2G3J"
execute "normal! 10Gix\<Esc>"
execute "normal! 8Gox\<C-c>"
"---
call setline(1, ['only'])
"attach
:2,3>
"---
call setline(1, [''])
"attach
execute "normal! \<C-r>"
execute "normal! 1GrX"
:g/a/m0
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:2,3j
execute "normal! \<C-r>"
execute "normal! uu"
execute "normal! 5Go}\<Esc>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:$d
"---
call setline(1, [''])
"attach
execute "normal! \<C-r>"
:t0
:1,2d|3d
"---
call setline(1, [''])
"attach
:2,3j
:g/^/t.
:sort
"---
call setline(1, ['only'])
"attach
execute "normal! 1Gyyp"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:2,3>
"---
call setline(1, ['only'])
"attach
execute "normal! 1Gcip-\<Esc>"
:g/^/t.
:1,2d|3d
:2,3normal ddp
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 6GgUl"
"---
call setline(1, [''])
"attach
execute "normal! 1G\<C-v>jIx\<Esc>"
:$d
:r!echo hi
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1G2J"
execute "normal! 1Go}\<Esc>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:%normal Ax
:sort
execute "normal! \<C-r>"
"---
call setline(1, ['only'])
"attach
execute "normal! u"
execute "normal! 1Gp"
execute "normal! 1Gd3w"
"---
call setline(1, [''])
"attach
:1,2d|3d
execute "normal! \<C-r>"
:2put =['p','q']
"---
call setline(1, ['a', ''])
"attach
:2,3normal ddp
:2,4m$
execute "normal! u"
"---
call setline(1, ['a', ''])
"attach
:$put =['p']
execute "normal! 1Gox\<C-c>"
"---
call setline(1, ['a', ''])
"attach
execute "normal! uu"
"---
call setline(1, ['only'])
"attach
execute "normal! 1G>>"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! uu"
execute "normal! 12G\<C-v>jlx"
execute "normal! 10Gddjp"
execute "normal! 2Gddp"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:m+1
"---
call setline(1, [''])
"attach
execute "normal! 1G\<C-v>jlx"
:%s/\n//
execute "normal! 1Gdd"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:%normal Ax
"---
call setline(1, ['only'])
"attach
execute "normal! \<C-r>"
execute "normal! 1GddkP"
execute "normal! 1Gox\<C-c>"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:1,2d|3d
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! u"
execute "normal! \<C-r>"
"---
call setline(1, [''])
"attach
execute "normal! uu"
execute "normal! 1Gyyjp"
execute "normal! 1GO\<Esc>"
:1d
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:g/x/d
execute "normal! 5GyyP"
"---
call setline(1, ['only'])
"attach
execute "normal! 1Gdap"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:2,3>
execute "normal! 5Gyyp"
:%s/\n//
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 6Gddjp"
execute "normal! 8Gdgg"
execute "normal! 10Gdj"
execute "normal! 7GyyP"
"---
call setline(1, [''])
"attach
execute "normal! 1Gcip-\<Esc>"
:1d
execute "normal! 1Gdj"
:s/x/y/
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:t0
:2,4m$
execute "normal! 13G2J"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:1d
"---
call setline(1, ['a', ''])
"attach
execute "normal! 2G2yyP"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 2Gddu"
"---
call setline(1, ['only'])
"attach
execute "normal! 1G\<C-v>jIx\<Esc>"
:%s/\n//
:2,3j
:1,2t$
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! uu"
execute "normal! uu"
execute "normal! \<C-r>"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:1,2t$
execute "normal! 1Gx"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:r!echo hi
execute "normal! 1GVjd"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 8GVjd"
execute "normal! uu"
execute "normal! uu"
execute "normal! 8Gyyp"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! \<C-r>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:>
"---
call setline(1, [''])
"attach
execute "normal! 1GddkP"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:1,2t$
execute "normal! u"
execute "normal! \<C-r>"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:%normal Ax
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 5G2J"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:2,4m$
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:g/x/d
execute "normal! \<C-r>"
execute "normal! 9G3J"
:2,3normal ddp
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 6GS\<Esc>"
"---
call setline(1, ['only'])
"attach
execute "normal! 1GVjc-\<Esc>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! \<C-r>"
:%s/a/b/
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! uu"
"---
call setline(1, [''])
"attach
:%j
execute "normal! 1Gvjd"
execute "normal! uu"
execute "normal! u"
"---
call setline(1, ['only'])
"attach
execute "normal! 1GVjy"
:m+1
execute "normal! 1GJ"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:m-2
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 8G3J"
:2,3>
:0put =['p']
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! u"
execute "normal! 7GddkP"
:2,3normal ddp
"---
call setline(1, ['a', ''])
"attach
execute "normal! uu"
execute "normal! 2Gcip-\<Esc>"
:g/a/m0
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! \<C-r>"
execute "normal! \<C-r>"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 2GS\<Esc>"
execute "normal! 5GddkP"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1Gd}"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 9Gd}"
execute "normal! uu"
execute "normal! \<C-r>"
execute "normal! \<C-r>"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 11Gdap"
:%s/a/b/
execute "normal! u"
execute "normal! 6GccZ\<Esc>"
"---
call setline(1, [''])
"attach
execute "normal! 1GyyP"
execute "normal! 1G>>"
execute "normal! u"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 2G>>"
"---
call setline(1, ['only'])
"attach
execute "normal! u"
execute "normal! u"
execute "normal! \<C-r>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:t0
:3,5d
:g/a/m0
:2,3j
"---
call setline(1, ['only'])
"attach
execute "normal! 1G2cc"
:1,2t$
execute "normal! 1G3J"
execute "normal! 1G\<C-v>jIx\<Esc>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:%s/a/b/
execute "normal! uu"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:g/a/m0
:%s/\n//
execute "normal! 5GA {\<Esc>"
execute "normal! 7GgUU"
"---
call setline(1, ['only'])
"attach
:1,2d|3d
execute "normal! 1Gox\<C-c>"
"---
call setline(1, ['only'])
"attach
execute "normal! 1Gdd"
:t.
execute "normal! 1G3dd"
execute "normal! 1Gyyjp"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 3Gdj"
:g/x/d
execute "normal! 7Gyyp"
"---
call setline(1, ['only'])
"attach
:%s/a/b/
execute "normal! 1GyyP"
execute "normal! 1Gox\<C-c>"
"---
call setline(1, ['a', ''])
"attach
:$d
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:m-2
execute "normal! u"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:t.
:m0
"---
call setline(1, ['only'])
"attach
:1,2d|3d
:1,2d|3d
:2,4m$
execute "normal! 1Gix\<Esc>"
"---
call setline(1, ['a', ''])
"attach
execute "normal! uu"
"---
call setline(1, ['a', ''])
"attach
execute "normal! uu"
"---
call setline(1, ['a', ''])
"attach
:$d
execute "normal! 1Gdd"
execute "normal! uu"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:3,5d
:t.
:sort
execute "normal! \<C-r>"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1GA {\<Esc>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 10GgJ"
:>
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 6Gd3w"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:m-2
:2,3normal ddp
execute "normal! 3GA {\<Esc>"
execute "normal! 3GdGu"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 3Gcc"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 5Gd}"
execute "normal! 12GA\<CR>x\<Esc>"
:%s/a/b/
execute "normal! 10G2J"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 2GgUl"
:2,3>
execute "normal! u"
:t0
"---
call setline(1, ['only'])
"attach
execute "normal! 1GgJ"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! u"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 2GdGu"
:m+1
execute "normal! \<C-r>"
:%j
"---
call setline(1, ['a', ''])
"attach
:t0
execute "normal! uu"
execute "normal! uu"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1Gi\<CR>\<Esc>"
execute "normal! 2GgUl"
execute "normal! 2GA\<CR>x\<Esc>"
:%j
"---
call setline(1, [''])
"attach
execute "normal! 1Gddp"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 2Gdd"
:2put =['p','q']
execute "normal! 1Gyyp"
:g/^/t.
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! uu"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! uu"
"---
call setline(1, [''])
"attach
execute "normal! u"
execute "normal! 1Gcip-\<Esc>"
:%s/a/b/
:1d
"---
call setline(1, ['only'])
"attach
execute "normal! 1Ga\<C-h>\<Esc>"
execute "normal! 1G~"
execute "normal! 1Gddjp"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:2put =['p','q']
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 7Gdd"
:m0
:s/x/y/
"---
call setline(1, [''])
"attach
execute "normal! 1Gddjp"
execute "normal! uu"
execute "normal! 1Gcip-\<Esc>"
execute "normal! 1GP"
"---
call setline(1, ['only'])
"attach
execute "normal! uu"
execute "normal! 1G2J"
"---
call setline(1, ['only'])
"attach
execute "normal! 1Gddp"
execute "normal! 1Gyyjp"
execute "normal! 1Gdw"
"---
call setline(1, ['a', ''])
"attach
:%s/a/b/
execute "normal! 2Gyyp"
execute "normal! u"
:2,4m$
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! uu"
execute "normal! 5GJ"
execute "normal! 9GO\<Esc>"
execute "normal! 10G2cc"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! uu"
execute "normal! 6G2cc"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 3Ga\<C-h>\<Esc>"
"---
call setline(1, ['only'])
"attach
:1,2d|3d
execute "normal! \<C-r>"
execute "normal! \<C-r>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 7Go}\<Esc>"
"---
call setline(1, [''])
"attach
execute "normal! u"
execute "normal! 1Gi\<CR>\<Esc>"
:g/^$/d
execute "normal! u"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:g/^/t.
:g/^/t.
execute "normal! 12Gvjd"
"---
call setline(1, [''])
"attach
execute "normal! 1G3dd"
execute "normal! 1GcwZ\<Esc>"
execute "normal! 1G\<C-v>jlx"
execute "normal! 1Gddp"
"---
call setline(1, ['only'])
"attach
:r!echo hi
:sort
execute "normal! 1Gdk"
execute "normal! \<C-r>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! \<C-r>"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 2GP"
:%j
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1GVjc-\<Esc>"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:1,2d|3d
execute "normal! uu"
:2,4m$
"---
call setline(1, [''])
"attach
execute "normal! 1GddkP"
execute "normal! 1Go}\<Esc>"
execute "normal! 1GO\<Esc>"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 6GP"
execute "normal! 8Go\<Esc>"
execute "normal! 9G5x"
:2,3normal ddp
"---
call setline(1, ['only'])
"attach
execute "normal! 1GgUU"
execute "normal! u"
execute "normal! u"
execute "normal! 1Gdd"
"---
call setline(1, [''])
"attach
execute "normal! u"
:%d
:0put =['p']
:g/^/t.
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! \<C-r>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 6GyyP"
execute "normal! u"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! \<C-r>"
execute "normal! 3GA {\<Esc>"
execute "normal! 6GP"
"---
call setline(1, [''])
"attach
execute "normal! 1Gdj"
execute "normal! u"
execute "normal! 1GA {\<Esc>"
"---
call setline(1, ['a', ''])
"attach
:1,2d|3d
execute "normal! 2Gxp"
"---
call setline(1, [''])
"attach
execute "normal! 1GdGu"
:2,3>
execute "normal! \<C-r>"
execute "normal! 1Gdw"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1Gcip-\<Esc>"
execute "normal! 2G3J"
:%s/a/b/
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 3G2cc"
execute "normal! 4Gdk"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1GO{\<Esc>"
execute "normal! 1G<<"
execute "normal! u"
execute "normal! 2Gd}"
"---
call setline(1, ['only'])
"attach
execute "normal! u"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:$d
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:sort
:g/x/d
"---
call setline(1, ['a', ''])
"attach
execute "normal! uu"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:%d
:1d
execute "normal! 1Gdd"
:sort
"---
call setline(1, ['only'])
"attach
:g/a/m0
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 6G~"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:sort
execute "normal! u"
execute "normal! u"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:g/^$/d
execute "normal! 5GO{\<Esc>"
:%d
execute "normal! 2GO\<Esc>"
"---
call setline(1, ['a', ''])
"attach
:$d
"---
call setline(1, ['a', ''])
"attach
execute "normal! uu"
execute "normal! 2Gix\<Esc>"
:2,4m$
:>
"---
call setline(1, ['a', ''])
"attach
execute "normal! u"
execute "normal! 1GSx\<Esc>"
execute "normal! \<C-r>"
execute "normal! 1Gi\<CR>\<Esc>"
"---
call setline(1, [''])
"attach
execute "normal! \<C-r>"
execute "normal! 1Gd3w"
:>
execute "normal! 1Gvjd"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 3G2J"
execute "normal! \<C-r>"
:$put =['p']
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 5Gdj"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! \<C-r>"
execute "normal! 3G2yyP"
execute "normal! 7GgUl"
execute "normal! 5Gox\<C-c>"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 3Gddjp"
execute "normal! 1GA\<CR>x\<Esc>"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1G2cc"
execute "normal! 1GccZ\<Esc>"
:2,3j
:1,2t$
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 6GgUl"
:2,3normal ddp
:2,4m$
execute "normal! 2G5x"
"---
call setline(1, ['only'])
"attach
:1d
execute "normal! 1Gddjp"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 6GddkP"
:%s/$/\r/
:%normal Ax
execute "normal! 5GP"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:t0
execute "normal! 6Gox\<C-c>"
execute "normal! 5Gdd"
execute "normal! u"
"---
call setline(1, ['only'])
"attach
execute "normal! \<C-r>"
execute "normal! \<C-r>"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! \<C-r>"
execute "normal! 6GgUU"
:1d
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 2Ga\<C-h>\<Esc>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 3GO{\<Esc>"
execute "normal! 6GgUl"
"---
call setline(1, ['a', ''])
"attach
execute "normal! u"
:%s/a/b/
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:m+1
execute "normal! u"
execute "normal! 3GccZ\<Esc>"
:s/x/y/
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1Gvjd"
:t.
execute "normal! 2Go}\<Esc>"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 1GVjc-\<Esc>"
execute "normal! 7GA\<CR>x\<Esc>"
execute "normal! 6Gdap"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 10Gd}"
:%s/$/\r/
"---
call setline(1, [''])
"attach
execute "normal! \<C-r>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 2GA {\<Esc>"
:3,5d
execute "normal! 4Gxp"
execute "normal! 8GA\<CR>x\<Esc>"
"---
call setline(1, [''])
"attach
execute "normal! 1GdGu"
execute "normal! 1G3dd"
"---
call setline(1, ['only'])
"attach
execute "normal! u"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 5GP"
execute "normal! 1Gdj"
:2,3>
"---
call setline(1, ['a', ''])
"attach
:%s/a/b/
execute "normal! 2GgUU"
execute "normal! 1Gddjp"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 2GP"
"---
call setline(1, ['only'])
"attach
execute "normal! 1Gdap"
:s/x/y/
:g/x/d
execute "normal! uu"
"---
call setline(1, [''])
"attach
execute "normal! u"
"---
call setline(1, [''])
"attach
execute "normal! uu"
execute "normal! uu"
execute "normal! 1G5x"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:2,3>
:%j
"---
call setline(1, ['only'])
"attach
execute "normal! 1Gx"
execute "normal! 1Gx"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:%j
execute "normal! uu"
execute "normal! 5GSx\<Esc>"
execute "normal! u"
"---
call setline(1, [''])
"attach
execute "normal! 1GA {\<Esc>"
"---
call setline(1, ['a', ''])
"attach
:%normal Ax
execute "normal! u"
execute "normal! 2Gcip-\<Esc>"
execute "normal! 1GVjd"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! uu"
"---
call setline(1, ['a', ''])
"attach
:2,4m$
execute "normal! \<C-r>"
:sort
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:3,5d
execute "normal! uu"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
:g/^/t.
:m-2
execute "normal! 9GJ"
"---
call setline(1, [''])
"attach
execute "normal! u"
execute "normal! 1Gcc"
execute "normal! 1G2yyP"
execute "normal! 1GrX"
"---
call setline(1, ['only'])
"attach
:2,4m$
:2,3j
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 10Gdj"
execute "normal! u"
:0put =['p']
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 3GgUl"
:1,2d|3d
execute "normal! 7Gyyp"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 6GccZ\<Esc>"
:t0
"---
call setline(1, ['a', ''])
"attach
:1,2d|3d
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:g/^$/d
execute "normal! 3G3dd"
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
:m-2
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! \<C-r>"
execute "normal! 7G2cc"
:m+1
:2put =['p','q']
"---
call setline(1, ['a', ''])
"attach
:%normal Ax
execute "normal! 2Gddp"
execute "normal! 2Gcc"
"---
call setline(1, ['a', ''])
"attach
execute "normal! uu"
execute "normal! u"
"---
call setline(1, ['a', ''])
"attach
:$d
execute "normal! uu"
"---
call setline(1, [''])
"attach
execute "normal! uu"
:g/^/t.
"---
call setline(1, ['only'])
"attach
:m+1
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 4Gdj"
execute "normal! 12Gdd"
execute "normal! 11GdGu"
execute "normal! \<C-r>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:g/^$/d
:2,3j
execute "normal! 8GA {\<Esc>"
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! 3GVjy"
execute "normal! uu"
"---
call setline(1, ['a', ''])
"attach
:m-2
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
execute "normal! u"
:m0
execute "normal! 9G\<C-v>jlx"
execute "normal! uu"
"---
call setline(1, ['a', ''])
"attach
execute "normal! 1Gix\<Esc>"
execute "normal! 2Gdgg"
execute "normal! 2G\<C-v>jIx\<Esc>"
"---
call setline(1, ['a', ''])
"attach
execute "normal! uu"
"---
call setline(1, ['only'])
"attach
:%s/a/b/
"---
call setline(1, ['', 'a', '', '', 'bb', '', 'c'])
"attach
execute "normal! 2GVjy"
:2put =['p','q']
:s/x/y/
"---
call setline(1, ['#include <a.h>', '', 'int main(void) {', '    if (x) {', '        y();', '    }', '', '    return 0;', '}', ''])
"attach
:sort
execute "normal! 8GrX"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! u"
"---
call setline(1, ['# Title', '', 'text a', 'text b', '', '## Sub', '- item', '  - nested', '', '```', 'code', '```', 'last'])
"attach
execute "normal! 11Gi\<C-h>\<Esc>"
execute "normal! uu"
"---
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
"attach
execute "normal! 9Gddp"
execute "normal! 9Gdap"
execute "normal! 5G2J"
execute "normal! 12Gox\<C-c>"
execute "normal! 1Go// x\<Esc>"
"---
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
"attach
:m0
execute "normal! 12Gix\<Esc>"
execute "normal! 9Gdap"
execute "normal! 11GS\<Esc>"
execute "normal! 3Gddp"
execute "normal! 8Go}\<Esc>"
"---
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
"attach
:$d
execute "normal! 12Gdap"
execute "normal! 7Go}\<Esc>"
execute "normal! 10Gdap"
"---
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
"attach
execute "normal! 6Gp"
execute "normal! 7Gx"
:s/x/y/
execute "normal! 12Gix\<Esc>"
execute "normal! 5GO{\<Esc>"
execute "normal! 3GS\<Esc>"
"---
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
"attach
execute "normal! 12G>>"
execute "normal! 12G3dd"
execute "normal! 4GJ"
execute "normal! 3Gdap"
"---
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
"attach
execute "normal! 8G>>"
execute "normal! 11GJ"
execute "normal! 11GA {\<Esc>"
execute "normal! 12Go}\<Esc>"
execute "normal! 5Gddp"
"---
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
"attach
execute "normal! 6GS\<Esc>"
execute "normal! 10Gdap"
execute "normal! 7Go## H\<CR>t\<Esc>"
:m0
execute "normal! 4Gu"
execute "normal! 1G\<C-r>"