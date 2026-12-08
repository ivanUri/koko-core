//! WHATWG URL backend. Uses the existing locked url crate; never owns a DOM.
//! Inputs are borrowed only during the call. The returned Url is Rust-owned,
//! and its serialized bytes remain valid until koko_url_free.
use std::panic::{catch_unwind, AssertUnwindSafe};
use url::Url;

const OK: i32 = 0;
const INVALID_URL: i32 = 1;
const INVALID_ARGUMENT: i32 = 2;
const PANIC: i32 = 3;

unsafe fn input<'a>(ptr: *const u8, len: usize) -> Result<&'a str, i32> {
    if len == 0 {
        return Ok("");
    }
    if ptr.is_null() || len > isize::MAX as usize {
        return Err(INVALID_ARGUMENT);
    }
    // SAFETY: the C caller provides a readable slice for this synchronous call.
    std::str::from_utf8(unsafe { std::slice::from_raw_parts(ptr, len) })
        .map_err(|_| INVALID_ARGUMENT)
}

fn parse(input: &str, base: Option<&str>) -> Result<Url, url::ParseError> {
    // Even an absolute input must reject an explicitly invalid base.
    let base = base.map(Url::parse).transpose()?;
    Url::options().base_url(base.as_ref()).parse(input)
}

#[no_mangle]
pub unsafe extern "C" fn koko_url_parse(
    text: *const u8,
    len: usize,
    base: *const u8,
    base_len: usize,
    has_base: u8,
    out: *mut *mut Url,
) -> i32 {
    if out.is_null() {
        return INVALID_ARGUMENT;
    }
    unsafe { *out = std::ptr::null_mut() };
    match catch_unwind(AssertUnwindSafe(|| -> Result<Url, i32> {
        let text = unsafe { input(text, len) }?;
        let base = match has_base {
            0 => None,
            1 => Some(unsafe { input(base, base_len) }?),
            _ => return Err(INVALID_ARGUMENT),
        };
        parse(text, base).map_err(|_| INVALID_URL)
    })) {
        Ok(Ok(url)) => {
            unsafe { *out = Box::into_raw(Box::new(url)) };
            OK
        }
        Ok(Err(status)) => status,
        Err(_) => PANIC,
    }
}

#[no_mangle]
pub unsafe extern "C" fn koko_url_serialized(
    url: *const Url,
    len: *mut usize,
) -> *const u8 {
    if url.is_null() || len.is_null() {
        return std::ptr::null();
    }
    let text = unsafe { &*url }.as_str();
    unsafe { *len = text.len() };
    text.as_ptr()
}

