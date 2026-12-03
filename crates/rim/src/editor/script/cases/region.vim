set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 1, 1, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 2, 0], [0, 4, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2, 0], [0, 1, 12, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 2147483647, 0], [0, 6, 7, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 1, 0], [0, 4, 1, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 2, 0], [0, 5, 10, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 4, 3, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 19, 0], [0, 1, 10, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 4, 3, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 4, 0], [0, 5, 7, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 15, 0], [0, 4, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 2, 0], [0, 5, 3, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 7, 0], [0, 6, 5, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 5, 2147483647, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 16, 0], [0, 5, 4, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 12, 0], [0, 2, 1, 0], {'type': "\<C-v>3", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 8, 0], [0, 6, 2, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 9, 0], [0, 1, 9, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 21, 0], [0, 5, 4, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 3, 0], [0, 5, 8, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 16, 0], [0, 3, 5, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 6, 0], [0, 2, 4, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 3, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 1, 0], [0, 1, 7, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 4, 0], [0, 5, 3, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 3, 0], [0, 2, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2, 0], [0, 4, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 4, 8, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2, 0], [0, 1, 12, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 1, 0], [0, 2, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 8, 0], [0, 1, 11, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 2, 2, 0], {'type': "\<C-v>3", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 4, 0], [0, 2, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 2, 0], [0, 1, 5, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 14, 0], [0, 4, 2147483647, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 9, 0], [0, 4, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 14, 0], [0, 1, 14, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 11, 0], [0, 6, 12, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 2, 2, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 13, 0], [0, 6, 8, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 1, 0], [0, 4, 2147483647, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 4, 9, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 4, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 2, 1, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 10, 0], [0, 4, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 2, 0], [0, 2, 12, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 21, 0], [0, 2, 1, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 13, 0], [0, 6, 5, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 5, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 2, 0], [0, 2, 7, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 7, 0], [0, 5, 2, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 15, 0], [0, 1, 8, 0], {'type': "\<C-v>3", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 2, 12, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 7, 0], [0, 6, 2, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 1, 0], [0, 3, 1, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 13, 0], [0, 3, 1, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 15, 0], [0, 3, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 10, 0], [0, 6, 6, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 1, 0], [0, 4, 2147483647, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 1, 0], [0, 5, 4, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 6, 0], [0, 2, 2, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 11, 0], [0, 6, 4, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2, 0], [0, 5, 2, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 3, 0], [0, 2, 2147483647, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 1, 0], [0, 5, 1, 0], {'type': "\<C-v>3", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 6, 0], [0, 1, 4, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 3, 4, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 9, 0], [0, 3, 2147483647, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 9, 0], [0, 5, 5, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 6, 0], [0, 4, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 14, 0], [0, 5, 1, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 10, 0], [0, 5, 5, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 5, 2, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 5, 0], [0, 5, 3, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 13, 0], [0, 4, 2147483647, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 16, 0], [0, 2, 2147483647, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 3, 0], [0, 1, 16, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 2, 2147483647, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 2, 0], [0, 3, 4, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 12, 0], [0, 5, 2, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 15, 0], [0, 2, 10, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 2, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 3, 0], [0, 2, 13, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2, 0], [0, 3, 2147483647, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 12, 0], [0, 2, 2147483647, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 1, 0], [0, 3, 3, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 15, 0], [0, 3, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 12, 0], [0, 4, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 7, 0], [0, 5, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 13, 0], [0, 1, 6, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 1, 0], [0, 4, 9, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 1, 0], [0, 1, 2147483647, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 1, 0], [0, 3, 2147483647, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 3, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 3, 0], [0, 4, 9, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 6, 0], [0, 1, 18, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 8, 0], [0, 1, 21, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 1, 0], [0, 5, 4, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 4, 0], [0, 3, 2147483647, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2, 0], [0, 3, 1, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 4, 0], [0, 6, 4, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 4, 0], [0, 6, 4, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 8, 0], [0, 6, 6, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 10, 0], [0, 3, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 2, 5, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 16, 0], [0, 1, 6, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 13, 0], [0, 5, 6, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 2, 0], [0, 2, 11, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 3, 0], [0, 1, 8, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 3, 0], [0, 5, 8, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 2, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 16, 0], [0, 2, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 21, 0], [0, 4, 7, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2147483647, 0], [0, 2, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 7, 0], [0, 2, 7, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 9, 0], [0, 5, 14, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 11, 0], [0, 4, 1, 0], {'type': "\<C-v>3", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 4, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 5, 0], [0, 1, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 1, 0], [0, 2, 2147483647, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2, 0], [0, 3, 2147483647, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2147483647, 0], [0, 5, 4, 0], {'type': "\<C-v>3", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 4, 0], [0, 5, 9, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 9, 0], [0, 2, 14, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 4, 0], [0, 1, 13, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 11, 0], [0, 4, 9, 0], {'type': "\<C-v>", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 9, 0], [0, 6, 5, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 9, 0], [0, 2, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 14, 0], [0, 5, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 4, 0], [0, 6, 4, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 9, 0], [0, 6, 11, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 5, 14, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 2, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 2, 13, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 4, 7, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 5, 0], [0, 2, 14, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 9, 0], [0, 3, 4, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 9, 0], [0, 1, 12, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2147483647, 0], [0, 4, 6, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 12, 0], [0, 5, 6, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 2, 2, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 1, 0], [0, 5, 2147483647, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 4, 0], [0, 1, 17, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 5, 0], [0, 2, 8, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 5, 0], [0, 4, 2147483647, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 4, 2147483647, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 6, 0], [0, 4, 3, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 3, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 1, 0], [0, 1, 14, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 3, 2147483647, 0], {'type': "\<C-v>3", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 5, 0], [0, 1, 8, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 5, 15, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 7, 0], [0, 5, 4, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 2147483647, 0], [0, 1, 7, 0], {'type': "\<C-v>3", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 7, 0], [0, 1, 12, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 19, 0], [0, 4, 8, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 2, 2, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 4, 0], [0, 1, 16, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 1, 16, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 5, 0], [0, 6, 4, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 1, 0], [0, 4, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 4, 8, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 2, 0], [0, 1, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 3, 0], [0, 2, 1, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 2147483647, 0], [0, 4, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 7, 0], [0, 5, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 7, 0], [0, 1, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 8, 0], [0, 1, 15, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 4, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 1, 0], [0, 3, 2147483647, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 6, 0], [0, 3, 3, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 1, 0], [0, 2, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 10, 0], [0, 1, 16, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 4, 0], [0, 5, 10, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 9, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 6, 8, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 3, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 14, 0], [0, 4, 2147483647, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 2147483647, 0], [0, 3, 5, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 4, 0], [0, 5, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 5, 0], [0, 6, 2147483647, 0], {'type': "\<C-v>", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 9, 0], [0, 1, 15, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 1, 0], [0, 4, 3, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 5, 3, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 8, 0], [0, 1, 19, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2, 0], [0, 1, 18, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 8, 0], [0, 2, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 2, 2, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 4, 0], [0, 4, 4, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2, 0], [0, 5, 1, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 1, 14, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2147483647, 0], [0, 3, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 16, 0], [0, 1, 15, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2, 0], [0, 3, 2147483647, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 4, 3, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 10, 0], [0, 2, 2147483647, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 3, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 5, 0], [0, 4, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 1, 10, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 1, 0], [0, 1, 3, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 18, 0], [0, 4, 3, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 21, 0], [0, 4, 6, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 4, 0], [0, 2, 10, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 5, 0], [0, 4, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 1, 0], [0, 1, 18, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2, 0], [0, 3, 1, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 15, 0], [0, 6, 2147483647, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 1, 0], [0, 6, 11, 0], {'type': "\<C-v>", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 19, 0], [0, 1, 15, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 1, 0], [0, 4, 6, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 3, 3, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 16, 0], [0, 4, 2147483647, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 2, 1, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 10, 0], [0, 1, 17, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 6, 12, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 10, 0], [0, 4, 1, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 6, 0], [0, 4, 3, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 6, 0], [0, 4, 3, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 1, 0], [0, 1, 12, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 1, 15, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 11, 0], [0, 6, 1, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 5, 0], [0, 3, 3, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 7, 0], [0, 6, 8, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 3, 1, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 15, 0], [0, 2, 12, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 4, 0], [0, 1, 21, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 1, 0], [0, 3, 4, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 9, 0], [0, 5, 4, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 11, 0], [0, 4, 2147483647, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 14, 0], [0, 4, 9, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 4, 0], [0, 5, 10, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 10, 0], [0, 6, 5, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2, 0], [0, 2, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 2, 2, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 1, 0], [0, 6, 12, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 19, 0], [0, 4, 9, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 2, 1, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 8, 0], [0, 6, 12, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 2147483647, 0], [0, 5, 12, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 4, 0], [0, 4, 9, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 13, 0], [0, 1, 15, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 4, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 10, 0], [0, 3, 5, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 5, 4, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 9, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 2, 0], [0, 4, 2147483647, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 14, 0], [0, 4, 2147483647, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 12, 0], [0, 6, 10, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 1, 0], [0, 3, 2, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 1, 0], [0, 4, 1, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 8, 0], [0, 5, 3, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 1, 0], [0, 3, 1, 0], {'type': "\<C-v>3", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 4, 1, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 4, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 9, 0], [0, 5, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 2147483647, 0], [0, 3, 1, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 13, 0], [0, 1, 10, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 1, 0], [0, 3, 2, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 12, 0], [0, 1, 12, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 9, 0], [0, 6, 12, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 2, 1, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 12, 0], [0, 4, 2147483647, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 8, 0], [0, 5, 15, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 5, 12, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 7, 0], [0, 4, 9, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 9, 0], [0, 3, 1, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 3, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2, 0], [0, 2, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2, 0], [0, 1, 11, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 1, 0], [0, 2, 13, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 6, 8, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 4, 0], [0, 3, 1, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 11, 0], [0, 3, 1, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 2147483647, 0], [0, 5, 3, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 12, 0], [0, 3, 4, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 11, 0], [0, 2, 11, 0], {'type': "\<C-v>3", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 1, 14, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 6, 0], [0, 3, 5, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 1, 0], [0, 3, 1, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 2, 9, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 6, 0], [0, 5, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 1, 0], [0, 4, 1, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 3, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 4, 0], [0, 3, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 11, 0], [0, 5, 10, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 4, 2147483647, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 3, 0], [0, 5, 3, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 1, 0], [0, 1, 14, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 4, 4, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 4, 0], [0, 1, 12, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 1, 0], [0, 1, 2147483647, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 14, 0], [0, 5, 9, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 5, 0], [0, 5, 5, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2, 0], [0, 5, 4, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 6, 0], [0, 2, 1, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 4, 1, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2147483647, 0], [0, 5, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 11, 0], [0, 1, 4, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 7, 0], [0, 5, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 13, 0], [0, 6, 9, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 9, 0], [0, 5, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 8, 0], [0, 2, 14, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 2, 13, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 8, 0], [0, 6, 3, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 4, 4, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 1, 0], [0, 1, 16, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 15, 0], [0, 1, 9, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 5, 0], [0, 4, 1, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 4, 0], [0, 3, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2, 0], [0, 1, 15, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 1, 0], [0, 3, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 5, 0], [0, 3, 5, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 5, 11, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 4, 0], [0, 5, 4, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 4, 0], [0, 5, 4, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 1, 19, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 10, 0], [0, 4, 2147483647, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 3, 0], [0, 5, 5, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 2, 0], [0, 3, 2147483647, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 1, 0], [0, 4, 2147483647, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 3, 0], [0, 5, 2147483647, 0], {'type': "\<C-v>3", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 2147483647, 0], [0, 4, 1, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 3, 2147483647, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 4, 0], [0, 4, 3, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 7, 0], [0, 3, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 1, 0], [0, 4, 4, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 8, 0], [0, 3, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 2, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 18, 0], [0, 1, 7, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 15, 0], [0, 4, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 11, 0], [0, 2, 9, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 12, 0], [0, 6, 6, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 5, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2, 0], [0, 2, 2147483647, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2, 0], [0, 1, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 1, 15, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 12, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 5, 1, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 1, 0], [0, 5, 4, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 3, 2, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 3, 0], [0, 1, 10, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 4, 0], [0, 3, 1, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 4, 1, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 1, 0], [0, 4, 3, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 15, 0], [0, 2, 7, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 7, 0], [0, 2, 11, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 13, 0], [0, 4, 7, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 4, 0], [0, 3, 2147483647, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 4, 0], [0, 5, 4, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 2, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 2147483647, 0], [0, 3, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 2147483647, 0], [0, 3, 2147483647, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 3, 0], [0, 4, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2147483647, 0], [0, 4, 7, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 2, 0], [0, 4, 1, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 1, 0], [0, 2, 3, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 4, 0], [0, 2, 2, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 2147483647, 0], [0, 2, 2, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 1, 0], [0, 3, 2, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 6, 13, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 4, 0], [0, 2, 6, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2147483647, 0], [0, 4, 4, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 2, 0], [0, 6, 3, 0], {'type': "\<C-v>3", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 2, 0], [0, 3, 2147483647, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 4, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 10, 0], [0, 2, 2, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 15, 0], [0, 4, 1, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 2, 2, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 1, 0], [0, 3, 2147483647, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 4, 0], [0, 2, 2, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 7, 0], [0, 3, 1, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 2, 0], [0, 1, 1, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 21, 0], [0, 3, 1, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 1, 10, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 1, 0], [0, 3, 2147483647, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 8, 0], [0, 1, 6, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 8, 0], [0, 3, 5, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 4, 0], [0, 2, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 1, 2147483647, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 9, 0], [0, 3, 2, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 1, 0], [0, 3, 4, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 6, 0], [0, 3, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 8, 0], [0, 3, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 1, 0], [0, 6, 4, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 11, 0], [0, 5, 4, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 4, 2147483647, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 1, 15, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 7, 0], [0, 5, 3, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 14, 0], [0, 1, 2147483647, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 1, 0], [0, 5, 3, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 5, 0], [0, 1, 3, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 1, 14, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 3, 0], [0, 5, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 3, 0], [0, 2, 5, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 1, 0], [0, 3, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 4, 7, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 3, 0], [0, 6, 3, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 4, 8, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 8, 0], [0, 5, 12, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 1, 0], [0, 3, 2147483647, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 2, 2147483647, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 3, 2147483647, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 1, 7, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 3, 0], [0, 5, 3, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 3, 0], [0, 5, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 8, 0], [0, 3, 3, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 7, 0], [0, 4, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 4, 0], [0, 4, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 9, 0], [0, 4, 2147483647, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 4, 8, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 11, 0], [0, 5, 15, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 13, 0], [0, 6, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 6, 0], [0, 2, 2, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 10, 0], [0, 4, 2147483647, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 4, 0], [0, 5, 6, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 3, 0], [0, 3, 4, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 2, 1, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 17, 0], [0, 2, 5, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 10, 0], [0, 6, 8, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 2147483647, 0], [0, 3, 5, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 3, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 3, 0], [0, 6, 4, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 2147483647, 0], [0, 2, 2, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 1, 0], [0, 6, 1, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 2, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 2, 2, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 6, 0], [0, 2, 2, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 5, 1, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 12, 0], [0, 3, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 1, 1, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 7, 0], [0, 4, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 16, 0], [0, 6, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 5, 4, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 10, 0], [0, 3, 4, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2, 0], [0, 5, 2147483647, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2147483647, 0], [0, 5, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 7, 0], [0, 4, 9, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 1, 0], [0, 1, 8, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 1, 0], [0, 6, 3, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 16, 0], [0, 4, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 1, 0], [0, 3, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 7, 0], [0, 5, 3, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 5, 0], [0, 3, 2, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 3, 0], [0, 4, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 5, 4, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 10, 0], [0, 5, 15, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 5, 0], [0, 1, 7, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2147483647, 0], [0, 2, 1, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 4, 0], [0, 3, 5, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 1, 13, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 1, 0], [0, 3, 1, 0], {'type': "\<C-v>3", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 2147483647, 0], [0, 4, 9, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 14, 0], [0, 1, 7, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2, 0], [0, 2, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 1, 0], [0, 4, 8, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 1, 2147483647, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 1, 0], [0, 4, 1, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 2, 5, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 15, 0], [0, 4, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 4, 6, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 11, 0], [0, 1, 15, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 2, 1, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 10, 0], [0, 1, 8, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2, 0], [0, 1, 18, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 2, 0], [0, 6, 4, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2147483647, 0], [0, 3, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2, 0], [0, 2, 2147483647, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 7, 0], [0, 2, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 7, 0], [0, 2, 12, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 3, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 2, 0], [0, 1, 8, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 2, 2147483647, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 3, 2147483647, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 1, 0], [0, 4, 2147483647, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 1, 0], [0, 3, 1, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 4, 0], [0, 3, 2147483647, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 3, 0], [0, 6, 2, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 2147483647, 0], [0, 2, 5, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 11, 0], [0, 4, 1, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 1, 18, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 14, 0], [0, 2, 12, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 1, 0], [0, 3, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 6, 3, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 14, 0], [0, 5, 8, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 7, 0], [0, 5, 2147483647, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 4, 0], [0, 1, 12, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 5, 2147483647, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 1, 7, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 5, 0], [0, 1, 3, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2, 0], [0, 1, 7, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 6, 0], [0, 1, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 2, 2147483647, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 2, 0], [0, 2, 11, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 4, 0], [0, 4, 8, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 4, 0], [0, 3, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 1, 10, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 2147483647, 0], [0, 2, 10, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 3, 0], [0, 3, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 2, 0], [0, 1, 17, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 1, 0], [0, 3, 4, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 5, 11, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2147483647, 0], [0, 1, 7, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 13, 0], [0, 6, 3, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 1, 0], [0, 1, 18, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 1, 0], [0, 6, 1, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 1, 21, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 1, 7, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 9, 0], [0, 2, 2, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 3, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 3, 1, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 2, 1, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 5, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 10, 0], [0, 6, 9, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 1, 0], [0, 2, 13, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 2147483647, 0], [0, 4, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 11, 0], [0, 4, 9, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 13, 0], [0, 4, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 1, 0], [0, 2, 2, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 8, 0], [0, 3, 3, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2, 0], [0, 2, 1, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 5, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 7, 0], [0, 3, 3, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 5, 4, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 7, 0], [0, 6, 11, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2147483647, 0], [0, 2, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 4, 4, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 5, 11, 0], {'type': "\<C-v>3", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 1, 0], [0, 4, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 10, 0], [0, 6, 9, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 21, 0], [0, 5, 1, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 14, 0], [0, 1, 14, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 12, 0], [0, 3, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 5, 0], [0, 6, 12, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 1, 0], [0, 2, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 19, 0], [0, 5, 4, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 7, 0], [0, 4, 8, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 1, 0], [0, 1, 14, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 11, 0], [0, 4, 1, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 5, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 14, 0], [0, 2, 1, 0], {'type': "\<C-v>", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 18, 0], [0, 1, 4, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2147483647, 0], [0, 1, 7, 0], {'type': "\<C-v>3", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 8, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 3, 1, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 2, 1, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 4, 0], [0, 3, 2147483647, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 4, 0], [0, 1, 7, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 19, 0], [0, 5, 1, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 4, 0], [0, 2, 10, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 1, 6, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 2, 0], [0, 1, 16, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 4, 0], [0, 5, 2, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 13, 0], [0, 3, 2, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 4, 7, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 1, 0], [0, 2, 12, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 15, 0], [0, 5, 14, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 17, 0], [0, 6, 5, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 1, 0], [0, 1, 4, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 5, 3, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 11, 0], [0, 1, 2, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 2147483647, 0], [0, 1, 15, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 2147483647, 0], [0, 5, 4, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 6, 0], [0, 3, 2, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 6, 0], [0, 4, 2147483647, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 1, 0], [0, 1, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 12, 0], [0, 3, 3, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 4, 3, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 4, 0], [0, 4, 1, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 5, 2, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 10, 0], [0, 6, 7, 0], {'type': "\<C-v>3", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 5, 0], [0, 2, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2147483647, 0], [0, 2, 1, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 3, 0], [0, 2, 3, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 2, 10, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 5, 4, 0], {'type': "\<C-v>", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 10, 0], [0, 6, 3, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 1, 4, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 11, 0], [0, 3, 2147483647, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 6, 0], [0, 4, 2147483647, 0], {'type': "\<C-v>3", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 2, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 4, 0], [0, 2, 2, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 1, 0], [0, 5, 7, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 4, 0], [0, 2, 7, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 9, 0], [0, 3, 1, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 13, 0], [0, 3, 5, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 3, 0], [0, 4, 2147483647, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 6, 0], [0, 3, 1, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 7, 0], [0, 2, 10, 0], {'type': "\<C-v>", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 2, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 21, 0], [0, 5, 2147483647, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 2147483647, 0], [0, 4, 2147483647, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 11, 0], [0, 4, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 4, 0], [0, 5, 4, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2, 0], [0, 1, 15, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 2, 2, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 12, 0], [0, 1, 9, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 4, 0], [0, 5, 8, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 1, 0], [0, 3, 1, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 1, 0], [0, 5, 8, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2, 0], [0, 1, 13, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 5, 0], [0, 4, 2147483647, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 7, 0], [0, 2, 1, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 6, 0], [0, 2, 2, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 14, 0], [0, 2, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 4, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 6, 0], [0, 2, 8, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 6, 0], [0, 1, 14, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 16, 0], [0, 2, 1, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 2147483647, 0], [0, 6, 4, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2147483647, 0], [0, 5, 2147483647, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 5, 1, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 3, 0], [0, 4, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 1, 0], [0, 5, 1, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 7, 0], [0, 2, 2, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 5, 1, 0], {'type': "\<C-v>", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 13, 0], [0, 3, 1, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 10, 0], [0, 4, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 4, 9, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 2147483647, 0], [0, 3, 2, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 1, 0], [0, 6, 11, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 9, 0], [0, 5, 4, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2, 0], [0, 1, 18, 0], {'type': "\<C-v>3", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 1, 0], [0, 2, 2, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 4, 9, 0], {'type': "\<C-v>3", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 4, 3, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 5, 4, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 1, 0], [0, 5, 12, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 6, 7, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 1, 0], [0, 5, 3, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 1, 18, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 4, 9, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 1, 0], [0, 2, 8, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 9, 0], [0, 4, 1, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 10, 0], [0, 3, 1, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 1, 0], [0, 2, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 8, 0], [0, 3, 2147483647, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 3, 0], [0, 2, 12, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 7, 0], [0, 5, 8, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 2, 0], [0, 4, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 6, 11, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 3, 2147483647, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 2, 2, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 1, 0], [0, 4, 1, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2, 0], [0, 3, 2147483647, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 5, 0], [0, 3, 2147483647, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 4, 2147483647, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 13, 0], [0, 2, 2, 0], {'type': "\<C-v>", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2, 0], [0, 2, 2, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 4, 0], [0, 4, 7, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2, 0], [0, 1, 16, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 4, 0], [0, 4, 7, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 4, 0], [0, 4, 2147483647, 0], {'type': "\<C-v>3", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 3, 0], [0, 4, 8, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 1, 0], [0, 2, 2, 0], {'type': "\<C-v>", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 5, 0], [0, 6, 4, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 1, 0], [0, 3, 3, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 1, 16, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 4, 0], [0, 1, 10, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 2, 0], [0, 3, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 4, 0], [0, 4, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 5, 3, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 5, 0], [0, 5, 4, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 1, 0], [0, 4, 1, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 2147483647, 0], [0, 4, 8, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 2, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 1, 21, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 9, 0], [0, 5, 9, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 12, 0], [0, 5, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 2147483647, 0], [0, 4, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 11, 0], [0, 5, 10, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 4, 1, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2147483647, 0], [0, 5, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 3, 0], [0, 4, 9, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 7, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 1, 5, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 4, 0], [0, 5, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 5, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 4, 0], [0, 1, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 5, 0], [0, 4, 1, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 1, 0], [0, 2, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 16, 0], [0, 1, 11, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 4, 0], [0, 3, 2, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 1, 0], [0, 5, 9, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 3, 0], [0, 1, 13, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 4, 0], [0, 4, 2147483647, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 1, 13, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 10, 0], [0, 6, 5, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 6, 0], [0, 5, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 1, 0], [0, 3, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 2, 0], [0, 3, 5, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 3, 0], [0, 4, 8, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 11, 0], [0, 1, 1, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 15, 0], [0, 5, 13, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 1, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 5, 1, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 4, 0], [0, 6, 7, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 9, 0], [0, 4, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 1, 12, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 1, 2147483647, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 1, 14, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 5, 5, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 3, 1, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 2, 2, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 4, 0], [0, 3, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 1, 0], [0, 1, 7, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 17, 0], [0, 6, 2147483647, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 13, 0], [0, 1, 9, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 18, 0], [0, 4, 3, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 9, 0], [0, 2, 14, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 1, 11, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 7, 0], [0, 5, 2, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 6, 0], [0, 2, 1, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 12, 0], [0, 3, 1, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 2147483647, 0], [0, 6, 7, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 1, 0], [0, 6, 1, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 2, 2147483647, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 5, 2147483647, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2147483647, 0], [0, 2, 1, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 1, 0], [0, 1, 10, 0], {'type': "\<C-v>", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 17, 0], [0, 3, 4, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 2147483647, 0], [0, 3, 3, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 5, 2, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 15, 0], [0, 6, 2147483647, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 2, 0], [0, 6, 13, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 3, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 1, 0], [0, 2, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 6, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2, 0], [0, 3, 1, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2147483647, 0], [0, 1, 1, 0], {'type': "\<C-v>3", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 5, 2147483647, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 1, 0], [0, 4, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 14, 0], [0, 2, 1, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 3, 0], [0, 2, 2147483647, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 14, 0], [0, 2, 3, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 6, 4, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 1, 0], [0, 5, 2147483647, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 1, 0], [0, 4, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 2147483647, 0], [0, 4, 9, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 11, 0], [0, 6, 3, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 5, 6, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 3, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 13, 0], [0, 5, 12, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 14, 0], [0, 2, 9, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 5, 0], [0, 6, 8, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 16, 0], [0, 5, 3, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 5, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 17, 0], [0, 4, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 1, 0], [0, 3, 3, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 11, 0], [0, 4, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 19, 0], [0, 3, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 18, 0], [0, 2, 2, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 1, 0], [0, 5, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 4, 0], [0, 1, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 9, 0], [0, 2, 12, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 8, 0], [0, 6, 2147483647, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 1, 1, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 1, 0], [0, 5, 3, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 7, 0], [0, 4, 2147483647, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 8, 0], [0, 5, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 2, 1, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 6, 0], [0, 4, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 13, 0], [0, 6, 3, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 2, 0], [0, 5, 15, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 4, 3, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 6, 13, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 6, 0], [0, 1, 11, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 10, 0], [0, 2, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 4, 0], [0, 6, 12, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 3, 0], [0, 6, 2, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 4, 9, 0], {'type': "\<C-v>3", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 13, 0], [0, 1, 14, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 16, 0], [0, 5, 3, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 8, 0], [0, 3, 3, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2147483647, 0], [0, 1, 12, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 6, 0], [0, 5, 3, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 7, 0], [0, 2, 1, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 2, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 2, 0], [0, 2, 9, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 6, 0], [0, 1, 2147483647, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 1, 16, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 11, 0], [0, 6, 8, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 1, 0], [0, 3, 3, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 1, 1, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 5, 0], [0, 4, 1, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 3, 2147483647, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 4, 0], [0, 3, 1, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 9, 0], [0, 6, 10, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 1, 0], [0, 4, 1, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 3, 0], [0, 6, 3, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 6, 0], [0, 4, 2147483647, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 1, 0], [0, 1, 15, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 13, 0], [0, 1, 3, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 5, 0], [0, 3, 5, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 3, 0], [0, 3, 2147483647, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 5, 0], [0, 2, 12, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 4, 1, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 4, 0], [0, 1, 13, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 1, 0], [0, 1, 18, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 5, 0], [0, 2, 12, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 2, 0], [0, 5, 7, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 4, 0], [0, 5, 7, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 3, 0], [0, 3, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 1, 14, 0], {'type': "\<C-v>3", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 1, 0], [0, 3, 1, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2147483647, 0], [0, 5, 3, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2, 0], [0, 5, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 1, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 4, 0], [0, 6, 11, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 7, 0], [0, 5, 2, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 11, 0], [0, 1, 6, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 8, 0], [0, 1, 18, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 4, 0], [0, 4, 4, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 8, 0], [0, 1, 4, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 6, 0], [0, 6, 12, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 1, 0], [0, 3, 1, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 3, 1, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 6, 0], [0, 1, 14, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 1, 9, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 4, 0], [0, 2, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 5, 0], [0, 5, 2, 0], {'type': "\<C-v>3", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 4, 0], [0, 3, 2147483647, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 1, 0], [0, 1, 13, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 5, 0], [0, 4, 2147483647, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 9, 0], [0, 1, 1, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 2147483647, 0], [0, 5, 2, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 10, 0], [0, 1, 14, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 4, 0], [0, 3, 5, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 2, 9, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 12, 0], [0, 1, 13, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 12, 0], [0, 2, 8, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 10, 0], [0, 6, 5, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 1, 0], [0, 4, 2147483647, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 3, 1, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 15, 0], [0, 3, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 2, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 5, 8, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 1, 0], [0, 6, 3, 0], {'type': "\<C-v>", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 8, 0], [0, 4, 2147483647, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 2, 0], [0, 5, 1, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 5, 13, 0], {'type': "\<C-v>", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 3, 2147483647, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 17, 0], [0, 1, 11, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 4, 0], [0, 3, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 4, 0], [0, 2, 14, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 3, 1, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 8, 0], [0, 4, 2147483647, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 4, 0], [0, 6, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 6, 0], [0, 1, 2, 0], {'type': "\<C-v>", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 14, 0], [0, 3, 2, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 3, 0], [0, 4, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 3, 0], [0, 5, 6, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 15, 0], [0, 2, 10, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 2147483647, 0], [0, 4, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 3, 0], [0, 3, 1, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 21, 0], [0, 1, 15, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 3, 0], [0, 4, 4, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 13, 0], [0, 1, 3, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 9, 0], [0, 1, 11, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 6, 0], [0, 1, 13, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 5, 3, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 11, 0], [0, 2, 3, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 13, 0], [0, 1, 1, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 1, 14, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 3, 0], [0, 1, 7, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 18, 0], [0, 4, 3, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 3, 0], [0, 2, 2147483647, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 2147483647, 0], [0, 6, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 1, 0], [0, 5, 2, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2147483647, 0], [0, 2, 2, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 5, 0], [0, 6, 11, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 4, 6, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2, 0], [0, 5, 2147483647, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 7, 0], [0, 4, 7, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 6, 0], [0, 4, 2147483647, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 1, 0], [0, 3, 4, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 1, 0], [0, 3, 2147483647, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 3, 0], [0, 5, 2, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 2147483647, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 1, 0], [0, 4, 2147483647, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2, 0], [0, 3, 2147483647, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 1, 0], [0, 3, 2, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2, 0], [0, 2, 1, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 6, 0], [0, 1, 2, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 4, 0], [0, 1, 16, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 4, 2147483647, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 10, 0], [0, 2, 8, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 12, 0], [0, 4, 2147483647, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 4, 1, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 3, 0], [0, 5, 1, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 2, 0], [0, 5, 14, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 10, 0], [0, 1, 14, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 12, 0], [0, 3, 2147483647, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 4, 0], [0, 4, 2147483647, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 3, 0], [0, 6, 3, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 1, 0], [0, 5, 2, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 13, 0], [0, 1, 14, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 3, 2147483647, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 1, 0], [0, 5, 3, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 7, 0], [0, 4, 1, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 3, 3, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 4, 0], [0, 4, 7, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 6, 1, 0], {'type': "\<C-v>3", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 3, 1, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 6, 0], [0, 6, 4, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 7, 0], [0, 5, 3, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 10, 0], [0, 4, 1, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 12, 0], [0, 6, 2147483647, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 1, 0], [0, 2, 4, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 18, 0], [0, 2, 2, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 13, 0], [0, 6, 4, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 5, 0], [0, 4, 2147483647, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 2, 0], [0, 1, 16, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 5, 2147483647, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 15, 0], [0, 2, 4, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 5, 9, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 2, 0], [0, 4, 2147483647, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 4, 2147483647, 0], [0, 3, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 8, 0], [0, 4, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 14, 0], [0, 3, 2, 0], {'type': "\<C-v>3"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 1, 0], [0, 3, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 14, 0], [0, 3, 2147483647, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 9, 0], [0, 5, 2, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 13, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 4, 0], [0, 2, 2147483647, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 4, 0], [0, 3, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 1, 0], [0, 5, 1, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 4, 8, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 2, 2, 0], [0, 1, 2147483647, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 1, 0], [0, 1, 19, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 3, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 13, 0], [0, 4, 2147483647, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 6, 9, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2, 0], [0, 4, 4, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 12, 0], [0, 6, 12, 0], {'type': 'v'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 6, 12, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 16, 0], [0, 4, 1, 0], {'type': 'v', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 6, 2147483647, 0], [0, 2, 7, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 4, 0], [0, 4, 8, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 9, 0], [0, 3, 3, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 1, 0], [0, 5, 2, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 2, 0], [0, 5, 13, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 1, 0], [0, 1, 13, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 2, 9, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 8, 0], [0, 2, 8, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 5, 0], [0, 1, 12, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2, 0], [0, 1, 7, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 1, 0], [0, 4, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 13, 0], [0, 1, 5, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 3, 2, 0], [0, 4, 2147483647, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 11, 0], [0, 1, 12, 0], {'type': 'V', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 2, 0], [0, 4, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 1, 0], [0, 5, 2147483647, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 1, 0], [0, 5, 2147483647, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 3, 2, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 8, 0], [0, 4, 2147483647, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 3, 0], [0, 4, 9, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 8, 0], [0, 4, 8, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 5, 6, 0], [0, 6, 10, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 1, 0], [0, 5, 3, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 5, 0], [0, 2, 14, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 5, 2, 0], [0, 4, 7, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 6, 0], [0, 2, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 15, 0], [0, 1, 19, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 11, 0], [0, 5, 7, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 3, 2147483647, 0], [0, 3, 2147483647, 0], {'type': "\<C-v>", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 4, 0], [0, 4, 1, 0], {'type': "\<C-v>", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 1, 10, 0], [0, 5, 6, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 12, 0], [0, 3, 1, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 3, 1, 0], [0, 5, 12, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 3, 2, 0], {'type': 'V'}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 21, 0], [0, 1, 11, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 2147483647, 0], [0, 5, 1, 0], {'type': "\<C-v>"}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 1, 15, 0], {'type': "\<C-v>3", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 2, 10, 0], [0, 6, 2, 0], {'type': "\<C-v>3", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 1, 0], [0, 2, 2, 0], {'type': 'v', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 4, 0], [0, 3, 2147483647, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 2, 5, 0], [0, 1, 14, 0], {'type': "\<C-v>", 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 10, 0], [0, 1, 9, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 19, 0], [0, 4, 2147483647, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 5, 15, 0], [0, 6, 4, 0], {'type': "\<C-v>3", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 4, 7, 0], [0, 4, 6, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 4, 8, 0], [0, 4, 1, 0], {'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 7, 0], [0, 2, 1, 0], {'type': 'V', 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 1, 1, 0], [0, 5, 1, 0], {'type': 'v', 'exclusive': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregionpos([0, 6, 11, 0], [0, 5, 15, 0], {'type': "\<C-v>", 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 5, 2147483647, 0], [0, 3, 1, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregionpos([0, 3, 1, 0], [0, 2, 1, 0], {'type': 'V', 'eol': 1}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=old
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 2, 2147483647, 0], [0, 3, 1, 0], {'type': "\<C-v>", 'exclusive': 0}))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
日本語 text ünï
x

é	ü ab
end
.
echo string(getregion([0, 1, 11, 0], [0, 5, 1, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 4, 2147483647, 0], [0, 1, 17, 0]))
"---
set report=0 nonumber norelativenumber tabstop=8 selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta	theta iota
kappa lambda
.
echo string(getregion([0, 1, 12, 0], [0, 5, 5, 0], {'type': 'V', 'eol': 1}))
