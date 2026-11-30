# Standard image APIs and worker ownership

P0: implement ImageData Uint8ClampedArray overloads with WebIDL overload dispatch, inferred height, exact length checks, detached-buffer handling and correct realm ownership. Preserve existing numeric constructors. Add WPT-compatible synthetic fixtures for invalid dimensions and aliasing.

P0: evaluate existing image dependencies and implement bounded PNG/JPEG decoding for ordinary local image fixtures. Check dimensions and decoded byte limits before allocation; test malformed input and cleanup. No new dependency until existing build integration is reviewed.

P0: audit Worker and WorkerGlobalScope teardown, pending message leases, context ownership and nested worker termination. The fetched-script duplicate allocation was removed; verify the buffer remains immutable and live until deferred evaluation or cancellation. Run existing worker and iframe regressions, repeated creation/termination and RSS tests. Do not weaken assertions.

Status: fetched-script allocation change implemented, unverified. Other work pending. No CAPTCHA automation or model integration. Run ReleaseFast build and tests centrally.

## Phase 1 compatibility gate
Added deterministic loopback WebAssembly instantiation, clamped typed-array and MutationObserver workloads to direct-core. Run node --test bench/tests/*.test.mjs bench/common/*.test.mjs, ReleaseFast build/test, and node bench/suites/direct-core.mjs --iterations 5 --warmup 1. Record failures individually, do not treat a missing marker as success. Live reCAPTCHA demo is passive navigation/diagnostic observation only; no interaction or inference on challenges. Phase 2 generic offline intelligence benchmark deferred until Phase 1 validation.
