//! A grammar and its queries: loading from the runtime directory, the styles of capture names.

use std::{cell::RefCell, collections::HashSet, fs, mem, path::Path, rc::Rc};

use libloading::{Library, Symbol};
use tree_sitter::{Language, Query};
use tree_sitter_language::LanguageFn;

use super::SynColor;
use crate::editor::highlight::{Env, Highlights};

/// What each capture of the highlights is drawn with.
pub(super) type CaptureStyles = Rc<Vec<Option<SynColor>>>;

/// The `priority` a highlights pattern sets, and those it sets for its captures (by capture index).
pub(super) type Priority = (Option<i64>, Vec<(u32, i64)>);

/// A loaded grammar with its queries.
pub(in crate::editor) struct Lang {
    pub name: String,
    pub(super) language: Language,
    pub(super) highlights: Query,
    pub(super) objects: Option<Query>,
    pub(super) locals: Option<Query>,
    pub(super) injections: Option<Query>,
    pub(super) folds: Option<Query>,
    /// What each capture of the locals query is.
    pub(super) local_kinds: Vec<LocalKind>,
    /// The `priority` of each pattern of the highlights (`(#set! priority 90)`) and of its captures (`(#set! @cap priority 90)`).
    pub(super) priorities: Vec<Priority>,
    /// `capture_styles` of the last highlight generation and environment asked for.
    styles: RefCell<Option<(u64, Env, CaptureStyles)>>,
}

/// A capture of `locals.scm`.
#[derive(Clone, Copy, PartialEq, Eq)]
pub(in crate::editor) enum LocalKind {
    None,
    Scope,
    Definition,
    Reference,
}

/// Query sources of a grammar; empty means none.
#[derive(Default)]
pub(in crate::editor) struct Queries<'a> {
    pub highlights: &'a str,
    pub locals: &'a str,
    pub injections: &'a str,
    pub objects: &'a str,
    pub folds: &'a str,
}

/// Capture names of the highlight queries the built-in grammars and helix's use; `:highlight @name` accepts these
/// and the names under them (`function` covers `function.method`), and those of a loaded grammar.
#[cfg(test)]
const CAPTURES: &[&str] = &[
    "attribute",
    "boolean",
    "character",
    "charset",
    "comment",
    "comment.block",
    "comment.block.documentation",
    "comment.documentation",
    "comment.line",
    "comment.line.documentation",
    "conditional",
    "constant",
    "constant.builtin",
    "constant.builtin.boolean",
    "constant.character",
    "constant.character.escape",
    "constant.numeric",
    "constant.numeric.float",
    "constant.numeric.integer",
    "constructor",
    "define",
    "delimiter",
    "diff",
    "diff.delta",
    "diff.minus",
    "diff.plus",
    "embedded",
    "escape",
    "exception",
    "field",
    "float",
    "function",
    "function.builtin",
    "function.call",
    "function.macro",
    "function.method",
    "function.special",
    "import",
    "include",
    "keyframes",
    "keyword",
    "keyword.control",
    "keyword.control.conditional",
    "keyword.control.exception",
    "keyword.control.import",
    "keyword.control.repeat",
    "keyword.control.return",
    "keyword.directive",
    "keyword.function",
    "keyword.operator",
    "keyword.return",
    "keyword.storage",
    "keyword.storage.modifier",
    "keyword.storage.type",
    "label",
    "markup.bold",
    "markup.heading",
    "markup.heading.marker",
    "markup.italic",
    "markup.link",
    "markup.link.label",
    "markup.link.text",
    "markup.link.url",
    "markup.list",
    "markup.list.checked",
    "markup.list.numbered",
    "markup.list.unchecked",
    "markup.list.unnumbered",
    "markup.quote",
    "markup.raw",
    "markup.raw.block",
    "markup.raw.inline",
    "markup.strikethrough",
    "media",
    "method",
    "method.call",
    "module",
    "namespace",
    "number",
    "operator",
    "parameter",
    "preproc",
    "property",
    "punctuation",
    "punctuation.bracket",
    "punctuation.delimiter",
    "punctuation.special",
    "repeat",
    "special",
    "storageclass",
    "string",
    "string.escape",
    "string.regexp",
    "string.special",
    "string.special.key",
    "string.special.path",
    "string.special.symbol",
    "string.special.url",
    "supports",
    "tag",
    "tag.attribute",
    "tag.builtin",
    "tag.delimiter",
    "tag.error",
    "text.emphasis",
    "text.literal",
    "text.reference",
    "text.strong",
    "text.title",
    "text.uri",
    "type",
    "type.builtin",
    "type.enum",
    "type.enum.variant",
    "type.parameter",
    "variable",
    "variable.builtin",
    "variable.other",
    "variable.other.member",
    "variable.parameter",
];

thread_local! {
    /// Capture names of the grammars loaded so far.
    static LOADED: RefCell<HashSet<String>> = RefCell::default();
}

/// Whether `name` is a capture name or the start of one (`function` for `function.method`).
#[cfg(test)]
pub(in crate::editor) fn known_capture(name: &str) -> bool {
    let under = |c: &str| {
        c == name
            || c.strip_prefix(name)
                .is_some_and(|rest| rest.starts_with('.'))
    };
    CAPTURES.iter().any(|c| under(c)) || LOADED.with_borrow(|l| l.iter().any(|c| under(c)))
}

