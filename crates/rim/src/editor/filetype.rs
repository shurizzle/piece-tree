//! Filetype detection from the file name (`:set filetype`).

use std::path::Path;

/// The filetypes `detect` gives (for completion).
pub(super) const ALL: &[&str] = &[
    "rust",
    "c",
    "cpp",
    "python",
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
    "go",
    "java",
    "ruby",
    "php",
    "lua",
    "fennel",
    "vim",
    "sh",
    "zsh",
    "fish",
    "html",
    "css",
    "scss",
    "json",
    "toml",
    "yaml",
    "xml",
    "markdown",
    "sql",
    "make",
    "dockerfile",
    "gitignore",
    "gitattributes",
    "gitconfig",
    "text",
];

/// Name of the tree-sitter grammar for filetype `ft` (empty: none); also the common names of fenced code blocks.
pub(super) fn grammar(ft: &str) -> &str {
    match ft {
        "sh" | "zsh" | "shell" => "bash",
        "javascriptreact" | "js" | "jsx" => "javascript",
        "typescriptreact" => "tsx",
        "ts" => "typescript",
        "py" => "python",
        "rs" => "rust",
        "c++" | "cxx" => "cpp",
        "md" => "markdown",
        _ => ft,
    }
}

/// Filetype of `path' by its name or extension, empty when unknown.
// shortcut: name and extension only, no content sniffing past the shebang (`detect_text`), when a file type needs it
pub(super) fn detect(path: &Path) -> &'static str {
    let name = path.file_name().and_then(|n| n.to_str()).unwrap_or("");
    match name {
        "Makefile" | "makefile" | "GNUmakefile" => return "make",
        "Dockerfile" => return "dockerfile",
        "Cargo.lock" => return "toml",
        "fennelrc" | ".fennelrc" => return "fennel",
        ".gitignore" | ".dockerignore" => return "gitignore",
        ".gitattributes" => return "gitattributes",
        ".gitconfig" | ".gitmodules" | "gitconfig" => return "gitconfig",
        // `.git/config` and `~/.config/git/config`: the bare name is too common to match alone.
        "config"
            if matches!(
                path.parent()
                    .and_then(Path::file_name)
                    .and_then(|n| n.to_str()),
                Some(".git" | "git")
            ) =>
        {
            return "gitconfig";
        }
        _ => {}
    }
    let Some(ext) = path.extension().and_then(|e| e.to_str()) else {
        return "";
    };
    match ext.to_ascii_lowercase().as_str() {
        "rs" => "rust",
        "c" | "h" => "c",
        "cc" | "cpp" | "cxx" | "hpp" | "hh" | "hxx" => "cpp",
        "py" | "pyi" => "python",
        "js" | "mjs" | "cjs" => "javascript",
        "jsx" => "javascriptreact",
        "ts" | "mts" | "cts" => "typescript",
        "tsx" => "typescriptreact",
        "go" => "go",
        "java" => "java",
        "rb" => "ruby",
        "php" => "php",
        "lua" => "lua",
        "fnl" | "fnlm" => "fennel",
        "vim" => "vim",
        "sh" | "bash" => "sh",
        "zsh" => "zsh",
        "fish" => "fish",
        "html" | "htm" => "html",
        "css" => "css",
        "scss" => "scss",
        "json" => "json",
        "toml" => "toml",
        "yaml" | "yml" => "yaml",
        "xml" => "xml",
        "md" | "markdown" => "markdown",
        "sql" => "sql",
        "mk" => "make",
        "txt" => "text",
        _ => "",
    }
}

/// `detect` of a named file, then the `#!` line of its text when the name says nothing (Neovim's `vim.filetype.match` with the first line).
pub(super) fn detect_text(path: &Path, text: &piece_tree::Text) -> &'static str {
    match detect(path) {
        // (The line is read whole only when it starts with `#!`: a first line of megabytes is not copied for nothing.)
        "" if text.slice(0..text.floor_char_boundary(2.min(text.len()))) == "#!" => {
            shebang(&text.line(0))
        }
        "" => "",
        ft => ft,
    }
}

