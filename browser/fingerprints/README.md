# Koko browser profiles

A profile is a captured browser environment, not a collection of unrelated spoofed values. Keep its user-agent, UA-CH, screen, fonts, WebGL, Canvas, Audio, text metrics and property-order data from the same browser/device capture.

## First profile: Chrome Stable on macOS ARM64

The initial profile id is `chrome-stable-macos-arm64`. Capture it on the Apple Silicon Mac that will run Koko. Do not copy the older `chrome-macos-native` capture as if it represented the current device: that bundle was captured on a different Mac/GPU and an older Chrome build.

### 1. Start an isolated Google Chrome Stable

Quit any Chrome instance using the same remote-debugging port, then run:

```bash
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  --remote-debugging-port=9222 \
  --user-data-dir="$HOME/.koko-profile-capture" \
  --no-first-run
```

Use the Stable app at the path above, not Chrome Beta, Dev or Canary. Keep this capture user-data directory separate from your normal Chrome profile.

Check that Node is running natively on Apple Silicon:

```bash
node -p "process.platform + ' ' + process.arch"
# expected: darwin arm64
```

### 2. Capture the profile

From the Koko Core repository:

```bash
npm run profile:capture:chrome-stable-macos-arm64
```

The script opens the fingerprint playground in a dedicated tab if it is not already open, then captures browser identity, fonts, Canvas probes, WebGL parameters, Audio, text metrics, property order and optional probe-specific baselines.

The capture is written to:

```text
browser/fingerprints/chrome-stable-macos-arm64/
  fingerprint.json
  assets/
```

### 3. Validate before using it

```bash
npm run profile:validate:chrome-stable-macos-arm64
```

The validator checks Chrome Stable/macOS/ARM64 identity consistency, required Canvas and WebGL data, and referenced asset paths. Missing optional Audio, SVG or ClientRects baselines are reported as warnings; Koko will use the provider fallback for those surfaces.

### 4. Use the profile

Pass the profile folder to a Koko `fetch`, `serve` or `mcp` invocation with `--fingerprint-folder`:

```bash
zig-out/bin/koko fetch --fingerprint-folder browser/fingerprints/chrome-stable-macos-arm64 https://example.com
```

The profile's `mode: "profile"` activates captured baselines without enabling the legacy antidetect-only policies and fallbacks. Existing `native` profiles are also treated as captured-profile sources for compatibility; `antidetect` keeps its additional legacy behavior. On macOS ARM64, the `Default` profile automatically prefers this Chrome capture once it exists. Until capture is available, Koko safely falls back to the built-in `koko` identity. Existing default Preferences that still say `koko` are also upgraded implicitly when the capture appears. An explicit `--fingerprint-folder` always takes precedence.

## Profile provider policy

At startup Koko reports the number of surfaces resolved by:

- `profile_baseline`: a captured value from this exact profile.
- `native`: Koko's native implementation.
- `lightweight`: a lower-cost compatibility provider.
- `unsupported`: no usable provider is available.

A missing baseline is not silently replaced with a baseline from another device. The provider falls back according to the surface's policy. Capture and keep profiles from one browser/device tuple together.

## Data handling

Fingerprint profiles contain device characteristics such as installed font names, screen dimensions, GPU renderer and browser version. Treat them as device-identifying data. Keep generated profiles private unless you intentionally want to share them.
