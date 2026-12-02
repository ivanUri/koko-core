# Zig 0.17.1 / V8 15.8 migration gates

The existing v0.1.0 macOS arm64 release remains pinned. Core-only changes do not change the wrapper fingerprint. Do not merge into main on compilation alone.

- WebAPI registration: enumerate declarations, not instance fields; run the registration/receiver smoke test and collection regression tests.
- Runtime ABI: call the existing native sizeof checks before constructing CreateParams/HandleScope and loading snapshots. This is not full offset/alignment validation; that needs a new wrapper release.
- Microtask queues: keep cppgc roots until V8 clears the associated stable weak Global; reclaim outside active checkpoints and native callbacks. At shutdown clear weak handles before freeing their storage. A pending job can keep a retired realm alive; stress-test retention. Explicit native detach and safe cancellation are follow-up work; do not pump retired queues to force collection.
- Receiver semantics: V8 15.8 property interceptors supply Holder, not the original receiver. Core exposes this as getHolder; Window named lookup resolves the holder's creation context and never falls back to the caller's document for a detached holder. Ordinary WebIDL accessors already use FunctionCallbackInfo; verify inherited collection access, Reflect.get/set, descriptors, strict setters, invalid receivers. Do not claim full parity.
- CI: verify the release checksum and manifest, build and test with the release profile. Linux needs its own published native artifact.
- Snapshot: generate a new snapshot only after registration and lifecycle tests pass. Never reuse V8 14 bytes.
- Compare lifecycle/WPT/networking and repeated navigation RSS against the old Core. Shared linking, incremental compilation and runtime performance improvements remain separate experiments.

Commands (macOS arm64):
```sh
node scripts/build-with-v8.mjs verify
node scripts/build-with-v8.mjs dev
node scripts/build-with-v8.mjs test -Dtest-filter="V8 migration"
node scripts/build-with-v8.mjs test
```
