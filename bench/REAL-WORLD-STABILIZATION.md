# Real-world Core Stabilization — baseline 2026-12-03

Evidence: 100-site native fetch baseline, 74 DOCUMENT_CAPTURED, 17 TIMEOUT,
4 PROCESS_EXIT, 4 LOW_CONTENT, 1 CRASH. A captured document is not a verified
compatibility pass. The baseline's warning logs are not a full exception census.

## Candidate fixes in this branch

- Response.bytes() / blob(): consume stream data with the existing asynchronous
  StreamConsumer; preserve binary data and Blob MIME type (Angular, NYTimes).
- Native data: fetch: route locally through the existing DataUrl decoder
  (YouTube); do not send the data URL to curl.
- Native AnimationEvent: constructor, inherited Event properties, own getters
  (YouTube). This does not implement CSS animation scheduling.
- Generic collection iterator find: delegate to V8's iterator helper (Astro);
  this is not complete Iterator prototype parity.
- Host cancellation: check immediately following wait and observation; separate
  pre-snapshot cancellation from snapshot export.
- Direct-core benchmark: optional debug logging and macOS native sampling before
  killing timed-out process; classify host deadline exits and suspicious titles.
  Title-based classification is heuristic, not verified HTTP or content evidence.

## Open P0: no root-cause claim without native stack

- Tiki: drawImage missing, followed by native segmentation fault at
  0xaaaaaaaaaaaaaad2. Need symbolized Debug or ReleaseSafe stack and minimized
  fixture; cannot attribute invalid memory access to Canvas just by adjacency.
- Notion, GitHub and other timeout sites: capture last stage and macOS sample;
  investigate V8/host stack, scheduler, network callbacks, observer delivery and
  realm ownership. Observer exceptions around termination are not proof of cause.
- Memory: sample RSS again with a known optimize mode; profile allocation and
  retention separately. A single RSS peak is not evidence of a leak.

## Open API/Network work

- Canvas drawImage and Path2D: actual image decoding, pixel compositing,
  overload handling, retained path geometry, rendering integration. No no-op.
- ElementInternals / attachInternals: custom-element attachment semantics,
  state and form-associated behavior; verify deferred upgrades independently.
- Navigator UAData: observed null (Dân Trí); existing profile feature may
  intentionally disable it. Validate profile and secure-context behavior.
- PushSubscription: depends on a real Push API lifecycle, not an empty constructor.
- BBC SSL connection error: inspect curl/TLS/network diagnostics; do not disable
  certificate validation.
- Native challenge report, HTTP status, final URL, hydration and site-specific
  assertions remain necessary for accurate real-world compatibility metrics.

## Validation

Run `node --test bench/tests/real-sites-core.test.mjs`, rebuild Koko with
the repository's normal native build process, then run native CI
(`npm run ci:full`) and the new HTML regression fixture. Retest target sites
with `--site ID --save-html --log-level debug --sample-on-timeout`, keeping the
same timeout and settle settings as baseline. Finally run all 100 again.
Record binary SHA and optimize mode; do not equate captures with correctness.
The native patches are candidates until local build, regression and live-site
results confirm them.