/// Filetype of a `#!` line: the interpreter after `env` (its options and `NAME=value` skipped), without a version suffix (`python3.11`).
fn shebang(line: &str) -> &'static str {
    let Some(rest) = line.strip_prefix("#!") else {
        return "";
    };
    let mut words = rest.split_whitespace();
    let mut prog = words.next().unwrap_or("").rsplit('/').next().unwrap_or("");
    if prog == "env" {
        prog = words
            .find(|w| !w.starts_with('-') && !w.contains('='))
            .unwrap_or("");
    }
    match prog.trim_end_matches(|c: char| c.is_ascii_digit() || c == '.') {
        "sh" | "bash" | "dash" | "ash" | "ksh" => "sh",
        "zsh" => "zsh",
        "fish" => "fish",
        "python" => "python",
        "ruby" => "ruby",
        "node" | "nodejs" | "ts-node" => "javascript",
        "lua" => "lua",
        "fennel" => "fennel",
        "php" => "php",
        _ => "",
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn by_name_and_extension() {
        for (path, ft) in [
            ("a/b/main.rs", "rust"),
            ("X.PY", "python"),
            ("Makefile", "make"),
            ("Cargo.lock", "toml"),
            ("~/.fennelrc", "fennel"),
            ("x/fennelrc", "fennel"),
            ("a/.gitignore", "gitignore"),
            (".gitattributes", "gitattributes"),
            ("x/.gitmodules", "gitconfig"),
            ("r/.git/config", "gitconfig"),
            ("/h/.config/git/config", "gitconfig"),
            ("gitconfig", "gitconfig"),
            ("other/config", ""),
            ("config", ""),
            ("a.tar.gz", ""),
            ("README", ""),
            ("", ""),
        ] {
            assert_eq!(detect(Path::new(path)), ft, "{path}");
        }
        // Every extension arm resolves.
        for ext in [
            "rs", "c", "h", "cc", "cpp", "cxx", "hpp", "hh", "hxx", "py", "pyi", "js", "mjs",
            "cjs", "jsx", "ts", "mts", "cts", "tsx", "go", "java", "rb", "php", "lua", "fnl",
            "fnlm", "vim", "sh", "bash", "zsh", "fish", "html", "htm", "css", "scss", "json",
            "toml", "yaml", "yml", "xml", "md", "markdown", "sql", "mk", "txt",
        ] {
            assert!(!detect(Path::new(&format!("f.{ext}"))).is_empty(), "{ext}");
        }
        assert_eq!(detect(Path::new("Dockerfile")), "dockerfile");
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn by_shebang() {
        // Recorded from `nvim --headless --clean` (`filetype detect`).
        for (line, ft) in [
            ("#!/bin/bash", "sh"),
            ("#!/bin/sh", "sh"),
            ("#!/bin/dash", "sh"),
            ("#!/usr/bin/env python3", "python"),
            ("#!/usr/bin/python3.11", "python"),
            ("#!/usr/bin/env node", "javascript"),
            ("#!/usr/bin/nodejs", "javascript"),
            ("#!/usr/bin/env ts-node", "javascript"),
            ("#!/usr/bin/env zsh", "zsh"),
            ("#!/usr/bin/env fish", "fish"),
            ("#!/usr/bin/ruby", "ruby"),
            ("#!/usr/bin/env lua", "lua"),
            ("#!/usr/bin/env fennel", "fennel"),
            ("#!/usr/bin/php", "php"),
            ("#!/usr/bin/env -S bash -e", "sh"),
            ("#!/usr/bin/env FOO=1 python", "python"),
            ("#!/usr/bin/env", ""),
            ("#!", ""),
            ("bash", ""),
            ("", ""),
        ] {
            assert_eq!(shebang(line), ft, "{line}");
        }
        let t = piece_tree::Text::from("#!/bin/bash\nx\n");
        assert_eq!(detect_text(Path::new("script"), &t), "sh");
        assert_eq!(detect_text(Path::new("a.py"), &t), "python");
        assert_eq!(
            detect_text(Path::new("script"), &piece_tree::Text::from("")),
            ""
        );
        assert_eq!(
            detect_text(Path::new("script"), &piece_tree::Text::from("#")),
            ""
        );
        // A `#!` line over two pieces.
        let mut t = piece_tree::Text::from("#!/usr/bin/env pyt\nx\n");
        t.insert(18, "hon3");
        assert_eq!(detect_text(Path::new("script"), &t), "python");
    }
}
