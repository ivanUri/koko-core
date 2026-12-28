# Koko WebIDL compatibility framework

This directory contains compatibility tooling only. It is not linked into the
Koko production binary and does not embed Blink or Chromium.

The framework uses four evidence layers:

1. WebIDL inventories from pinned WebRef/Blink-compatible `.idl` checkouts.
2. A structured Koko source inventory of `JsApi` and `bridge` declarations.
3. Side-effect-free runtime surface snapshots from Chromium and Koko through
   the existing CDP adapters.
4. Deterministic behavior/WPT results with explicit outcome classifications.

For the curated WebRef crawl, the JSON adapter reads `ed/index.json`, every
`ed/idlparsed/*.json` file, and `ed/events.json`. It preserves specification
provenance and normalizes the parsed WebIDL into the same resolver/report
model as the legacy IDL path; it does not generate production bindings.

## Quick start

```sh
npm run compatibility:test

# Use a local WebIDL checkout or a deterministic fixture.
node compatibility/cli.mjs inventory webidl \
  --input compatibility/fixtures/webidl \
  --source fixture --output /tmp/koko-webidl.json

node compatibility/cli.mjs inventory webref \
  --input compatibility/upstream/webref --output /tmp/koko-webref.json

node compatibility/cli.mjs inventory koko \
  --root . --output /tmp/koko-api.json

node compatibility/cli.mjs report \
  --expected /tmp/koko-webidl.json \
  --actual /tmp/koko-api.json \
  --output compatibility/reports/local.json \
  --markdown compatibility/reports/local.md

# Generate WebIDL conversion probes for a fixture operation.
node compatibility/cli.mjs binding-cases \
  --interface Event --operation initEvent \
  --output /tmp/event-binding-cases.json

# Full pinned curated inventory, report, tasks and non-runtime skeleton.
node compatibility/cli.mjs baseline \
  --input compatibility/upstream/webref --format webref-curated \
  --output compatibility/reports/webref-curated-window

# Generate runtime-visible Zig WebIDL stubs for definitions not yet owned by a
# handwritten binding. Unimplemented members use deterministic WebIDL-shaped
# fallback values (Promise, numeric, string, boolean or undefined); generated
# files are marked STUB, grouped by their WebRef source IDL, and appended after
# handwritten APIs. This covers the runtime interface-like surface, not every
# WebRef dictionary/enum/typedef definition.
node compatibility/cli.mjs zig-stubs \
  --inventory /tmp/koko-webref.json \
  --actual /tmp/koko-api.json \
  --output src/core/webapi/modules \
  --aggregate-dir src/core/webapi/generated
```

Generate typed Zig declarations for every WebIDL definition kind and member,
including dictionaries, enums, typedefs, callbacks, mixins and includes:

```sh
node compatibility/cli.mjs structural-bindings \
  --inventory /tmp/koko-webref.json \
  --root . \
  --output src/core/webapi/types \
  --report src/core/webapi/structural_report.json
```

The complete WebRef declaration model is generated separately from the
runtime registration projection. This keeps dictionaries, enums, typedefs,
callbacks and mixins available for conversion and semantic binding without
installing them as Window globals:

```sh
node compatibility/cli.mjs webref-descriptors \
  --inventory /tmp/koko-webref.json \
  --actual /tmp/koko-api.json \
  --manifest src/core/webapi/generated_manifest.json \
  --zig src/core/webapi/generated_types.zig

node compatibility/cli.mjs status \
  --manifest src/core/webapi/generated_manifest.json \
  --actual /tmp/koko-api.json \
  --output src/core/webapi/status_report.json
```

The descriptor contains every WebRef definition and member, including a
member-level implementation status, owner, dependency list and missing-work
list. `generated_stubs`
contains only applicable runtime interface-like definitions; the descriptor is
the source for future WebIDL conversion and semantic binding tiers.

## Web API ownership

Runtime ownership is one physical module tree with two explicit ownership
markers. `src/core/webapi/catalog.zig` owns the ordered handwritten
registration groups; `src/core/webapi/modules/<spec>/generated/` owns the
co-located WebRef runtime stubs and `src/core/webapi/generated/` owns their
context aggregates; `src/core/bindings/ApiRegistry.zig` only composes them and
preserves class-ID order. The complete contract is documented in
[`src/core/webapi/README.md`](../src/core/webapi/README.md) and checked by
`compatibility/tests/webapi-architecture.test.mjs`.

