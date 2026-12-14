function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
