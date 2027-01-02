# Backlog

Known gaps that are reproduced or read from the code but not yet fixed. Remove
an entry in the change that fixes it, together with its regression test.

## DOM and bindings

| Gap | Expected (as Chrome) | Where to look |
|---|---|---|
| `iframe.contentDocument.body instanceof iframe.contentWindow.HTMLElement` is false when the parent realm touches the node first | true: a node's wrapper belongs to the node's realm | `core/js/Local.zig` `mapZigInstanceToJs`; wrappers are created in the calling context |
| XML parsing drops `xmlns` / `xmlns:*` attributes and replaces unknown namespace URIs with a placeholder | attributes and URIs are preserved | `core/html5ever/lib.rs`, `core/parser/Parser.zig`, `Element.Namespace` |
| XML `CDATA` sections become plain text nodes | `CDATASection` nodes | same parser path |
| A dynamically inserted `data:` script runs synchronously inside `appendChild` | runs asynchronously | `core/browser/ScriptManager.zig` `addFromElement` |
| A synchronous XHR issued while a transport callback is on the stack (for example right after `await fetch`) throws `NetworkError` | completes | promise reactions run inside libcurl callbacks; `HttpClient.mutationsBlocked` |
| `importScripts` of a URL that never answers blocks the single thread until the HTTP timeout, so a CDP `context.close()` is not processed meanwhile | the worker waits without blocking the protocol or other pages | synchronous `HttpClient.syncRequest` in `WorkerGlobalScope.importScriptBody` |
| A `fetch` served from the HTTP cache has already resolved when `fetch()` returns, so an immediate `abort()` has no effect | rejects with the abort reason | cache delivery in `core/browser/HttpClient.zig` |

## CSS and layout

| Gap | Expected | Where to look |
|---|---|---|
| `Range.getBoundingClientRect()` over text returns the element's width | the width of the selected glyphs | needs inline layout, see `inline-layout.md` |
| Computed style lists no `-webkit-*` properties | Chrome enumerates its prefixed longhands | CSSOM property table |
| `matchMedia`, `CSSMediaRule` and `sizes` do not understand `aspect-ratio`, `prefers-contrast`, `prefers-reduced-transparency` or range syntax such as `(width >= 600px)`, which the cascade does | same answer as the cascade | `core/webapi/modules/css/MediaQueryEval.zig` |
| `style.sheet.media` and `link.sheet.media` are empty although the element has a `media` attribute | reflects the attribute | `CSSStyleSheet.initWithOwner` / `initWithHrefOwner` |
| `@import` rules are probably not applied to computed style (read from the code, not reproduced) | imported rules apply | the style engine parses sheets without an import loader, `core/stylo/stylist_store.rs` |
| An already obtained computed declaration may stay stale after `adoptedStyleSheets.push` or a viewport or color-scheme change (read from the code, not reproduced) | live | `Frame.refreshChangedStylesheets` compares only the stylesheet generation |
| Changing `href` while a stylesheet is still loading may still add the old sheet (read from the code, not reproduced) | only the latest request applies | `StylesheetLoad.doneCallback` in `element/html/Link.zig` |

## Web APIs

| Gap | Expected | Where to look |
|---|---|---|
| RSA and Ed25519/Ed448/X448 `generateKey` reject with `NotSupportedError`; RSA import, sign and encrypt are absent | supported | `core/webapi/modules/crypto/` |
| `TextDecoder.decode` rejects views over `SharedArrayBuffer` | decodes them | the `koko-idl` generator rejects `[AllowShared] BufferSource` |
| WebGL contexts are `null` while WebGPU reports an Apple adapter | a consistent persona | design decision |
| `navigator.userAgentData` is absent | present for a Chromium persona | navigator bindings and identity profile |
| Service workers receive no `fetch` events, so they cannot answer page requests | requests in scope are interceptable | start with page `fetch()`; `core/webapi/modules/workers/service_worker.zig` |
| Service worker registrations live in memory, each page runs its own instance, and there is no update or `waiting` state | persisted, one instance per registration, update lifecycle | same file and `Session` |
| Many WebRef APIs are not exposed at all | as Chrome, where a product needs them | `compatibility/reports/webapi-missing.md` |

## CDP and MCP

| Gap | Expected | Where to look |
|---|---|---|
| `Network.emulateNetworkConditions` with latency or throughput limits returns `NotImplemented`; `offline` does not close open WebSockets | requests are throttled; sockets close | `protocols/cdp/domains/network.zig`, `HttpClient` |
| `Page.printToPDF` and `Page.captureScreenshot` return fixed placeholders; `IO.read` is absent; MCP has no screenshot tool | real output | needs a renderer |
| A context has one page: creating a second target replaces the first | several live targets per context | design limit in `Session` |
| Popups opened by a page are not announced as new targets | `Target.targetCreated` and an attachable session | `protocols/cdp/domains/target.zig`, a single target per context today |
| Downloads emit no events (`Browser.setDownloadBehavior` does nothing) | `Browser.downloadWillBegin` / `downloadProgress` | `protocols/cdp/domains/browser.zig` |
| JavaScript dialogs return at once, so `Page.handleJavaScriptDialog` finds none | the script blocks until the client answers | `core/webapi` window dialogs |

## Events

| Gap | Expected | Where to look |
|---|---|---|
| A listener created by a removed iframe still runs when the parent dispatches the event | skipped, its document is not fully active | `core/browser/EventManagerBase.zig`; the listener's owner realm is not the function's creation realm |

## Lifetimes

| Gap | Expected | Where to look |
|---|---|---|
| The test suite warns `RC.release on already-released instance` for `DOMPointReadOnly` and `AbstractRange` | each reference released once | reference counting of those two types |

## Platforms

| Gap | Expected | Where to look |
|---|---|---|
| No supported native Windows build; Koko is built and tested on Linux (WSL) | builds and passes tests on Windows | `build.zig` and its Rust and C dependencies, not only V8 |

## Verification not yet done

- ECDSA/ECDH is checked only by Koko's own round trips, not against keys and
  signatures produced by Chrome or OpenSSL.
- AddressSanitizer has not been run.
- Most `unreachable` sites have not been audited.
- The test suite skips 116 tests; they have not been reviewed.
- `zig build test` does not run the Rust unit tests; run `cargo test` on
  `src/core/layout/Cargo.toml` after changing `core/stylo` or `core/layout`.
