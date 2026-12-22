# Menus and the pop-up menu

Menus are a port of Neovim's `menu.c` (`crates/rim/src/editor/menu.rs`) and of the terminal pop-up of `popupmenu.c` and `do_popup` of `mouse.c`
(`crates/rim/src/editor/popup.rs`). There is no menu bar, toolbar or winbar to show them: what they are for is the `PopUp` menu of the right
mouse button, and what scripts read with `menu_get()` and `menu_info()` (the `mappings` of `menu_get()` are keyed by the whole mode name, `tl` for the terminal and `t` for the tips, 0.13).

## The commands

`:menu`, `:noremenu`, `:unmenu` and the commands of a mode (`:nmenu`, `:vmenu`, `:xmenu`, `:smenu`, `:omenu`, `:imenu`, `:cmenu`, `:tlmenu`,
`:tmenu`, `:amenu` and the `noremenu` and `unmenu` ones of each: `:anoremenu`, `:nnoremenu`, `:aunmenu`...), `:menu!`, `:emenu`, `:menutranslate`
and `:popup` are Neovim's, with its error messages (`E327`..`E337`, `E475`, `E488`, `E792`).

- A menu path is names separated by `.`; a `\` or a Ctrl-V takes the next char as it is (`Top.A\ B`, `Top.A\.B`); `&` before a char is its
  mnemonic (`&&` is an `&`); the text after a `<Tab>` is accelerator text and is not part of the name. `]` first makes a menu hidden
  (not listed), and so are the `PopUpn`, `PopUpv`... menus.
- A priority is a number (or numbers separated by dots, one for each level) before the path, or the range of the command: `:10.20 menu Top.File.Open`,
  `:7nmenu`. The menu is put after the last one that has the same or a lower priority.
- `<silent>`, `<script>` and `<special>` come before the path; `icon=` is read and does nothing. A right side is `<Nop>`, or the keys of a
  mapping (`replace_termcodes`); for a tip (`:tmenu`) it is plain text.
- `:amenu` is made for every mode: in Visual, Select, Operator-pending and Command-line mode the right side starts with `CTRL-C` and ends with
  `CTRL-\ CTRL-G`; in Insert mode it starts with `CTRL-\ CTRL-O`. `CTRL-\ CTRL-N` and `CTRL-\ CTRL-G` end Visual mode and what is pending (in
  Insert mode they are `Esc`), `CTRL-\ CTRL-O` is `CTRL-O` (the cursor stays where it is). A `CTRL-C` in Normal mode says how to leave
  (`Type  :qa  and press <Enter> to exit Nvim`) and beeps.
- `:menu enable|disable {path}` (`*` is every menu), `:unmenu {path}` (`*` is every menu), and the same without a right side to list
  (`--- Menus ---`, a priority, the name, then a line for each mode: its letters, `*` (no remap) or `&` (script), `s` (silent), `-` (disabled), the
  keys). `:menu` alone lists the menus of Normal, Visual, Select and Operator-pending mode, `:menu!` those of Insert and Command-line mode,
  `:amenu` all of them.
- A menu named `PopUp...` also has a copy in a menu of each mode, `PopUpn`, `PopUpv`, `PopUps`, `PopUpo`, `PopUpi` and `PopUpc`, which is what the
  pop-up shows.
- `:emenu {path}` runs the item in the mode rim is in; `:emenu n|v|s|o|i|c|t {path}` in that mode. From a script it runs at once, typed it goes into
  the typeahead. A range makes a Visual area (the one of `gv` when it has the same lines, else whole lines). A path that leads to a sub-menu is
  `E333`.
- `:menutranslate {english} {translation}` (`clear` forgets them): the names are looked up when a menu is added, without case and with or without
  the `&`.
- The names are completed on the command line of `:menu`, `:emenu` and `:popup` (`:popup` has menus only): the submenu names end with the `.`, the
  blanks and dots are escaped.

## The default menu

Neovim defines, in `_defaults.lua`, `PopUp.Open in web browser`, `Inspect`, `Go to definition`, `Show Diagnostics`, `Show All Diagnostics`,
`Configure Diagnostics`, a separator, `Cut`, `Copy`, `Paste`, `Delete`, `Select All`, a separator and `How-to disable mouse`. rim defines the same
(`install_default_menus`), and when the menu opens it does what the `MenuPopup` autocommand does with no language server, no diagnostic and
no URL under the cursor: disables `Open in web browser`, `Go to definition` and the three of the diagnostics, which hides them. `Inspect` and
`How-to disable mouse` are there and fail (`:Inspect` and `:help` are not rim's commands).

## The pop-up

A right button press (`'mousemodel'` `popup` or `popup_setpos`, the default) opens the menu of the mode (Normal, Visual, Insert or Command-line;
`PopUpn`, `PopUpv`, `PopUpi`, `PopUpc`) below the pointer when there is room, else above it, at the column of the pointer or against the right edge.
With `popup_setpos` the cursor goes to the pointer first, and Visual mode ends, unless the pointer is in the area. `'mouse'` has to have the
letter of the mode. The menu takes the events until it is closed:

- the pointer moving (the terminal is asked to report the pointer without a button, `?1003h`, while the menu is open) or dragging selects the row under
  it; a separator keeps what was selected; outside the menu nothing is selected;
- `j`, Down and the wheel down, `k`, Up and the wheel up select the next and the previous row that is not a separator;
- Enter or a left button press or a right button release on a selected row runs it (the item is put in the typeahead: it runs when the command is
  done) and closes the menu; a left press elsewhere closes it; Esc and CTRL-C close it; a right press closes it and opens it again at the pointer.

`:popup {menu}` opens another menu at the cursor, `:popup! {menu}` at the pointer.

## Not the same as Neovim

- There is no menu bar, `:tearoff`, toolbar, winbar, tooltips shown, or GUI: `:tmenu` only stores the tip.
- `'pumborder'`, `'rightleft'`, the scroll bar of a menu taller than the screen, and a menu in another grid are not there.
- Autocommands: what Neovim's default `MenuPopup` autocommand does is written in Rust; the user's `MenuPopup` autocommands run after it.
- `Ctrl-\ Ctrl-O` does not keep the cursor past the end of the line apart from what `CTRL-O` does.
- The items `Inspect`, `How-to disable mouse`, `Go to definition`... run commands rim has not (see above).
