//! WHATWG URL backend. Uses the existing locked url crate; never owns a DOM.
//! Inputs are borrowed only during the call. The returned Url is Rust-owned,
//! and its serialized bytes remain valid until koko_url_free.
use std::panic::{catch_unwind, AssertUnwindSafe};
use url::Url;

const OK: i32 = 0;
const INVALID_URL: i32 = 1;
const INVALID_ARGUMENT: i32 = 2;
const PANIC: i32 = 3;
const NOT_CANONICAL: i32 = 4;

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

fn authority_bounds(href: &str) -> Option<(usize, usize)> {
    let authority_start = href.find("://")? + 3;
    let authority_end = href[authority_start..]
        .find(|c: char| matches!(c, '/' | '?' | '#'))
        .map(|offset| authority_start + offset)
        .unwrap_or(href.len());
    Some((authority_start, authority_end))
}

fn host_bounds(url: &Url, href: &str) -> Option<(usize, usize, usize)> {
    let (authority_start, authority_end) = authority_bounds(href)?;
    let host_start = href[authority_start..authority_end]
        .rfind('@')
        .map(|offset| authority_start + offset + 1)
        .unwrap_or(authority_start);
    let port_start = if url.port().is_some() {
        href[host_start..authority_end]
            .rfind(':')
            .map(|offset| host_start + offset)
            .filter(|&offset| offset + 1 < authority_end)
            .unwrap_or(authority_end)
    } else {
        authority_end
    };
    Some((host_start, port_start, authority_end))
}

fn component_range(url: &Url, href: &str, kind: u8) -> Result<(usize, usize), i32> {
    let empty = || Ok((0, 0));
    let query_start = href.find('?');
    let fragment_start = href.find('#');
    let path_start = if url.cannot_be_a_base() {
        href.find(':').map(|offset| offset + 1).unwrap_or(href.len())
    } else {
        authority_bounds(href).map(|(_, end)| end).unwrap_or_else(|| {
            href.find(':').map(|offset| offset + 1).unwrap_or(href.len())
        })
    };
    let path_end = [query_start, fragment_start]
        .into_iter()
        .flatten()
        .filter(|&offset| offset >= path_start)
        .min()
        .unwrap_or(href.len());
    match kind {
        0 => {
            let end = href.find(':').ok_or(INVALID_URL)?;
            Ok((0, end + 1))
        }
        1 | 2 => {
            let (authority_start, authority_end) = authority_bounds(href).ok_or(INVALID_URL)?;
            let host_start = href[authority_start..authority_end]
                .rfind('@')
                .map(|offset| authority_start + offset + 1)
                .unwrap_or(authority_start);
            if host_start == authority_start {
                return empty();
            }
            let userinfo_end = host_start - 1;
            let separator = href[authority_start..userinfo_end]
                .find(':')
                .map(|offset| authority_start + offset);
            match (kind, separator) {
                (1, Some(separator)) => Ok((authority_start, separator)),
                (1, None) => Ok((authority_start, userinfo_end)),
                (2, Some(separator)) => Ok((separator + 1, userinfo_end)),
                (2, None) => empty(),
                _ => unreachable!(),
            }
        }
        3 => {
            if url.host().is_none() {
                return empty();
            }
            let (host_start, _, authority_end) = host_bounds(url, href).ok_or(INVALID_URL)?;
            Ok((host_start, authority_end))
        }
        4 => {
            if url.host().is_none() {
                return empty();
            }
            let (host_start, port_start, _) = host_bounds(url, href).ok_or(INVALID_URL)?;
            Ok((host_start, port_start))
        }
        5 => {
            let (_, port_start, authority_end) = host_bounds(url, href).ok_or(INVALID_URL)?;
            if url.port().is_some() && port_start < authority_end {
                Ok((port_start + 1, authority_end))
            } else {
                empty()
            }
        }
        6 => Ok((path_start, path_end)),
        7 => {
            let Some(start) = query_start.filter(|&offset| offset >= path_start) else {
                return empty();
            };
            let end = fragment_start.filter(|&offset| offset > start).unwrap_or(href.len());
            Ok((start, end))
        }
        8 => {
            let Some(start) = fragment_start.filter(|&offset| offset >= path_start) else {
                return empty();
            };
            Ok((start, href.len()))
        }
        _ => Err(INVALID_ARGUMENT),
    }
}