The fixture is only a parser regression input; it is not a compatibility
baseline. Run `node compatibility/cli.mjs update-upstream` to fetch the pinned
source repositories. The command records commit IDs and a content hash in
`upstream/manifest.json`; large checkouts remain ignored by Git.

Runtime surface collection reuses `bench/adapters/`:

```sh
node compatibility/cli.mjs introspect \
  --engines chromium-cdp,koko-cdp \
  --chrome-bin /path/to/chrome \
  --koko-bin ./zig-out/bin/koko \
  --output compatibility/reports/surface.json
```

WPT execution is intentionally an adapter boundary. A WPT checkout and its
local test server are required; missing environments are reported as
`UNSUPPORTED` or `HARNESS_ERROR`, never as passing tests.

## Schemas and status rules

Stable IDs are based on source/interface/member identity. API presence,
binding correctness, behavior verification, and test coverage are separate
fields. The report never collapses them into one compatibility percentage.

API statuses are `IMPLEMENTED_VERIFIED`, `IMPLEMENTED_UNVERIFIED`, `PARTIAL`,
`MISSING`, `STUB`, `INCORRECT`, `UNSUPPORTED_BY_DESIGN`, `NOT_APPLICABLE`, and
`UNKNOWN`.

Test statuses are `PASS`, `FAIL`, `TIMEOUT`, `CRASH`, `SKIP`, `EXPECTED_FAIL`,
`UNSUPPORTED`, `NOT_RUN`, and `HARNESS_ERROR`.

## Upstream policy

Chromium is a reference implementation and runtime oracle, not the
specification authority. WebRef/WPT and the relevant specification decide
whether a Chromium/Koko difference is a defect. No website hostname, URL,
framework, DOM shape, or CSS class is used in production logic.

## Current limitations

- Initial upstream checkouts are not committed; the first reproducible run must
  initialize `upstream/manifest.json` locally or in CI cache.
- Full WPT execution depends on an external WPT checkout and local server.
- Runtime surface collection requires built Koko and a locally available
  Chromium executable.
- The Koko inventory reports registration metadata; meaningful behavior still
  requires binding and differential tests.
- Binding probes are generated from WebIDL conversion contracts and must be
  executed by a suite module through `differential --suite`; the generator does
  not claim an API is correct merely because a probe file exists.

## P0 semantic baseline

Initialize only WebRef first (WPT is large):

```sh
node compatibility/cli.mjs update-upstream --only webref
# Save the resulting upstream/manifest.json to reproduce this revision.
node compatibility/cli.mjs update-upstream --only webref --locked
node compatibility/cli.mjs baseline --input compatibility/upstream/webref \
  --format webref-curated --output compatibility/reports/webref-window
```

Use the actual IDL directory in the checkout if its layout differs.
The baseline emits source inventories, semantic diagnostics, report, prioritized
tasks, binding metadata and `skeleton/` metadata grouped by specification. The
skeleton is generated outside `src/` and is not a verified runtime coverage
report or a native implementation.
Context defaults to Window; use --context DedicatedWorker or SharedWorker
for a separate inventory. Declared exposure is not proof of runtime registration.
SecureContext is retained as metadata, not evaluated against an origin.
Inventory schema 3 preserves signature-based interface member IDs and qualifies
other declaration kinds to avoid collisions in aggregated WebRef. Reports join
members to their declaration IDs, not display names. Conflicting declaration
kinds are reported as semantic diagnostics. Regenerate old baselines before gating. Partial declarations and mixins are
merged; inheritance chains and nested type descriptors are retained.
Complex conversion rules and unsupported grammar still require review.
No generated code is linked into the browser. A source scan is not a substitute
for executing idlharness and WPT. Task priority is an initial SPA policy.

## Binding metadata and WPT adapter

```sh
node compatibility/cli.mjs binding-metadata --inventory /tmp/koko-webidl.json --output /tmp/bindings.json --zig /tmp/bindings.zig
node compatibility/cli.mjs wpt-batch --manifest /tmp/wpt-manifest.json --command /path/to/wpt-adapter --arg={test} --output /tmp/wpt-results.json
```

