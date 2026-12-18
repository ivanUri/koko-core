# Koko Web Platform Compatibility Report

Generated: 2026-12-18T08:07:00.170Z
Reference: webref
Actual inventory: koko
Product profile: spa-core
Source presence is not verified runtime behavior.

## Metrics

| Dimension | Count |
| --- | ---: |
| Expected API entries | 1204 |
| Present entries | 1130 |
| Comparable entries | 1204 |
| Verified behavior | 17 |
| Tested entries | 18 |
| Tests | 0 |

## API status

- IMPLEMENTED_UNVERIFIED: 1113
- IMPLEMENTED_VERIFIED: 17
- MISSING: 74

## Category status

| Category | Expected | Verified | Missing | Incorrect |
| --- | ---: | ---: | ---: | ---: |
| CSSOM | 6 | 0 | 0 | 0 |
| DOM | 381 | 8 | 12 | 0 |
| EVENTS | 61 | 1 | 4 | 0 |
| FETCH | 55 | 1 | 0 | 0 |
| OTHER | 666 | 6 | 58 | 0 |
| STREAMS | 35 | 1 | 0 | 0 |

## Prioritized tasks

- **P0** Improve HTMLElement compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 25 API entries)
- **P0** Improve Location compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 14 API entries)
- **P0** Improve ShadowRoot compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 10 API entries)
- **P2** Improve Attr compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 8 API entries)
- **P2** Improve CustomElementRegistry compatibility (IMPLEMENTED_UNVERIFIED, 5 API entries)
- **P2** Improve CustomEvent compatibility (IMPLEMENTED_UNVERIFIED, 4 API entries)
- **P2** Improve Document compatibility (IMPLEMENTED_UNVERIFIED, 52 API entries)
- **P2** Improve DocumentFragment compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 13 API entries)
- **P2** Improve DocumentType compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 8 API entries)
- **P2** Improve DOMTokenList compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 11 API entries)
- **P2** Improve Element compatibility (IMPLEMENTED_UNVERIFIED, 69 API entries)
- **P2** Improve Event compatibility (IMPLEMENTED_UNVERIFIED, 24 API entries)
- **P2** Improve EventTarget compatibility (IMPLEMENTED_UNVERIFIED, 5 API entries)
- **P2** Improve File compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 5 API entries)
- **P2** Improve Headers compatibility (IMPLEMENTED_UNVERIFIED, 8 API entries)
- **P2** Improve History compatibility (IMPLEMENTED_UNVERIFIED, 9 API entries)
- **P2** Improve HTMLAnchorElement compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 29 API entries)
- **P2** Improve HTMLButtonElement compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 23 API entries)
- **P2** Improve HTMLFormElement compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 22 API entries)
- **P2** Improve HTMLIFrameElement compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 26 API entries)
- **P2** Improve HTMLImageElement compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 30 API entries)
- **P2** Improve HTMLInputElement compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 66 API entries)
- **P2** Improve HTMLLinkElement compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 22 API entries)
- **P2** Improve HTMLOptionElement compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 10 API entries)
- **P2** Improve HTMLScriptElement compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 19 API entries)
- **P2** Improve HTMLSelectElement compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 29 API entries)
- **P2** Improve HTMLSlotElement compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 6 API entries)
- **P2** Improve HTMLTextAreaElement compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 33 API entries)
- **P2** Improve InputEvent compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 6 API entries)
- **P2** Improve IntersectionObserver compatibility (IMPLEMENTED_UNVERIFIED, 9 API entries)
- **P2** Improve IntersectionObserverEntry compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 10 API entries)
- **P2** Improve MessageEvent compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 8 API entries)
- **P2** Improve MouseEvent compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 25 API entries)
- **P2** Improve MutationObserver compatibility (IMPLEMENTED_UNVERIFIED, 5 API entries)
- **P2** Improve NamedNodeMap compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 9 API entries)
- **P2** Improve Node compatibility (IMPLEMENTED_UNVERIFIED, 48 API entries)
- **P2** Improve ReadableStream compatibility (IMPLEMENTED_UNVERIFIED, 9 API entries)
- **P2** Improve Request compatibility (IMPLEMENTED_UNVERIFIED, 24 API entries)
- **P2** Improve ResizeObserver compatibility (IMPLEMENTED_UNVERIFIED, 5 API entries)
- **P2** Improve Response compatibility (IMPLEMENTED_UNVERIFIED, 22 API entries)
- **P2** Improve Storage compatibility (IMPLEMENTED_UNVERIFIED, 7 API entries)
- **P2** Improve SubtleCrypto compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 20 API entries)
- **P2** Improve TextEncoder compatibility (IMPLEMENTED_UNVERIFIED,MISSING, 5 API entries)
- **P2** Improve TransformStream compatibility (IMPLEMENTED_UNVERIFIED, 4 API entries)
- **P2** Improve URL compatibility (IMPLEMENTED_UNVERIFIED, 19 API entries)
- **P2** Improve URLSearchParams compatibility (IMPLEMENTED_UNVERIFIED, 11 API entries)
- **P2** Improve Window compatibility (IMPLEMENTED_UNVERIFIED, 44 API entries)
- **P2** Improve WritableStream compatibility (IMPLEMENTED_UNVERIFIED, 6 API entries)
- **P3** Improve AbortController compatibility (IMPLEMENTED_UNVERIFIED, 4 API entries)
- **P3** Improve AbortSignal compatibility (IMPLEMENTED_UNVERIFIED, 8 API entries)
- **P3** Improve Blob compatibility (IMPLEMENTED_UNVERIFIED, 10 API entries)
- **P3** Improve CharacterData compatibility (IMPLEMENTED_UNVERIFIED, 14 API entries)
- **P3** Improve Comment compatibility (IMPLEMENTED_UNVERIFIED, 2 API entries)
- **P3** Improve Crypto compatibility (IMPLEMENTED_UNVERIFIED, 4 API entries)
- **P3** Improve DOMException compatibility (IMPLEMENTED_UNVERIFIED, 30 API entries)
- **P3** Improve DOMImplementation compatibility (IMPLEMENTED_UNVERIFIED, 5 API entries)
- **P3** Improve DOMRect compatibility (IMPLEMENTED_UNVERIFIED, 7 API entries)
- **P3** Improve DOMRectReadOnly compatibility (IMPLEMENTED_UNVERIFIED, 12 API entries)
- **P3** Improve DOMStringMap compatibility (IMPLEMENTED_UNVERIFIED, 1 API entries)
- **P3** Improve FocusEvent compatibility (IMPLEMENTED_UNVERIFIED, 3 API entries)
- **P3** Improve FormData compatibility (IMPLEMENTED_UNVERIFIED, 10 API entries)
- **P3** Improve HTMLCollection compatibility (IMPLEMENTED_UNVERIFIED, 4 API entries)
- **P3** Improve KeyboardEvent compatibility (IMPLEMENTED_UNVERIFIED, 19 API entries)
- **P3** Improve MediaQueryList compatibility (IMPLEMENTED_UNVERIFIED, 6 API entries)
- **P3** Improve MessageChannel compatibility (IMPLEMENTED_UNVERIFIED, 4 API entries)
- **P3** Improve MessagePort compatibility (IMPLEMENTED_UNVERIFIED, 7 API entries)
- **P3** Improve MutationRecord compatibility (IMPLEMENTED_UNVERIFIED, 10 API entries)
- **P3** Improve Navigator compatibility (IMPLEMENTED_UNVERIFIED, 16 API entries)
- **P3** Improve NodeIterator compatibility (IMPLEMENTED_UNVERIFIED, 9 API entries)
- **P3** Improve NodeList compatibility (IMPLEMENTED_UNVERIFIED, 3 API entries)
- **P3** Improve Performance compatibility (IMPLEMENTED_UNVERIFIED, 10 API entries)
- **P3** Improve Range compatibility (IMPLEMENTED_UNVERIFIED, 31 API entries)
- **P3** Improve ReadableStreamDefaultReader compatibility (IMPLEMENTED_UNVERIFIED, 6 API entries)
- **P3** Improve ResizeObserverEntry compatibility (IMPLEMENTED_UNVERIFIED, 6 API entries)
- **P3** Improve Selection compatibility (IMPLEMENTED_UNVERIFIED, 26 API entries)
- **P3** Improve Text compatibility (IMPLEMENTED_UNVERIFIED, 5 API entries)
- **P3** Improve TextDecoder compatibility (IMPLEMENTED_UNVERIFIED, 6 API entries)
- **P3** Improve TreeWalker compatibility (IMPLEMENTED_UNVERIFIED, 12 API entries)
- **P3** Improve UIEvent compatibility (IMPLEMENTED_UNVERIFIED, 7 API entries)
- **P3** Improve WritableStreamDefaultWriter compatibility (IMPLEMENTED_UNVERIFIED, 9 API entries)
