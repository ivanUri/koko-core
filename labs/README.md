# Koko local automation/ML lab

The lab keeps CAPTCHA-related experiments local and deterministic. It is not a
Chrome extension and it does not load or automate Google, Cloudflare, or any
other third-party challenge.

## Fixture

Serve the repository on port `8765` and open the synthetic automation fixture:

```text
http://127.0.0.1:8765/labs/automation.html
```

`recaptcha.html` is intentionally untouched and remains the real Google
test-key fixture. `automation.html` contains the synthetic same-origin iframe
challenge. The local runner sends a scoped `postMessage` to the frame and the
fixture reports the result back to the parent. This makes iframe selection and
lifecycle behavior testable without a remote CAPTCHA or token.

## Policy

`automation-policy.json` is the lab boundary. The runner accepts only the two
loopback origins, permits local frame messages and offline model inference,
and explicitly disables external navigation and token submission.

`KokoCaptchaLab.loadLocalModel()` and `inferLocalTensor()` expose the local
ONNX Runtime path for controlled ML experiments. Inputs must be supplied by
the lab harness; the runner does not fetch challenge images or submit model
results to a remote provider.

The ONNX Runtime and model files under `captcha/` remain available as offline
ML assets. They are not injected into arbitrary pages and no model result is
used to solve a third-party challenge.

## Chrome extension status

The lab runner is the integration point for Koko. It does not depend on
Chrome extension APIs, service workers, popup state, host permissions, or
declarative network rules. The old bundled solver source remains under
`captcha/recaptcha.js` for reference, but is not loaded by this fixture and
cannot be used as the lab entry point.
