# SPA Core stabilization: P0/P1/P2

Baseline supplied by maintainer: 1,204 expected; 1,124 present; 80 missing; 8 partial; source-only behavior count 0 at 74dd0640. Do not treat these counts as current runtime results.

## P0
- Move seven HTML partial Document accessors to Document.prototype and use an actual body element for assignment.
- Extend local behavior evidence to the eight composite entries (three dataset operations and five iterator cases). Do not convert passing examples into full verified conformance.
- Remaining: real attribute namespace storage (URI/local name/prefix, parser, cloning, serialization, attribute ownership), NamedNodeMap NS APIs, UTF-16 selection and setRangeText, calendar valueAsDate.

## P1
- Respect explicit InputEvent constructor flags; retain existing trusted-event behavior.
- Remaining: InputEvent DataTransfer/target ranges, ShadowRoot focus delegation/slot assignment/live style sheets, real image decode promises, iframe security policies, button command and popover semantics. Do not advertise credentialless/CSP enforcement until implemented.

## P2
- Start with a local illegal-HTML-constructor semantic case. A direct new HTMLInputElement() is not expected to succeed. Custom element construction requires separate coverage.
- Remaining: picker integration requires user activation and a real selection backend; advanced SubtleCrypto requires supported cryptographic algorithms, validation and known-answer vectors. No simulated cryptographic success or permission bypass.

## Verification
Run npm run compatibility:test, npm run coverage:spa, and npm run coverage:runtime -- --profile spa-core after building. Compare source presence, descriptor evidence, case outcomes and binary hash independently. A test that did not run is not a pass.