The binding generator emits reviewable metadata, not native implementations.
A batch manifest contains `{"ids":["/dom/example.html"]}`. The adapter must
emit an explicit matching JSON-line verdict (`id`, `status`, optional
`subtests`), or mozlog test_end/test_status events. A successful process exit
alone never counts as PASS. WPT checkout, test server and actual engine
adapter are still external prerequisites.

## SPA product profiles

Generate a product-scoped baseline without overwriting the full inventory:

```sh
node compatibility/cli.mjs baseline --input compatibility/upstream/webref/ed/idl --profile spa-core --output compatibility/reports/spa-core
node compatibility/cli.mjs baseline --input compatibility/upstream/webref/ed/idl --profile spa-extended --output compatibility/reports/spa-extended
```

Core focuses on DOM, navigation, events, CSSOM, network, streams and observers.
Wide interfaces use explicit member allowlists. Extended adds selected workers,
storage, networking and graphics. Unselected APIs remain in the full report.
Profile selection is product policy, not observed site usage or conformance.
The profile hash is part of regression scope.
Schema 5 also parses the literal `async_iterable` syntax used by Streams.
The next SPA batch exercises form reset, numeric number/range controls,
select/optgroup operations, shadow focus retargeting and reader/writer locks.
Calendar input conversions, full scrolling semantics and asynchronous stream
algorithms still require independent conformance work.

For the native SPA batch, the HTML regression fixtures exercise observer
options, shadow HTML replacement, dataset naming, reflected content attributes,
URLSearchParams conversion, AbortSignal sequence validation, stream cancellation
and MediaQueryList listener registration. Listener aliases and reflected HTML
attributes do not imply full viewport change dispatch or network behavior.
Run native tests in addition to the source baseline.

Schema 4 recognizes escaped WebIDL identifiers, special operations, stringifiers
and async iterables. Composite binding evidence is PARTIAL until verified by
behavior tests. SPA profile v2 excludes selected non-essential proposals from
wide interfaces; regenerate its baseline and do not compare across hashes.


## Local coverage commands

Use Node.js 22+. Restore the committed WebRef lock once (no Zig build needed
for source coverage):

```sh
npm run coverage:init
npm run coverage:spa
npm run coverage:extended
npm run coverage:full
npm run coverage:gate
```

Generated reports live under ignored `coverage-results/<profile>/`, separate
from version-controlled historical reports. The source commands show present /
comparable entries, status counts, binding evidence and behavior evidence
separately. Source presence is not a conformance percentage. The gate defaults
to the committed SPA Core report and rejects missing entries, loss of source
presence, newly stubbed/incorrect implementations, and scope changes. To
compare two runs of the same profile:

```sh
npm run coverage:spa -- --output coverage-results/candidate
npm run coverage:gate -- --baseline /path/to/previous/report.json --current coverage-results/candidate/report.json
```

Use `--profile spa-extended` with an explicit baseline for extended, or
`--profile full` with a compatible regenerated full baseline. Old reports
without matching scope metadata cannot be used as gates. Do not update WebRef
between A/B runs. Gate exit 0 = pass, 1 = regression/scope drift, 2 = invalid
input or execution failure.

Optional full local CI integration (first run coverage:init separately):

```sh
npm run ci:full -- --coverage
```

Runtime global-surface comparison requires installed Node dependencies, a
built Koko binary and local Chromium/Chrome:

```sh
npm ci --ignore-scripts
node scripts/build-with-v8.mjs dev
npm run coverage:runtime
npm run coverage:runtime -- --profile spa-extended --chrome-bin /path/to/chrome
```

Runtime collection uses selected applicable Window interface/namespace names
from the WebRef profile, compares own global presence and saves raw descriptors,
differences, a binary SHA-256 and separate JSON/Markdown summary. It does not
claim member-level or behavior conformance, does not invoke getters, and does
not run WPT. The runtime command does not build automatically. Explicit
`--koko-bin` binaries may not match the current source checkout. Runtime
presence is relative to the Chromium reference environment. Do not merge these
counts with the source coverage score. Full WPT and idlharness still require
independent test execution and evidence mapping.

### Upstream lock portability