/// Query source of `name`/`file` with its `; inherits:` parents first (depth-limited against cycles).
pub(super) fn read_query(dir: &Path, name: &str, file: &str, depth: usize) -> Option<String> {
    let src = fs::read_to_string(dir.join("queries").join(name).join(file)).ok()?;
    let mut out = String::new();
    // The directive sits among the comments that open the file (helix puts a note before it).
    let directive = src
        .lines()
        .take_while(|l| l.trim().is_empty() || l.starts_with(';'))
        .find_map(|l| l.strip_prefix("; inherits:"));
    if depth < 8
        && let Some(parents) = directive
    {
        for p in parents.split(',').map(str::trim).filter(|p| valid_name(p)) {
            out.extend(read_query(dir, p, file, depth + 1).map(|q| q + "\n"));
        }
    }
    Some(out + &src)
}

/// Names become file names and symbols: keep them plain.
pub(super) fn valid_name(name: &str) -> bool {
    !name.is_empty()
        && name
            .chars()
            .all(|c| c.is_ascii_alphanumeric() || matches!(c, '_' | '-'))
}

impl Lang {
    /// What each capture of the highlights is drawn with.
    pub(super) fn capture_styles(&self, hl: &Highlights, env: Env) -> CaptureStyles {
        let mut slot = self.styles.borrow_mut();
        if let Some((generation, e, styles)) = &*slot
            && (*generation, *e) == (hl.generation(), env)
        {
            return styles.clone();
        }
        let styles: Rc<Vec<_>> = Rc::new(
            self.highlights
                .capture_names()
                .iter()
                .map(|n| {
                    match (
                        hl.capture(n, env),
                        hl.capture(
                            n,
                            Env {
                                gui: !env.gui,
                                ..env
                            },
                        ),
                    ) {
                        (None, None) => None,
                        (a, b) => Some((a.unwrap_or_default(), b.unwrap_or_default())),
                    }
                })
                .collect(),
        );
        *slot = Some((hl.generation(), env, styles.clone()));
        styles
    }

    pub fn new(name: &str, language: Language, q: &Queries) -> Result<Lang, String> {
        let compile = |file: &str, src: &str| {
            Query::new(&language, src).map_err(|e| format!("{name}: {file}: {e}"))
        };
        let optional = |file: &str, src: &str| {
            if src.trim().is_empty() {
                Ok(None)
            } else {
                compile(file, src).map(Some)
            }
        };
        let highlights = compile("highlights.scm", q.highlights)?;
        let (objects, locals, injections) = (
            optional("textobjects.scm", q.objects)?,
            optional("locals.scm", q.locals)?,
            optional("injections.scm", q.injections)?,
        );
        let folds = optional("folds.scm", q.folds)?;
        LOADED.with_borrow_mut(|l| {
            l.extend(highlights.capture_names().iter().map(|n| n.to_string()))
        });
        let local_kinds = locals.as_ref().map_or_else(Vec::new, |q| {
            q.capture_names()
                .iter()
                .map(|n| match n.strip_prefix("local.").unwrap_or(n) {
                    "scope" => LocalKind::Scope,
                    "reference" => LocalKind::Reference,
                    n if n == "definition" || n.starts_with("definition.") => LocalKind::Definition,
                    _ => LocalKind::None,
                })
                .collect()
        });
        // (`vim._tointeger`: a value that is not an integer is none.)
        let int = |v: &Option<Box<str>>| v.as_deref().and_then(|v| v.trim().parse::<i64>().ok());
        let priorities = (0..highlights.pattern_count())
            .map(|p| {
                let props = highlights.property_settings(p);
                let of = |c: Option<usize>| {
                    props
                        .iter()
                        .filter(|s| &*s.key == "priority" && s.capture_id == c)
                        .find_map(|s| int(&s.value))
                };
                (
                    of(None),
                    props
                        .iter()
                        .filter(|s| &*s.key == "priority")
                        .filter_map(|s| Some((s.capture_id? as u32, int(&s.value)?)))
                        .collect(),
                )
            })
            .collect();
        Ok(Lang {
            name: name.into(),
            language,
            highlights,
            objects,
            locals,
            injections,
            folds,
            local_kinds,
            priorities,
            styles: Default::default(),
        })
    }

    /// Loads grammar `name` from `dir`; `Ok(None)` when it is not installed.
    pub fn load(dir: &Path, name: &str) -> Result<Option<Lang>, String> {
        let lib = dir
            .join("grammars")
            .join(format!("{name}.{}", std::env::consts::DLL_EXTENSION));
        if !valid_name(name) || !lib.is_file() {
            return Ok(None);
        }
        let err = |e: &dyn std::fmt::Display| format!("{}: {e}", lib.display());
        // SAFETY: loading a grammar runs its initializers; it is code the user installed in their config directory.
        let library = unsafe { Library::new(&lib) }.map_err(|e| err(&e))?;
        let language = language_of(library, name).map_err(|e| err(&e))?;
        let read = |file| read_query(dir, name, file, 0).unwrap_or_default();
        let (highlights, locals, injections, objects, folds) = (
            read("highlights.scm"),
            read("locals.scm"),
            read("injections.scm"),
            read("textobjects.scm"),
            read("folds.scm"),
        );
        Lang::new(
            name,
            language,
            &Queries {
                highlights: &highlights,
                locals: &locals,
                injections: &injections,
                objects: &objects,
                folds: &folds,
            },
        )
        .map(Some)
    }
}

/// The language grammar `name` exports from `library`, which stays loaded for good.
pub(super) fn language_of(library: Library, name: &str) -> Result<Language, libloading::Error> {
    let sym = format!("tree_sitter_{}", name.replace('-', "_"));
    // SAFETY: a tree-sitter grammar exports `tree_sitter_<name>` as `const TSLanguage *(void)`.
    let func: Symbol<unsafe extern "C" fn() -> *const ()> = unsafe { library.get(sym.as_bytes()) }?;
    // SAFETY: same signature as above, and the library is never unloaded (`forget` below), so the pointer stays valid.
    let language = Language::new(unsafe { LanguageFn::from_raw(*func) });
    mem::forget(library);
    Ok(language)
}
