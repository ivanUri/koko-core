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
| Worker `importScripts` may wait forever in that same situation (read from the code, not reproduced) | completes | `HttpClient.syncRequest` |
| A `fetch` served from the HTTP cache has already resolved when `fetch()` returns, so an immediate `abort()` has no effect | rejects with the abort reason | cache delivery in `core/browser/HttpClient.zig` |

## CSS and layout

| Gap | Expected | Where to look |
|---|---|---|
| `Range.getBoundingClientRect()` over text returns the element's width | the width of the selected glyphs | needs inline layout, see `inline-layout.md` |
| Computed style lists no `-webkit-*` properties | Chrome enumerates its prefixed longhands | CSSOM property table |

## Web APIs

| Gap | Expected | Where to look |
|---|---|---|
| RSA and Ed25519/Ed448/X448 `generateKey` reject with `NotSupportedError`; RSA import, sign and encrypt are absent | supported | `core/webapi/modules/crypto/` |
| `TextDecoder.decode` rejects views over `SharedArrayBuffer` | decodes them | the `koko-idl` generator rejects `[AllowShared] BufferSource` |
| WebGL contexts are `null` while WebGPU reports an Apple adapter | a consistent persona | design decision |

## CDP and MCP

| Gap | Expected | Where to look |
|---|---|---|
| `Network.emulateNetworkConditions` with latency or throughput limits returns `NotImplemented`; `offline` does not close open WebSockets | requests are throttled; sockets close | `protocols/cdp/domains/network.zig`, `HttpClient` |
| `Page.printToPDF` and `Page.captureScreenshot` return fixed placeholders; `IO.read` is absent; MCP has no screenshot tool | real output | needs a renderer |
| Popups opened by a page are not announced as new targets | `Target.targetCreated` and an attachable session | `protocols/cdp/domains/target.zig`, a single target per context today |
| Downloads emit no events (`Browser.setDownloadBehavior` does nothing) | `Browser.downloadWillBegin` / `downloadProgress` | `protocols/cdp/domains/browser.zig` |
| JavaScript dialogs return at once, so `Page.handleJavaScriptDialog` finds none | the script blocks until the client answers | `core/webapi` window dialogs |

## Events

| Gap | Expected | Where to look |
|---|---|---|
| A listener created by a removed iframe still runs when the parent dispatches the event | skipped, its document is not fully active | `core/browser/EventManagerBase.zig`; the listener's owner realm is not the function's creation realm |

## Verification not yet done

- ECDSA/ECDH is checked only by Koko's own round trips, not against keys and
  signatures produced by Chrome or OpenSSL.
- AddressSanitizer has not been run.
- Most `unreachable` sites have not been audited.
