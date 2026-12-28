//! `strcoll()` of the C library, as Neovim's `:sort l` and `sort(list, 'l')` use it: the collation of the locale the
//! environment names (`LC_ALL`, `LC_COLLATE`, `LANG`); `towupper()`/`towlower()`, which `mb_toupper`/`mb_tolower` use without
//! `internal` in 'casemap' (and `toupper()`/`tolower()` for ASCII without `keepascii`: the same map there), with the
//! character classes of the locale the environment names (`LC_CTYPE`).

use std::cmp::Ordering;
use std::ffi::CString;
use std::sync::Once;

/// Compares `a` and `b` with `strcoll`; a string with a NUL (which a C string cannot hold) compares as bytes.
pub(super) fn strcoll(a: &str, b: &str) -> Ordering {
    init_locale();
    let (Ok(x), Ok(y)) = (CString::new(a), CString::new(b)) else {
        return a.as_bytes().cmp(b.as_bytes());
    };
    // SAFETY: both pointers are valid NUL-terminated strings that live through the call.
    unsafe { libc::strcoll(x.as_ptr(), y.as_ptr()).cmp(&0) }
}

// (`libc` has no `towupper`; `wint_t` is a 32-bit integer on the systems rim runs on.)
unsafe extern "C" {
    #[link_name = "towupper"]
    fn towupper_c(c: u32) -> u32;
    #[link_name = "towlower"]
    fn towlower_c(c: u32) -> u32;
}

/// `towupper()` in the locale of the environment.
pub(super) fn towupper(c: char) -> char {
    init_locale();
    // SAFETY: `towupper` takes any `wint_t` and reads only the locale, which `ctype` set before.
    char::from_u32(unsafe { towupper_c(c as u32) }).unwrap_or(c)
}

/// `towlower()` in the locale of the environment.
pub(super) fn towlower(c: char) -> char {
    init_locale();
    // SAFETY: as `towupper`.
    char::from_u32(unsafe { towlower_c(c as u32) }).unwrap_or(c)
}

/// `init_locale` of Neovim, once: the collation and the character classes of the environment's locale. Both at the same
/// time: `strcoll` reads `LC_CTYPE` too (it decodes the strings by it), so setting one before the other made `:sort l`
/// depend on whether a `towupper` had run first in the process.
fn init_locale() {
    static INIT: Once = Once::new();
    INIT.call_once(|| {
        // SAFETY: valid NUL-terminated strings; called once, before any `strcoll`/`towupper`/`towlower`, which wait on
        // the `Once`, and rim reads no other locale-dependent C function.
        unsafe {
            libc::setlocale(libc::LC_CTYPE, c"".as_ptr());
            libc::setlocale(libc::LC_COLLATE, c"".as_ptr());
        }
    });
}

#[cfg(test)]
mod tests {
    use super::*;

    #[cfg_attr(miri, ignore = "calls the C library (setlocale, strcoll)")]
    #[test]
    fn compares_like_the_c_library() {
        assert_eq!(strcoll("a", "a"), Ordering::Equal);
        assert_eq!(strcoll("a", "b"), Ordering::Less);
        // A NUL cannot be in a C string: bytes.
        assert_eq!(strcoll("a\0b", "a\0c"), Ordering::Less);
    }

    #[cfg_attr(miri, ignore = "calls the C library (setlocale, towupper, towlower)")]
    #[test]
    fn maps_case_like_the_c_library() {
        assert_eq!((towupper('a'), towlower('A')), ('A', 'a'));
        assert_eq!((towupper('1'), towlower('1')), ('1', '1'));
    }
}
