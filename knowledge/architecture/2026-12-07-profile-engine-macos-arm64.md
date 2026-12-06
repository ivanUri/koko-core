# Koko Profile Engine — Chrome Stable macOS ARM64

Status: implementation in progress. This document records the first supported native persona and its runtime selection rules.

## First native profile

- Fingerprint bundle: `browser/fingerprints/chrome-macos-native`
- Profile ID: `chrome-macos-native`
- Mode: `native`
- Persona ID: `macos_arm64`
- Browser family: Chrome
- UA-CH platform/architecture/bitness: `macOS` / `arm` / `64`
- Desktop `navigator.platform`: `MacIntel` (Chromium-compatible behavior; do not invent `MacARM64`)
- The bundle is a captured baseline, not a claim that its Chrome build or GPU values represent every Apple Silicon machine.

## Default selection

The `Default` profile selects `chrome-macos-native` only when Koko itself is built for macOS + AArch64 and the bundle exists. Other host targets continue to select `koko`. First-run initialization falls back to `koko` if the native bundle is absent. Existing profile preferences are not rewritten, preserving explicit user choices.

## Validation invariants

A profile identified as `macos_arm64` is rejected unless all of the following hold:

- UA-CH platform is `macOS`.
- UA-CH architecture is `arm` and bitness is `64`.
- `navigator.platform` is `MacIntel`.
- It is a desktop profile (`mobile=false`, `maxTouchPoints=0`).
- The UA contains a Macintosh token and a parseable Chrome version.

The validation prevents contradictory platform signals from silently entering the runtime.

## Compatibility and rollout

- `native` remains distinct from `antidetect`; antidetect-only overrides must not be applied to this captured profile.
- `chrome-current` remains unchanged and continues to exercise the antidetect path.
- Existing explicit profile/fingerprint selections remain authoritative.
- Do not merge this branch until a macOS ARM64 ReleaseFast build and the profile/compatibility test suites pass.

## Known follow-up work

1. Add profile asset lazy loading and a bounded per-process cache; do not preload large probe payloads that a session never uses.
2. Add diagnostics for per-surface source selection (native implementation, profile baseline, lightweight emulation, unsupported) and calculate hit rate from actual adapter use, not merely asset presence.
3. Verify captured Canvas, Audio, WebGL, font, text metrics and geometry data against the exact Chrome build and macOS host used to capture it.
4. Keep host-specific GPU and screen values opt-in; never overwrite a captured profile with unrelated host probes.
5. Add a capture manifest with capture tool/version, browser build, OS build, hardware class, timestamp and per-asset hashes before treating the bundle as reproducible.

## Suggested verification

```sh
zig build test
zig build -Doptimize=ReleaseFast
zig build benchmark -Doptimize=ReleaseFast
```

Run these on macOS ARM64, then run the profile compatibility suite against a real Chrome Stable capture. CI results must be recorded before marking the profile production-ready.
