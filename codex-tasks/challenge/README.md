# Challenge reporting
Implemented passive serialized markup classification in bench/common/challenge.mjs and live crawl JSON reporting. No challenge solving or interaction.
Run node --check bench/live-crawl-export.mjs and node --test bench/common/challenge.test.mjs. Validate on local fixtures, including ordinary articles, login widgets, denial responses, missing documents and multiple providers.
TODO: replace regex markup approximation with structured DOM observations; expose passive iframe/resource observations from native Core as diagnostics, with bounded evidence and no extra requests. Validate provider attribution and false positives. Distinguish unknown coverage from absence. Preserve raw benchmark success and failure counts. Do not infer CAPTCHA subtype or confirmed blocking without evidence. No automated challenge interaction.
Integrate with other pending PRs carefully: PR #2 also edits bench/live-crawl-export.mjs. Register this folder in consolidated codex-tasks index after merging.

## Native implementation added on main
Detector.zig uses fixed-size provider evidence bits and exact domain boundaries. Frame observes absolute iframe/script src and navigation URLs, resets on navigation and aggregates active child frames. CLI emits provider evidence via existing logger. No blocking or subtype claims. Source-only, not compiled. Validate Zig Uri API and Frame initialization/reset, parser late attributes, relative URL resolution, redirect/response coverage, and logger output. Remaining: structured native JSON transport to benchmark/SDK, response headers and widget evidence, subtype classification with validated fixtures. Do not treat missing evidence as proof of absence.

## Follow-up
Added passive Google /sorry navigation evidence in Detector and a standalone host-side lifecycle with epoch, deadline, cancellation and explicit completion tests in bench/common. Not yet wired into the native navigation runner. Validate via zig build test -Doptimize=ReleaseFast and node --test bench/common/challenge-lifecycle.test.mjs. Native diagnostics must expose interstitial evidence separately from provider bits. For local testing use synthetic pages with explicit host-confirmed completion, never third-party challenge automation. Generic computer vision remains a separate optional project; do not load captcha assets into Core.

## Native structured report (phase 1)

Core now exposes a passive, versioned report through `Koko.getChallengeStatus`, the public Frame wrapper, and fetch diagnostics. The report distinguishes unobserved documents, provider presence, likely verification, HTTP denial and rate limiting. The top-level response status is not inherited from iframes; historical provider observations do not establish a blocked document. No extra requests or page interaction are performed. The report contains no URLs, secrets, response bodies, or tokens. A completed observation with no detected evidence is not proof that the site has no challenge. Manual verification remains a host responsibility; rate limits and access denials must be respected. Existing host lifecycle remains separate. Model assets are not loaded into the native engine.

Run the pure Zig tests for `src/core/challenge/Engine.zig` and existing detector, then run native build and integration tests with local synthetic fixtures. The native CDP endpoint is a polling snapshot, not an event subscription or a verification-completion protocol.

## Native manual verification lifecycle (phase 2)

`Koko.getChallengeStatus` includes a lifecycle snapshot with document identity (frameId, loaderId, epoch), state and remainingMs. The host can record a manual verification handoff with `Koko.beginManualVerification` (identity, timeoutMs; default 120 seconds, maximum 300 seconds). The UI may ask its human operator to perform an authorized verification in a supported browser. `Koko.endManualVerification` (identity, cancel) ends or cancels the bookkeeping only. This is not a success assertion: verificationConfirmed remains false, and the observed access status remains authoritative. Explicit denial and rate limiting cannot be overridden. Document replacement, stale identities and teardown invalidate handoff. Expiration is evaluated from the monotonic clock on snapshot or command, not a background timer.

The native state machine does not launch another browser, transfer session cookies, resume a navigation, or automate a challenge. A host UI or SDK must implement its own notification and user interaction. The ONNX assets remain separate and are not executed by this engine. For generic computer vision, use a standalone offline evaluation workflow with owned, non-challenge images.

Unit tests: `zig test src/core/challenge/Lifecycle.zig`. Then validate the CDP API with a synthetic fixture; do not attempt automated third-party verification.