#[no_mangle]
pub unsafe extern "C" fn koko_url_free(url: *mut Url) {
    if !url.is_null() {
        unsafe { drop(Box::from_raw(url)) };
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn canonicalization_and_base_validation() {
        for (text, base, expected) in [
            ("HTTP://EXAMPLE.COM:80/a/../b", None, "http://example.com/b"),
            ("../b?x=1#f", Some("https://example.com/a/c"), "https://example.com/b?x=1#f"),
            ("http://0x7f.1", None, "http://127.0.0.1/"),
            ("https://bücher.example", None, "https://xn--bcher-kva.example/"),
            ("https://[2001:0db8::1]:443", None, "https://[2001:db8::1]/"),
            ("", Some("https://example.com/a#f"), "https://example.com/a"),
            ("#next", Some("mailto:user@example.com"), "mailto:user@example.com#next"),
        ] {
            assert_eq!(parse(text, base).unwrap().as_str(), expected);
        }
        assert!(parse("https://example.com", Some("")).is_err());
        assert!(parse("https://example.com", Some("invalid")).is_err());
        assert!(parse("../a", None).is_err());
        assert!(parse("http://[::", None).is_err());
    }

    #[test]
    fn abi_ownership_and_failure() {
        let text = b"https://EXAMPLE.com:443";
        let mut handle = std::ptr::null_mut();
        assert_eq!(unsafe {
            koko_url_parse(text.as_ptr(), text.len(), std::ptr::null(), 0, 0, &mut handle)
        }, OK);
        assert!(!handle.is_null());
        let mut len = 0;
        let bytes = unsafe { koko_url_serialized(handle, &mut len) };
        assert_eq!(unsafe { std::slice::from_raw_parts(bytes, len) }, b"https://example.com/");
        unsafe { koko_url_free(handle) };
        assert_eq!(unsafe {
            koko_url_parse([0xffu8].as_ptr(), 1, std::ptr::null(), 0, 0, &mut handle)
        }, INVALID_ARGUMENT);
        assert!(handle.is_null());
        assert_eq!(unsafe {
            koko_url_parse(b"bad".as_ptr(), 3, std::ptr::null(), 0, 0, &mut handle)
        }, INVALID_URL);
        assert!(handle.is_null());
    }
}

// Browser-specific setter semantics are provided by url::quirks, not the
// generic Url setters. Invalid component assignments leave the URL unchanged.
#[no_mangle]
pub unsafe extern "C" fn koko_url_set(current: *const u8, current_len: usize, component: u8, value: *const u8, value_len: usize, out: *mut *mut Url) -> i32 {
    if out.is_null() { return INVALID_ARGUMENT; }
    unsafe { *out = std::ptr::null_mut() };
    match catch_unwind(AssertUnwindSafe(|| -> Result<Url, i32> {
        let mut url = Url::parse(unsafe { input(current, current_len) }?).map_err(|_| INVALID_URL)?;
        let value = unsafe { input(value, value_len) }?;
        let original = url.clone();
        let result = match component {
            0 => url::quirks::set_protocol(&mut url, value),
            1 => url::quirks::set_host(&mut url, value),
            2 => url::quirks::set_hostname(&mut url, value),
            3 => url::quirks::set_port(&mut url, value),
            4 => { url::quirks::set_pathname(&mut url, value); Ok(()) },
            5 => { url::quirks::set_search(&mut url, value); Ok(()) },
            6 => { url::quirks::set_hash(&mut url, value); Ok(()) },
            7 => url::quirks::set_username(&mut url, value),
            8 => url::quirks::set_password(&mut url, value),
            _ => return Err(INVALID_ARGUMENT),
        };
        Ok(if result.is_ok() { url } else { original })
    })) {
        Ok(Ok(url)) => { unsafe { *out = Box::into_raw(Box::new(url)) }; OK }
        Ok(Err(status)) => status,
        Err(_) => PANIC,
    }
}

#[no_mangle]
pub unsafe extern "C" fn koko_url_parse_encoded(
    text: *const u8, len: usize, base: *const u8, base_len: usize,
    has_base: u8, label: *const u8, label_len: usize, out: *mut *mut Url,
) -> i32 {
    if out.is_null() { return INVALID_ARGUMENT; }
    unsafe { *out = std::ptr::null_mut() };
    match catch_unwind(AssertUnwindSafe(|| -> Result<Url, i32> {
        let text = unsafe { input(text, len) }?;
        let base = match has_base {
            0 => None,
            1 => Some(Url::parse(unsafe { input(base, base_len) }?).map_err(|_| INVALID_URL)?),
            _ => return Err(INVALID_ARGUMENT),
        };
        let label = unsafe { input(label, label_len) }?;
        let encoding = encoding_rs::Encoding::for_label(label.as_bytes())
            .unwrap_or(encoding_rs::UTF_8).output_encoding();
        let encode = |query: &str| -> std::borrow::Cow<'static, [u8]> {
            std::borrow::Cow::Owned(encoding.encode(query).0.into_owned())
        };
        Url::options().base_url(base.as_ref())
            .encoding_override(Some(&encode))
            .parse(text).map_err(|_| INVALID_URL)
    })) {
        Ok(Ok(url)) => { unsafe { *out = Box::into_raw(Box::new(url)) }; OK }
        Ok(Err(status)) => status,
        Err(_) => PANIC,
    }
}

type BytesSink = unsafe extern "C" fn(*mut std::ffi::c_void, *const u8, usize) -> u8;
type PairSink = unsafe extern "C" fn(*mut std::ffi::c_void, *const u8, usize, *const u8, usize) -> u8;

#[no_mangle]
pub unsafe extern "C" fn koko_url_text(
    kind: u8, ptr: *const u8, len: usize, ctx: *mut std::ffi::c_void, sink: BytesSink,
) -> i32 {
    match catch_unwind(AssertUnwindSafe(|| -> Result<i32, i32> {
        let text = unsafe { input(ptr, len) }?;
        let output = match kind {
            0 => {
                let url = Url::parse(text).map_err(|_| INVALID_URL)?;
                // Preserve the browser's blob-origin scheme restriction.
                if url.scheme() == "blob" {
                    let inner = Url::parse(url.path()).map_err(|_| INVALID_URL)?;
                    if !matches!(inner.scheme(), "http" | "https") { return Ok(INVALID_URL); }
                }
                let origin = url.origin().ascii_serialization();
                if origin == "null" { return Ok(INVALID_URL); }
                origin
            }
            1 => url::Host::parse(text).map_err(|_| INVALID_URL)?.to_string(),
            2 => url::form_urlencoded::byte_serialize(text.as_bytes()).collect::<String>(),
            _ => return Err(INVALID_ARGUMENT),
        };
        Ok(if unsafe { sink(ctx, output.as_ptr(), output.len()) } == 1 { OK } else { INVALID_ARGUMENT })
    })) {
        Ok(Ok(status)) | Ok(Err(status)) => status,
        Err(_) => PANIC,
    }
}

#[no_mangle]
pub unsafe extern "C" fn koko_form_parse(
    ptr: *const u8, len: usize, ctx: *mut std::ffi::c_void, sink: PairSink,
) -> i32 {
    if len > isize::MAX as usize || (len != 0 && ptr.is_null()) { return INVALID_ARGUMENT; }
    match catch_unwind(AssertUnwindSafe(|| {
        let bytes = if len == 0 { &[] } else { unsafe { std::slice::from_raw_parts(ptr, len) } };
        for (name, value) in url::form_urlencoded::parse(bytes) {
            if unsafe { sink(ctx, name.as_ptr(), name.len(), value.as_ptr(), value.len()) } != 1 {
                return INVALID_ARGUMENT;
            }
        }
        OK
    })) {
        Ok(status) => status,
        Err(_) => PANIC,
    }
}