WebRef is pinned by its upstream Git commit and canonical Git tree SHA, not a
locale-dependent filesystem walk. Locked restores check the commit, tree and
clean checkout; they never advance the upstream revision. The separate IDL
inventory content hash still measures actual parser inputs and is checked by
the regression gate. If that hash differs, investigate checkout/input drift
rather than bypassing the gate. The initial WebRef lock migration keeps the
existing upstream commit and historical report IDs unchanged.


## WebIDL2 migration (P0, staged)

The upstream parser is pinned to webidl2 24.5.0 (W3C license, tooling only).
The adapter converts its AST into the existing schema-5 inventory without
changing native Zig bindings or the default parser. It preserves type-position
annotations separately. Unsupported AST nodes fail explicitly rather than
falling back to the old parser.

Install with npm ci, then run:

    npm run compatibility:test
    npm run coverage:init
    npm run webidl:audit -- compatibility/upstream/webref/ed/idl /tmp/koko-webidl-audit.json

The audit compares the same input hash across Window and worker contexts,
reports added/removed/changed member identities and definition/diagnostic
changes, and records upstream validation findings. Use a new report path:
the audit does not overwrite an existing file. Exit 0 means the projected
inventories match; exit 1 means differences; exit 2 means an execution or
parse error. This is not WPT or runtime conformance. Review every semantic
difference before switching the default; do not regenerate coverage baselines
just to hide regressions.

Migration checklist:
- [x] Pin WebIDL2.js and add an AST adapter.
- [x] Add an explicit parser injection boundary and read-only comparison gate.
- [x] Add focused adapter regression fixtures.
- [ ] Execute npm ci and the full compatibility test suite.
- [ ] Audit the locked WebRef corpus, resolve intentional grammar/metadata
      differences, and compare SPA profile identities and coverage.
- [ ] Switch the default only after the migration gate and coverage gate pass.
- [ ] Extend native binding generation using reviewed semantic policy and WPT.


### Migration gate hardening

The audit now verifies the exact clean WebRef checkout against its locked Git
commit and tree, checks that all contexts use the same content hash, and reports
full member/definition differences, includes and semantic diagnostics. The Window
audit also compares spa-core and spa-extended scopes separately. A non-empty
type-position annotation is a semantic difference, not silently discarded.
Binding metadata preserves such annotations and requires manual review until
the native conversion backend implements them.

To test the audit without a WebRef checkout, use:

    npm run webidl:audit -- --fixture compatibility/tests/fixtures/webidl-upstream /tmp/koko-webidl-fixture.json

Fixture mode is explicitly marked unlocked; it cannot establish WebRef parity.
The default parser is still unchanged. No WPT pass or runtime compatibility is
claimed from AST parsing. In a source-level smoke run using the WebIDL2.js
bundle checked into WPT (upstream commit e6d8ab852ec4e76596f6e308eb7f2efc8b613bfd,
version 24.5.0, not the npm tag commit), the adapter parsed seven files at the
locked WebRef revision: dom, html, fetch, streams, url, cssom, and webidl.
This is not an npm installation or the full migration gate.

### Native reflection batch

The v2 allowlist generates ordinary writable DOMString and boolean [Reflect]
bindings through the existing Zig AttributeReflection helpers. Explicit content
names must match the IDL (including quoted aliases). Special reflection,
nullable/USVString conversion, secure-context, and nested annotations are rejected.
The generated declarations are compiled into the real JsApi surfaces, not mocks.
This batch adds 21 previously absent reflected attributes in HTMLAreaElement,
HTMLTableCellElement and HTMLTableElement, and migrates three existing script
attributes to generated code. It does not implement table collection algorithms,
image map navigation or additional layout behavior. A native HTML regression
fixture covers live get/set, removal, aliases, boolean truthiness and descriptors.
Native compilation and runtime verification remain pending.

### Native WebIDL integer conversion batch

The opt-in Caller policy uses V8 ToNumber and a shared Zig integer converter for
modulo, Clamp (ties-to-even) and EnforceRange. The first consumer is Blob.slice
with its two optional [Clamp] long long arguments in pinned WebRef FileAPI.idl.
Legacy conversion is unchanged. Omitted/undefined and explicit null are distinct.
638 numeric reference vectors were generated by executing the integer
conversion exports of jsdom/webidl-conversions v8.0.0 (BSD-2-Clause), excluding
results outside the JS safe integer range. Exact native 64-bit boundary tests
and a Blob HTML fixture supplement these vectors. Zig/V8 execution is pending.
Do not use this opt-in policy for nullable or variadic arguments without
reviewing their separate IDL semantics.

