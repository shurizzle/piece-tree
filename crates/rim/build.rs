use std::path::{Path, PathBuf};
use std::process::Command;

fn main() {
    println!("cargo::rerun-if-changed=build.rs");
    // `language_from_a_loaded_library` looks the grammar of the test binary up with `dlopen(NULL)`: an ELF executable
    // exports no symbol to it unless asked (Mach-O exports them all).
    if std::env::var("CARGO_CFG_TARGET_OS").as_deref() == Ok("linux")
        && std::env::var_os("CARGO_FEATURE_LANG_RUST").is_some()
    {
        println!("cargo::rustc-link-arg-bins=-Wl,--export-dynamic-symbol=tree_sitter_rust");
    }
    if std::env::var_os("CARGO_FEATURE_LANG_FENNEL").is_some() {
        fennel();
    }
}

/// The Fennel grammar has no crate that builds with our tree-sitter: fetch its C sources at a fixed revision and compile them.
/// `RIM_FENNEL_SRC` names a checkout of the grammar to use instead (offline builds).
fn fennel() {
    const REPO: &str = "https://github.com/alexmozaidze/tree-sitter-fennel";
    const REV: &str = "7221fb4f80dd74669e009c2094d6e03ab8c69836";
    println!("cargo::rerun-if-env-changed=RIM_FENNEL_SRC");
    let local = std::env::var_os("RIM_FENNEL_SRC").map(PathBuf::from);
    let out = local.clone().unwrap_or_else(|| {
        PathBuf::from(std::env::var_os("OUT_DIR").expect("OUT_DIR"))
            .join(format!("tree-sitter-fennel-{REV}"))
    });
    let src = out.join("src");
    if let Some(dir) = &local {
        for f in ["parser.c", "scanner.c"] {
            println!("cargo::rerun-if-changed={}", src.join(f).display());
        }
        assert!(
            src.join("parser.c").exists(),
            "RIM_FENNEL_SRC={}: no src/parser.c",
            dir.display()
        );
    } else if !src.join("parser.c").exists() {
        // Fetched into a temporary directory and renamed, so an interrupted fetch is never taken for a complete one.
        let tmp = out.with_extension("tmp");
        let _ = std::fs::remove_dir_all(&tmp);
        std::fs::create_dir_all(&tmp).expect("create the fennel grammar directory");
        git(&tmp, &["init", "--quiet"]);
        git(&tmp, &["fetch", "--quiet", "--depth", "1", REPO, REV]);
        git(&tmp, &["checkout", "--quiet", "FETCH_HEAD"]);
        std::fs::rename(&tmp, &out).expect("move the fennel grammar in place");
    }
    cc::Build::new()
        .include(&src)
        .file(src.join("parser.c"))
        .file(src.join("scanner.c"))
        .std("c11")
        .warnings(false)
        .compile("tree-sitter-fennel");
}

fn git(dir: &Path, args: &[&str]) {
    let status = Command::new("git")
        .arg("-C")
        .arg(dir)
        .args(args)
        .status()
        .expect("run git (needed to fetch the fennel grammar)");
    assert!(
        status.success(),
        "git {args:?} failed while fetching the fennel grammar"
    );
}
