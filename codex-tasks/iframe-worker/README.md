# Iframe and Worker conformance
Source-only batch based on 84c2ddc. No compiler or runtime validation yet.
References: https://html.spec.whatwg.org/multipage/iframe-embed-object.html#the-iframe-element ; https://html.spec.whatwg.org/multipage/workers.html ; https://html.spec.whatwg.org/multipage/web-messaging.html ; https://chromium.googlesource.com/chromium/src/+/main/third_party/blink/renderer/core/frame/ ; https://github.com/web-platform-tests/wpt/tree/master/workers .
Use HTML as normative source, Blink as architecture reference and WPT as conformance oracle. No Blink dependency.

## Implemented pending validation
- Live srcdoc reflection and empty srcdoc precedence.
- Unified Worker constructor frame registration rollback across all failure exits.
- Preserve MessageEvent.ports in a disabled MessagePort queue, consume each item only after successful enqueue.
- Two registered local regressions.

## CODEX TODO P0: iframe
- Audit generic attribute set/remove hooks and parser late attribute upgrade in Frame.iframeAddedCallback and Session.upgradeIframeFromAboutBlank. Ensure srcdoc presence, not length, controls navigation, including removal and parser-inserted frames.
- Existing loadIframeSrcdoc clears children of existing Document directly. Replace with normal navigation transaction, fresh Document/realm, stable WindowProxy, cancel old async resources; preserve correct about:srcdoc URL/base/origin/history. Do not publish stale documents.
- Audit first-load failure rollback: iframeAddedCallback registers child and increments pending loads before fallible operations. Ensure child list, pending loads, notification and context ownership are balanced, including reentrant detach. Audit srcdoc path too.
- Audit contentDocument readiness and origin comparison using actual caller execution, not merely owner document; sandbox flags must come from committed navigation, not live attribute. Enforce cross-origin WindowProxy restrictions and opaque origins. Verify sandbox script/navigation restrictions, X-Frame-Options and CSP frame-ancestors. Do not remove security guards to pass tests.
- Cover nested frames, initial about:blank, srcdoc changes/removal, document identity, frame ordering, load once, detach while fetching, navigation during callbacks, parent/top/frameElement, postMessage source/targetOrigin.

## CODEX TODO P0: workers and messaging
- Worker.init maps nested workers to document Frame. Audit creator execution ownership for callbacks, message routing, script base URL and termination; use creator realm and lifecycle owner, not document fallback. Implement nested worker teardown and independent event-loop/microtask semantics.
- Verify worker registration rollback under allocation/header/request failures. Validate classic/module script fetch, origin/CSP, MIME, redirects, credentials, blob revocation, importScripts and module dependencies.
- MessagePort.processTransferList currently mutates ownership while iterating. Validate all transfer entries and duplicates before commit, coordinate with structured clone ArrayBuffer detachment, and handle rollback. Verify transferred port storage lifetime independent of sender realm; audit pending tasks on retransfer. Avoid entering stale realms.
- Ensure message delivery never occurs synchronously in postMessage/start; preserve FIFO and checkpoint between tasks; replace retries with scheduler readiness where possible. The new disabled queue uses orderedRemove; optimize queue head only after validating error ownership.
- Audit SharedWorker session registry, origin/name/URL/type/credentials matching, connect event and port lifetime after client iframe detach, host frame pointers, errors and shutdown. No claim SharedWorker works yet.
- Validate terminated worker wrappers, outstanding fetches/timers, error/messageerror, onmessage timing and nested transfer.

## WPT selection and acceptance
Run pinned upstream WPT using wptserve, including html/semantics/embedded-content/the-iframe-element, html/browsers, webmessaging, workers, and relevant html/dom IDL tests. Add service-workers/service-worker only as separate milestone after dedicated/shared correctness. Inspect actual manifest paths and support files; run multi-origin HTTPS tests with proper hosts and certificates. Compare Chromium and Firefox where behavior differs. Never emulate expected results or weaken assertions.
Run existing local iframe/worker regressions and new tests, WPT, repeated navigation/worker spawn/terminate stress with live realm/task/arena counts. Collect all failures then batch fixes; preserve caches. No unrelated CDP, renderer or major dependency changes. Native worker threading/isolate redesign and ServiceWorker registration/cache/interception lifecycle require separate reviewed implementation after baseline.

## Follow-up
Initial and replacement srcdoc now use Frame.navigate and queued navigation respectively. Validate source changes before considering original srcdoc TODO complete. Audit reentrant detach and load event accounting, sandbox, history, navigation arena ownership and parser behavior.
