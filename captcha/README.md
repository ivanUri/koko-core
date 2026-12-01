# Offline CAPTCHA lab assets

This directory is no longer a Chrome extension. The extension manifest,
service worker, popup, host permissions, declarative network rules and content
script helpers were removed.

The ONNX Runtime Web bundle, WASM binaries and model files remain as offline
assets for the local lab. The historical `recaptcha.js` bundle is retained as
the original solver source, but it is not loaded by Koko and is not permitted
to run against remote challenge providers. The supported integration entry
point is [`labs/captcha-solver.js`](../labs/captcha-solver.js), which enforces
the local-only policy and communicates only with the synthetic lab fixture.

See [`labs/README.md`](../labs/README.md) and
[`labs/automation-policy.json`](../labs/automation-policy.json).
