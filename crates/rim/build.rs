fn main() {
    // `language_from_a_loaded_library` looks the grammar of the test binary up with `dlopen(NULL)`: an ELF executable
    // exports no symbol to it unless asked (Mach-O exports them all).
    if std::env::var("CARGO_CFG_TARGET_OS").as_deref() == Ok("linux") && std::env::var_os("CARGO_FEATURE_LANG_RUST").is_some() {
        println!("cargo::rustc-link-arg-bins=-Wl,--export-dynamic-symbol=tree_sitter_rust");
    }
}
