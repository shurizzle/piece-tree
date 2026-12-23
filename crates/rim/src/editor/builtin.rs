//! Grammars linked into the binary: the fallback when none is installed in the runtime directory.
//!
//! Highlights, locals and injections come from the grammar crates; text objects and (where the
//! crate has none) locals from `queries/`. Fennel has no crate: `build.rs` compiles its C sources, and its queries are in `queries/`. Each language is a cargo feature (`lang-rust`, …; `grammars`, on by
//! default, enables all).

use tree_sitter::Language;

use super::syntax::{Lang, Queries};

#[cfg(feature = "lang-fennel")]
unsafe extern "C" {
    fn tree_sitter_fennel() -> *const ();
}

// SAFETY: `tree_sitter_fennel` is the entry point tree-sitter generates in the grammar's `parser.c` (compiled and linked by
// `build.rs`): it takes nothing and returns a pointer to its static `TSLanguage`.
#[cfg(feature = "lang-fennel")]
const FENNEL: tree_sitter_language::LanguageFn =
    unsafe { tree_sitter_language::LanguageFn::from_raw(tree_sitter_fennel) };

/// Built-in grammar `name`; `None` when there is none.
// Without any `lang-*` feature the match has no arm but the last.
#[allow(unreachable_code, unused_variables)]
pub(super) fn lang(name: &str) -> Option<Result<Lang, String>> {
    #[allow(unused)]
    let join = |a: &str, b: &str| format!("{a}\n{b}");
    let objects = |n: &str| -> String {
        match n {
            "rust" => include_str!("queries/textobjects/rust.scm").into(),
            "python" => include_str!("queries/textobjects/python.scm").into(),
            "javascript" => include_str!("queries/textobjects/javascript.scm").into(),
            "typescript" | "tsx" => join(
                include_str!("queries/textobjects/javascript.scm"),
                include_str!("queries/textobjects/typescript.scm"),
            ),
            "c" => include_str!("queries/textobjects/c.scm").into(),
            "cpp" => include_str!("queries/textobjects/cpp.scm").into(),
            "lua" => include_str!("queries/textobjects/lua.scm").into(),
            "css" => include_str!("queries/textobjects/css.scm").into(),
            "bash" => include_str!("queries/textobjects/bash.scm").into(),
            "vim" => include_str!("queries/textobjects/vim.scm").into(),
            "fennel" => include_str!("queries/textobjects/fennel.scm").into(),
            _ => String::new(),
        }
    };
    // `folds.scm`: Neovim's own for c, lua, markdown and vim (its runtime ships only these), nvim-treesitter's for fennel; ours for the others, which no parser of Neovim checks.
    let folds = |n: &str| -> String {
        match n {
            "c" => include_str!("queries/folds/c.scm").into(),
            "cpp" => join(
                include_str!("queries/folds/c.scm"),
                include_str!("queries/folds/cpp.scm"),
            ),
            "lua" => include_str!("queries/folds/lua.scm").into(),
            "markdown" => include_str!("queries/folds/markdown.scm").into(),
            "vim" => include_str!("queries/folds/vim.scm").into(),
            "rust" => include_str!("queries/folds/rust.scm").into(),
            "python" => include_str!("queries/folds/python.scm").into(),
            "javascript" => join(
                include_str!("queries/folds/javascript.scm"),
                include_str!("queries/folds/jsx.scm"),
            ),
            "typescript" => join(
                include_str!("queries/folds/javascript.scm"),
                include_str!("queries/folds/typescript.scm"),
            ),
            "tsx" => join(
                &join(
                    include_str!("queries/folds/javascript.scm"),
                    include_str!("queries/folds/typescript.scm"),
                ),
                include_str!("queries/folds/jsx.scm"),
            ),
            "toml" => include_str!("queries/folds/toml.scm").into(),
            "html" => include_str!("queries/folds/html.scm").into(),
            "css" => include_str!("queries/folds/css.scm").into(),
            "json" => include_str!("queries/folds/json.scm").into(),
            "bash" => include_str!("queries/folds/bash.scm").into(),
            "gitconfig" => include_str!("queries/folds/gitconfig.scm").into(),
            "fennel" => include_str!("queries/folds/fennel.scm").into(),
            _ => String::new(),
        }
    };
    #[cfg(feature = "lang-javascript")]
    use tree_sitter_javascript as js;
    let (language, highlights, locals, injections): (Language, String, String, String) = match name
    {
        // Rust: the crate's macro injection would parse every `println!` body as Rust code.
        #[cfg(feature = "lang-rust")]
        "rust" => (
            tree_sitter_rust::LANGUAGE.into(),
            tree_sitter_rust::HIGHLIGHTS_QUERY.into(),
            include_str!("queries/locals/rust.scm").into(),
            String::new(),
        ),
        #[cfg(feature = "lang-python")]
        "python" => (
            tree_sitter_python::LANGUAGE.into(),
            tree_sitter_python::HIGHLIGHTS_QUERY.into(),
            include_str!("queries/locals/python.scm").into(),
            String::new(),
        ),
        #[cfg(feature = "lang-javascript")]
        "javascript" => (
            js::LANGUAGE.into(),
            join(js::HIGHLIGHT_QUERY, js::JSX_HIGHLIGHT_QUERY),
            js::LOCALS_QUERY.into(),
            js::INJECTIONS_QUERY.into(),
        ),
        #[cfg(feature = "lang-typescript")]
        "typescript" => (
            tree_sitter_typescript::LANGUAGE_TYPESCRIPT.into(),
            join(
                js::HIGHLIGHT_QUERY,
                tree_sitter_typescript::HIGHLIGHTS_QUERY,
            ),
            join(js::LOCALS_QUERY, tree_sitter_typescript::LOCALS_QUERY),
            String::new(),
        ),
        #[cfg(feature = "lang-tsx")]
        "tsx" => (
            tree_sitter_typescript::LANGUAGE_TSX.into(),
            join(
                &join(js::HIGHLIGHT_QUERY, js::JSX_HIGHLIGHT_QUERY),
                tree_sitter_typescript::HIGHLIGHTS_QUERY,
            ),
            join(js::LOCALS_QUERY, tree_sitter_typescript::LOCALS_QUERY),
            String::new(),
        ),
        #[cfg(feature = "lang-c")]
        "c" => (
            tree_sitter_c::LANGUAGE.into(),
            tree_sitter_c::HIGHLIGHT_QUERY.into(),
            String::new(),
            String::new(),
        ),
        #[cfg(feature = "lang-cpp")]
        "cpp" => (
            tree_sitter_cpp::LANGUAGE.into(),
            join(
                tree_sitter_c::HIGHLIGHT_QUERY,
                tree_sitter_cpp::HIGHLIGHT_QUERY,
            ),
            String::new(),
            String::new(),
        ),
        #[cfg(feature = "lang-markdown")]
        "markdown" => (
            tree_sitter_md::LANGUAGE.into(),
            tree_sitter_md::HIGHLIGHT_QUERY_BLOCK.into(),
            String::new(),
            tree_sitter_md::INJECTION_QUERY_BLOCK.into(),
        ),
        #[cfg(feature = "lang-markdown")]
        "markdown_inline" => (
            tree_sitter_md::INLINE_LANGUAGE.into(),
            tree_sitter_md::HIGHLIGHT_QUERY_INLINE.into(),
            String::new(),
            tree_sitter_md::INJECTION_QUERY_INLINE.into(),
        ),
        #[cfg(feature = "lang-toml")]
        "toml" => (
            tree_sitter_toml_ng::LANGUAGE.into(),
            tree_sitter_toml_ng::HIGHLIGHTS_QUERY.into(),
            String::new(),
            String::new(),
        ),
        #[cfg(feature = "lang-html")]
        "html" => (
            tree_sitter_html::LANGUAGE.into(),
            tree_sitter_html::HIGHLIGHTS_QUERY.into(),
            String::new(),
            tree_sitter_html::INJECTIONS_QUERY.into(),
        ),
        #[cfg(feature = "lang-css")]
        "css" => (
            tree_sitter_css::LANGUAGE.into(),
            tree_sitter_css::HIGHLIGHTS_QUERY.into(),
            String::new(),
            String::new(),
        ),
        #[cfg(feature = "lang-json")]
        "json" => (
            tree_sitter_json::LANGUAGE.into(),
            tree_sitter_json::HIGHLIGHTS_QUERY.into(),
            String::new(),
            String::new(),
        ),
        #[cfg(feature = "lang-bash")]
        "bash" => (
            tree_sitter_bash::LANGUAGE.into(),
            tree_sitter_bash::HIGHLIGHT_QUERY.into(),
            String::new(),
            String::new(),
        ),
        #[cfg(feature = "lang-lua")]
        "lua" => (
            tree_sitter_lua::LANGUAGE.into(),
            tree_sitter_lua::HIGHLIGHTS_QUERY.into(),
            tree_sitter_lua::LOCALS_QUERY.into(),
            tree_sitter_lua::INJECTIONS_QUERY.into(),
        ),
        #[cfg(feature = "lang-vim")]
        "vim" => (
            tree_sitter_vim::language(),
            tree_sitter_vim::HIGHLIGHTS_QUERY.into(),
            String::new(),
            tree_sitter_vim::INJECTIONS_QUERY.into(),
        ),
        #[cfg(feature = "lang-fennel")]
        "fennel" => (
            FENNEL.into(),
            include_str!("queries/highlights/fennel.scm").into(),
            include_str!("queries/locals/fennel.scm").into(),
            include_str!("queries/injections/fennel.scm").into(),
        ),
        #[cfg(feature = "lang-gitignore")]
        "gitignore" => (
            konomanoasa_tree_sitter_gitignore::LANGUAGE.into(),
            konomanoasa_tree_sitter_gitignore::HIGHLIGHTS_QUERY.into(),
            String::new(),
            String::new(),
        ),
        #[cfg(feature = "lang-gitattributes")]
        "gitattributes" => (
            konomanoasa_tree_sitter_gitattributes::LANGUAGE.into(),
            konomanoasa_tree_sitter_gitattributes::HIGHLIGHTS_QUERY.into(),
            String::new(),
            String::new(),
        ),
        #[cfg(feature = "lang-gitconfig")]
        "gitconfig" => (
            konomanoasa_tree_sitter_gitconfig::LANGUAGE.into(),
            konomanoasa_tree_sitter_gitconfig::HIGHLIGHTS_QUERY.into(),
            String::new(),
            String::new(),
        ),
        _ => return None,
    };
    Some(Lang::new(
        name,
        language,
        &Queries {
            highlights: &highlights,
            locals: &locals,
            injections: &injections,
            objects: &objects(name),
            folds: &folds(name),
        },
    ))
}

/// The built-in grammars this build has.
#[cfg(test)]
pub(super) fn names() -> Vec<&'static str> {
    let all = [
        ("lang-rust", "rust"),
        ("lang-python", "python"),
        ("lang-javascript", "javascript"),
        ("lang-typescript", "typescript"),
        ("lang-tsx", "tsx"),
        ("lang-c", "c"),
        ("lang-cpp", "cpp"),
        ("lang-markdown", "markdown"),
        ("lang-markdown", "markdown_inline"),
        ("lang-toml", "toml"),
        ("lang-html", "html"),
        ("lang-css", "css"),
        ("lang-json", "json"),
        ("lang-bash", "bash"),
        ("lang-lua", "lua"),
        ("lang-vim", "vim"),
        ("lang-fennel", "fennel"),
        ("lang-gitignore", "gitignore"),
        ("lang-gitattributes", "gitattributes"),
        ("lang-gitconfig", "gitconfig"),
    ];
    all.into_iter()
        .filter(|(_, name)| lang(name).is_some())
        .map(|(_, name)| name)
        .collect()
}