#[no_mangle]
pub unsafe extern "C" fn koko_url_component_range(
    ptr: *const u8,
    len: usize,
    kind: u8,
    start: *mut usize,
    end: *mut usize,
) -> i32 {
    if start.is_null() || end.is_null() {
        return INVALID_ARGUMENT;
    }
    unsafe {
        *start = 0;
        *end = 0;
    }
    match catch_unwind(AssertUnwindSafe(|| -> Result<(), i32> {
        let text = unsafe { input(ptr, len) }?;
        let url = Url::parse(text).map_err(|_| INVALID_URL)?;
        if url.as_str() != text {
            return Err(NOT_CANONICAL);
        }
        let (component_start, component_end) = component_range(&url, text, kind)?;
        unsafe {
            *start = component_start;
            *end = component_end;
        }
        Ok(())
    })) {
        Ok(Ok(())) => OK,
        Ok(Err(status)) => status,
        Err(_) => PANIC,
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
    fn canonical_component_ranges_borrow_from_the_caller_input() {
        let text = b"https://user:pass@example.com:8443/a?x#f";
        let expected = [
            (0, b"https:".as_slice()),
            (1, b"user".as_slice()),
            (2, b"pass".as_slice()),
            (3, b"example.com:8443".as_slice()),
            (4, b"example.com".as_slice()),
            (5, b"8443".as_slice()),
            (6, b"/a".as_slice()),
            (7, b"?x".as_slice()),
            (8, b"#f".as_slice()),
        ];
        for (kind, expected) in expected {
            let mut start = 0;
            let mut end = 0;
            assert_eq!(unsafe {
                koko_url_component_range(text.as_ptr(), text.len(), kind, &mut start, &mut end)
            }, OK, "kind {kind}");
            assert_eq!(&text[start..end], expected);
        }

        let noncanonical = b"HTTP://EXAMPLE.com:443/a";
        let mut start = 0;
        let mut end = 0;
        assert_eq!(unsafe {
            koko_url_component_range(noncanonical.as_ptr(), noncanonical.len(), 0, &mut start, &mut end)
        }, NOT_CANONICAL);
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

    #[test]
    fn encoded_queries_use_the_requested_legacy_encoding() {
        let text = "https://example.com/?q=é".as_bytes();
        let label = b"windows-1252";
        let mut handle = std::ptr::null_mut();
        assert_eq!(unsafe {
            koko_url_parse_encoded(
                text.as_ptr(),
                text.len(),
                std::ptr::null(),
                0,
                0,
                label.as_ptr(),
                label.len(),
                &mut handle,
            )
        }, OK);
        let mut len = 0;
        let bytes = unsafe { koko_url_serialized(handle, &mut len) };
        assert_eq!(unsafe { std::slice::from_raw_parts(bytes, len) }, b"https://example.com/?q=%E9");
        unsafe { koko_url_free(handle) };
    }

    #[test]
    fn setters_and_text_helpers_preserve_browser_boundaries() {
        let current = b"https://user:pass@example.com:8443/a?x#f";
        let value = b"/b";
        let mut handle = std::ptr::null_mut();
        assert_eq!(unsafe {
            koko_url_set(current.as_ptr(), current.len(), 4, value.as_ptr(), value.len(), &mut handle)
        }, OK);
        let mut len = 0;
        let bytes = unsafe { koko_url_serialized(handle, &mut len) };
        assert_eq!(unsafe { std::slice::from_raw_parts(bytes, len) }, b"https://user:pass@example.com:8443/b?x#f");
        unsafe { koko_url_free(handle) };

        let invalid_port = b"99999";
        assert_eq!(unsafe {
            koko_url_set(current.as_ptr(), current.len(), 3, invalid_port.as_ptr(), invalid_port.len(), &mut handle)
        }, OK);
        let bytes = unsafe { koko_url_serialized(handle, &mut len) };
        assert_eq!(unsafe { std::slice::from_raw_parts(bytes, len) }, current);
        unsafe { koko_url_free(handle) };

        unsafe extern "C" fn collect_bytes(
            ctx: *mut std::ffi::c_void,
            ptr: *const u8,
            len: usize,
        ) -> u8 {
            let out = unsafe { &mut *(ctx as *mut Vec<u8>) };
            out.extend_from_slice(unsafe { std::slice::from_raw_parts(ptr, len) });
            1
        }

        let mut origin: Vec<u8> = Vec::new();
        assert_eq!(unsafe {
            koko_url_text(
                0,
                current.as_ptr(),
                current.len(),
                &mut origin as *mut _ as *mut std::ffi::c_void,
                collect_bytes,
            )
        }, OK);
        assert_eq!(origin, b"https://example.com:8443");

        let unicode_host = "bücher.example".as_bytes();
        let mut host: Vec<u8> = Vec::new();
        assert_eq!(unsafe {
            koko_url_text(
                1,
                unicode_host.as_ptr(),
                unicode_host.len(),
                &mut host as *mut _ as *mut std::ffi::c_void,
                collect_bytes,
            )
        }, OK);
        assert_eq!(host, b"xn--bcher-kva.example");
    }

    #[test]
    fn form_parser_decodes_pairs_without_retaining_borrowed_data() {
        unsafe extern "C" fn collect_pair(
            ctx: *mut std::ffi::c_void,
            name: *const u8,
            name_len: usize,
            value: *const u8,
            value_len: usize,
        ) -> u8 {
            let pairs = unsafe { &mut *(ctx as *mut Vec<(Vec<u8>, Vec<u8>)>) };
            pairs.push((
                unsafe { std::slice::from_raw_parts(name, name_len) }.to_vec(),
                unsafe { std::slice::from_raw_parts(value, value_len) }.to_vec(),
            ));
            1
        }

        let input = b"a=1&a=two+words&empty=";
        let mut pairs: Vec<(Vec<u8>, Vec<u8>)> = Vec::new();
        assert_eq!(unsafe {
            koko_form_parse(
                input.as_ptr(),
                input.len(),
                &mut pairs as *mut _ as *mut std::ffi::c_void,
                collect_pair,
            )
        }, OK);
        assert_eq!(pairs, vec![
            (b"a".to_vec(), b"1".to_vec()),
            (b"a".to_vec(), b"two words".to_vec()),
            (b"empty".to_vec(), b"".to_vec()),
        ]);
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
        Url::options().base_url(base.as_ref())
            .encoding_override(Some(&|query| encoding.encode(query).0.into_owned().into()))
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
