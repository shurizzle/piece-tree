#!/usr/bin/env bash
# Puts into the Neovim that records the golden corpora the parsers rim is built with: the grammars of the crates in Cargo.lock
# (c, lua, markdown, markdown_inline), compiled from their sources in the cargo registry, in place of the ones Neovim bundles.
# The corpora then compare rim with Neovim over the same grammar; run it again after updating a grammar crate, then record the
# tree-sitter corpora again.
#   tools/oracle_parsers.sh <neovim build dir>     (e.g. ~/src/neovim/build; the parsers are in <dir>/lib/nvim/parser)
# The first run keeps Neovim's own parsers as <name>.so.orig.
set -euo pipefail

build=${1:?usage: tools/oracle_parsers.sh <neovim build dir>}
dest="$build/lib/nvim/parser"
[ -d "$dest" ] || { echo "no parser directory: $dest" >&2; exit 1; }
root=$(cd "$(dirname "$0")/.." && pwd)
registry=$(ls -d "${CARGO_HOME:-$HOME/.cargo}"/registry/src/*/ | head -1)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# The version of a crate in Cargo.lock.
locked() {
    awk -v n="$1" '$0 == "name = \"" n "\"" { getline; gsub(/version = |"/, ""); print; exit }' "$root/Cargo.lock"
}

# name  crate  grammar subdirectory of the crate
while read -r name crate sub; do
    version=$(locked "$crate")
    [ -n "$version" ] || { echo "$crate is not in Cargo.lock" >&2; exit 1; }
    dir="$registry/$crate-$version/$sub/src"
    [ -f "$dir/parser.c" ] || { echo "no sources for $crate $version (cargo fetch)" >&2; exit 1; }
    objs=()
    for c in "$dir"/parser.c "$dir"/scanner.c; do
        [ -f "$c" ] && { cc -O2 -fPIC -I "$dir" -c "$c" -o "$work/$name-$(basename "$c").o"; objs+=("$work/$name-$(basename "$c").o"); }
    done
    [ -f "$dest/$name.so.orig" ] || cp "$dest/$name.so" "$dest/$name.so.orig"
    cc -shared -o "$dest/$name.so" "${objs[@]}"
    echo "$name: $crate $version"
done <<'EOF'
c tree-sitter-c .
lua tree-sitter-lua .
markdown tree-sitter-md tree-sitter-markdown
markdown_inline tree-sitter-md tree-sitter-markdown-inline
EOF