### Native WebIDL string conversion batch

WebIDLString.zig uses V8 ToString and the existing WTF-8, scalar UTF-8 and
Latin-1 string primitives. Explicit DOMString, USVString and ByteString
conversion paths reject symbols and preserve exceptions thrown by user
coercion. CharacterData uses the DOMString and LegacyNullToEmptyString paths;
TextEncoder.encode and encodeInto use USVString. Caller preserves pending
conversion exceptions. The ByteString backend is available for reviewed
consumers but Headers is intentionally unchanged until byte storage and output
semantics are audited. The legacy generic Value.toString and byte-slice mapping
are unchanged. The HTML fixture contains 18 input vectors derived by
executing jsdom/webidl-conversions v8.0.0 and covers four native entry points.
Native Zig/V8 compilation and execution remain pending.

### Native WebIDL floating-point conversion batch

WebIDLFloat.zig distinguishes restricted float/double from unrestricted
float/double, using V8 ToNumber and native IEEE rounding. Restricted inputs
reject NaN, Infinity and binary32 overflow; unrestricted inputs preserve
nonfinite values and signed zero. Local accepts explicit argument wrappers;
legacy f32/f64 mappings and native return paths remain unchanged. First
consumers are HTMLMediaElement.volume, playbackRate and currentTime (pinned
HTML IDL declares double). This does not fix media-specific range rules,
playback algorithms, or dictionary conversion. 96 expected numeric
vectors were produced by running the float/double exports from
jsdom/webidl-conversions v8.0.0; the native HTML regression checks rejection,
coercion, exception identity and absence of mutation on audio/video.
Native Zig compilation and V8 runtime tests remain pending.

For the current project checkpoint and remaining roadmap, see
[the IDL integration checkpoint](../docs/idl-integration/CHECKPOINT.md).

### Native WebIDL dictionary pilot

WebIDLDictionary.zig introduces explicit, compile-time validated member groups
(base first, lexicographic within each group). Reads use V8 Get once per
member; null/undefined are empty dictionaries, primitives reject, missing
members use declared defaults or TypeError. Initial members are boolean and
borrowed any only; generic Local struct conversion is unchanged. Event and
CustomEvent constructors opt in; CustomEvent detail is persisted only after
successful conversion, with cleanup on construction failure. Probe does not
read getters. Regression fixture is informed by WPT Event-constructors.any.js
plus targeted dictionary/identity tests. Sequence, nullable, nested and
persistent-handle members and MutationObserver migration are pending. Native
build and execution are not yet verified.

### Advanced native conversion and WPT pilot

Sequence uses V8's actual Symbol.iterator, cached next, and iterator close on
member conversion failure. AbortSignal.any and MutationObserverInit are native
consumers. Explicit interface-or-long and double-or-sequence unions avoid the
legacy conversion-probing heuristic; Select.add and IntersectionObserverInit
consume them. Select.remove uses an arity-only overload selector, distinguishing
omitted from explicitly undefined. Observer callback functions are borrowed
during conversion and retained only after successful arguments, with errdefer
on native construction failure. General type-distinguished overloads, callback
interfaces, Promise conversion, all IDL member kinds and full conformance are
not complete. IntersectionObserver still lacks delay, scrollMargin and
trackVisibility semantics. No global conversion rewrite.

Run the pinned Window WPT smoke with a running Koko CDP instance and WPT server
from the exact clean checkout listed in compatibility/wpt/webidl-smoke.json:

    WPT_ROOT=/path/to/wpt WPT_ADDR=http://localhost:8000 KOKO_CDP_HTTP=http://127.0.0.1:9222 npm run webidl:wpt -- /tmp/webidl-wpt.json

The adapter uses CDP new-document injection to register the real testharness
completion callback. No completion, empty subtests, unknown status, failing
subtests or missing executable cannot count as PASS. Window-only smoke; worker
variants, full manifest expansion and server/binary provenance automation
remain pending. Native execution and actual CDP/WPT results are unverified.
