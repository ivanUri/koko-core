# Koko Core Architecture

> Canonical orientation document for engineers and coding agents.
>
> Read this file first, then inspect only the subsystem and tests relevant to
> the change. It is an architectural map, not a replacement for source-level
> verification. Update it when ownership, boundaries, build dependencies, or
> major execution paths change.
>
> Last verified: 2026-11-29. Repository: `ivanUri/koko-core`.

## 1. Executive summary

Koko Core is an independent, lightweight, headless browser runtime for web
execution, crawling, testing, automation, and AI agents.

It is not a Chromium wrapper and must not embed Blink or Chromium in the
production runtime. The production engine is:

```text
Zig runtime and authoritative DOM
        +
V8 JavaScript execution
        +
html5ever HTML parsing
        +
libcurl/network and profile services
        +
Rust Stylo CSS style engine
        +
Rust Taffy layout and Parley text measurement
        +
CDP, MCP, and CLI adapters
```

The central design rule is ownership:

- Zig owns the browser lifecycle, DOM, realms, scheduling, navigation, and
  resource ownership.
- V8 owns JavaScript execution inside Koko-owned isolates and contexts.
- Rust owns Stylo, Taffy, and Parley implementation state behind narrow C ABI
  boundaries.
- CDP and MCP project engine state; they must not reimplement browser
  semantics.
- Chromium/Blink is a reference implementation for differential testing only.

## 2. Repository map

```text
src/
  koko.zig                    Public Zig orchestration and fetch entry points
  adapters/
    cli/                      `koko fetch`, `serve`, `mcp`, `profile`, help
    cdp/                      CDP server/transport adapter entry points
  core/
    browser/                  Browser, Session, Page, Frame, navigation,
                              HTTP coordination, StyleEngine, LayoutEngine
    dom/                      Authoritative Zig DOM and DOM wrappers
    parser/                   HTML/XML parser integration and parse lifecycle
    html5ever/                Rust/html5ever bridge and parser callbacks
    js/                       V8 bridge, values, isolates, contexts,
                              scheduler, microtasks, realms
    webapi/                   Window, Document, Element and Web Platform APIs
    layout/                   Rust static library plus Zig C ABI wrapper
    xpath/                    XPath parser/evaluator
    semantic/                 Semantic tree and extraction support
    browser/tests/            Deterministic browser/Web API fixtures
  runtime/
    App.zig                   Process-level services and startup
    Config.zig                CLI/runtime configuration
    network/                  Curl/network policy, cache, connection handling
    storage/                  SQLite/profile-backed state
    profile/                  Persistent profile and fingerprint state
    ResourceController.zig    RSS/VMS/admission/resource policy
    ArenaPool.zig             Reusable arena ownership
  protocols/
    cdp/                      CDP transport, sessions, domains, handles
    mcp/                      MCP server, tools, resources, actions
  support/                    Allocators, logging, native APIs, utilities
  testing/                    Zig test runner, local servers, test helpers
bench/
  runner.mjs                  Deterministic benchmark runner
  adapters/                    Koko/Chromium/other runtime adapters
  suites/                      Startup, navigation, DOM, Stylo, memory, etc.
compatibility/                WebIDL/binding compatibility checks
docs/                         Subsystem design notes and investigations
knowledge/                    Historical decisions, bugs, and test evidence
```

Important existing guides:

- [`CODEBASE_OVERVIEW.md`](CODEBASE_OVERVIEW.md): broad repository tour.
- [`AGENTS.md`](AGENTS.md): mandatory correctness and ownership rules.
- [`docs/stylo-integration.md`](docs/stylo-integration.md): Stylo bridge
  details.
- [`docs/architecture-module-boundaries.md`](docs/architecture-module-boundaries.md):
  module boundary rules.
- [`bench/README.md`](bench/README.md) and [`bench/SPEC.md`](bench/SPEC.md):
  measurement contract.

## 3. Layered architecture

```text
External clients and agents
        |
        +-- TypeScript Koko SDK (separate repository)
        +-- CDP clients
        +-- MCP clients
        +-- CLI users
        v
Adapters and protocols
  src/adapters/       src/protocols/cdp/       src/protocols/mcp/
        |
        v
Browser runtime kernel
  App -> Browser -> Session -> Page -> Frame
        |
        +-- navigation/network/resource loading
        +-- V8 realm and scheduler
        +-- authoritative DOM and parser
        +-- Web APIs and events
        +-- StyleEngine -> Stylo
        +-- LayoutEngine -> Taffy + Parley
        v
Native/runtime services
  libcurl, SQLite, V8, html5ever, Stylo, Taffy, Parley, platform APIs
```

The dependency direction is intentional: protocol code may call the engine;
the engine must not depend on CDP/MCP behavior. Exporters and benchmarks must
observe engine state rather than repair it after the fact.

## 4. Runtime ownership tree

```text
App
├── process configuration
├── Network / HTTP policy / cache
├── profile and persistent storage services
├── telemetry and notifications
├── ArenaPool
└── ResourceController
    └── Browser
        ├── V8 isolate/environment
        └── Session
            ├── scheduler and session state
            ├── cookies/profile view
            └── Page
                └── top-level Frame
                    ├── Document
                    │   └── authoritative Zig DOM tree
                    ├── Window and Web APIs
                    ├── JavaScript realm / V8 context
                    ├── parser and script managers
                    ├── StyleEngine / Stylo bridge
                    ├── LayoutEngine / Taffy / Parley bridge
                    └── child frames and browsing contexts
```

### Ownership invariants

1. The Zig DOM is the only authoritative DOM. Rust does not own a duplicate
   DOM tree; it receives stable node IDs and synchronous callback data.
2. A Browser owns its V8 isolate. Isolate and context operations are
   thread-affine and must not be shared between unrelated sessions.
3. A document/realm generation owns its callbacks, tasks, resources, wrappers,
   styles, layout handles, and navigation state.
4. Navigation, teardown, cancellation, timeout, and shutdown must all have a
   terminal release path. Stale callbacks must fail the generation/owner check
   before touching a new realm.
5. Caches are derived state. Every cache needs an explicit key, owner,
   generation/font dependency, bound, and invalidation rule.
6. A protocol handle is generation-scoped. It must never silently resolve to a
   node or realm from a replaced document.

## 5. Main website execution pipeline

The normal execution path is:

```text
CLI / CDP / MCP request
  -> App.init
  -> Browser.init (V8 environment, snapshot, process services)
  -> Browser.newSession
  -> Session/Page/Frame creation
  -> Frame.navigate
  -> URL and network policy
  -> HttpClient/libcurl DNS, connection, TLS, request, response
  -> response body buffering and deferred parse scheduling
  -> html5ever parser callbacks
  -> Zig DOM construction
  -> script discovery/loading and V8 compile/evaluate
  -> scheduler tasks and microtask checkpoints
  -> DOM mutations/events/observers
  -> StyleEngine invalidation and Stylo preparation as needed
  -> optional Taffy/Parley layout flush for geometry-dependent APIs
  -> DOM query, CSSOM, text extraction, semantic extraction, or serialization
  -> lifecycle wait and deterministic teardown
```

Relevant implementation anchors:

| Stage | Primary source | Key symbols/areas |
|---|---|---|
| Process startup | `src/runtime/App.zig` | `App.init`, storage/network/resource services |
| CLI entry | `src/adapters/cli/main.zig`, `src/koko.zig` | command parsing and fetch orchestration |
| Browser/session | `src/core/browser/Browser.zig`, `Session.zig`, `Page.zig` | isolate, session, page ownership |
| Navigation | `src/core/browser/Frame.zig`, `URL.zig` | `navigate`, commit/abort/teardown |
| HTTP | `src/core/browser/HttpClient.zig`, `src/runtime/network/` | request admission, curl callbacks, body delivery |
| HTML | `src/core/parser/`, `src/core/html5ever/` | deferred parse, parser callbacks, DOM creation |
| JavaScript | `src/core/js/`, `ScriptManager.zig` | V8 values, contexts, compile/eval, microtasks |
| Scheduling | `src/core/js/Scheduler.zig`, frame tick paths | tasks, timers, observers, checkpoints |
| DOM/Web APIs | `src/core/dom/`, `src/core/webapi/` | node identity, wrappers, events, CSSOM |
| Style | `src/core/browser/StyleEngine.zig`, Rust `stylo_bridge` | stylesheet and DOM invalidation |
| Layout | `src/core/browser/Frame.zig`, `src/core/layout/` | Taffy node projection, Parley measurement |
| Extraction | `src/core/browser/dump.zig`, `markdown.zig`, `semantic/` | HTML, Markdown, structured output |

### What is eager versus lazy

- Browser/V8 process initialization is eager at browser startup.
- HTTP transfers and curl easy handles are created lazily when work arrives.
- HTML parsing is deferred until the response body is owned by the document
  parse path.
- DOM construction and script execution happen during navigation and scheduled
  execution.
- `textContent`, DOM queries, and static HTML serialization do not inherently
  require layout.
- `getComputedStyle()` requires style preparation but should not require Taffy
  layout unless the queried API has geometry semantics.
- Geometry APIs such as `getBoundingClientRect`, `offsetWidth`, client/scroll
  dimensions, hit testing, and observers that depend on geometry synchronously
  flush layout.
- `innerText` can require style/visibility and line/layout-related behavior;
  do not treat it as equivalent to `textContent`.

Do not add a layout flush to a non-geometric API merely because it is
convenient. Do not remove a flush from an API whose Web Platform semantics
require current geometry.

## 6. DOM, parser, V8, and Web API boundaries

### DOM and parser

The DOM implementation in `src/core/dom/` owns node identity, parent/child
links, attributes, text, document ownership, shadow roots, wrappers, and
mutation notifications. html5ever is used for standards-oriented HTML
tokenization/tree construction, but the resulting tree is a Zig tree.

When changing a mutation:

1. update the authoritative Zig DOM;
2. emit the correct mutation/style/layout/lifecycle invalidation;
3. queue observers/events according to the scheduler contract;
4. ensure detached/replaced realms reject stale work;
5. add a deterministic fixture covering success and teardown.

### V8 and realms

`src/core/js/` converts between V8 values and Zig Web API wrappers. Realm and
context lifetime is tied to Frame/document generations. JavaScript callbacks,
Promise reactions, timers, workers, MessagePorts, MutationObservers, and
network completions must check their owning realm before dispatch.

Do not solve reentrancy or lifecycle bugs with sleeps, retries, or delayed
cleanup. Fix task ownership and generation checks at the scheduler/resource
owner.

## 7. CSS and layout architecture

```text
Zig DOM + CSSOM mutation
        |
        v
StyleEngine.zig
  DOM generation + stylesheet generation
  Stylo C ABI and stable node IDs
        |
        v
Rust layout static library: src/core/layout/
  Stylo: parsing, selector matching, cascade, inheritance, computed values
  Taffy: layout tree and geometry computation
  Parley: text shaping/measurement adapter
        |
        v
Zig Frame geometry snapshots and Web API results
```

### Stylo ownership and invalidation

`StyleEngine.zig` owns the per-frame bridge handle and generation bookkeeping.
The Rust Stylo bridge owns parsed stylesheet and stylist state, but it does not
own the DOM.

Two generations must remain conceptually separate:

- DOM generation: node/attribute/text/tree/document changes.
- Stylesheet generation: stylesheet source/order/scope, CSSOM rule mutation,
  adopted stylesheet, media/environment, or shadow-scope changes.

Ordinary DOM mutations must preserve parsed stylesheet and StylistStore state.
Actual stylesheet changes may rebuild or replace stylesheet state. Restyle and
selector invalidation must still account for inheritance, sibling/structural
selectors, `:has()`, pseudo-classes, shadow scopes, adopted stylesheets, and
fragment target state.

Primary sources:

- `src/core/browser/StyleEngine.zig`
- `src/core/browser/style_engine/abi.zig`
- `src/core/browser/Frame.zig::invalidateStyleEngine`
- `src/core/stylo/lib.rs`, `dom_adapter.rs`, and `stylist_store.rs`
- `src/core/layout/build.rs` generates namespaced bridge modules under Cargo's
  `OUT_DIR`; they are not checked-in source files.

### Taffy and Parley ownership

`src/core/layout/lib.rs` is the single Rust static library linked by Koko. It
owns Taffy nodes, typed layout contexts, Parley font/text state, and bounded
measurement caches. Zig owns stable DOM-to-layout identity and calls the C ABI
in `src/core/layout/layout.h` through `LayoutEngine.zig`.

Current layout synchronization behavior:

- Taffy node handles are retained across flushes where possible.
- Style, text, text-style, and child-list setters skip equivalent values.
- Before projecting an element's CSS properties, Zig asks Stylo whether that
  node's computed-style cache was invalidated. Clean nodes skip repeated
  property serialization and keep their retained Taffy style. The query is
  conservative: a bridge failure or a missing cache entry falls back to the
  existing projection path.
- Zig also retains an exact, frame-arena-owned snapshot of each Taffy
  node's child handles. An unchanged child list therefore skips the
  `setChildren` FFI call; changed, inserted, removed, and reparented nodes
  take the normal update path. These snapshots are discarded with document
  lifecycle state and are not a second DOM tree.
- Layout flush still traverses the live DOM, synchronizes child lists, and
  computes/snapshots the layout tree broadly. This is a projection-level
  incremental optimization, not yet dependency-aware incremental geometry.
- Computed style projection is still largely string-based across the Zig/Rust
  boundary. CSSOM serialization must remain string-compatible even if a future
  typed layout batch ABI is added.
- Parley measurement cache keys include text/style/layout inputs, but font
  discovery/loading generation must remain part of future invalidation work.

Never add a second permanent CSS/layout engine. Keep any legacy path only for
validated differential testing, then remove it after the replacement passes
correctness gates.

### Diagnostic metrics

`window.__kokoStyleEngine` is a nonstandard diagnostic surface. It exposes:

- Stylo: stylesheet rebuilds/parses/bytes, DOM invalidations, restyled nodes,
  computed cache hit/miss, FFI calls, copied bytes.
- Layout: computations, style/text/children updates and skips, Parley cache
  hit/miss/eviction counters.
- The Stylo cache gate is visible through computed-style cache hit/miss,
  restyled-node, FFI-call, stylesheet rebuild, and stylesheet parse counters.
  There is intentionally no claim that these counters represent incremental
  Taffy geometry until the full-DOM layout traversal is removed.

The diagnostic object is for benchmarks and debugging, not Web Platform
compatibility. Do not use it as a production behavior dependency.

## 8. Network, storage, profiles, and resources

- `src/runtime/network/` and `src/core/browser/HttpClient.zig` own transfer
  scheduling, curl handles, HTTP policy, cache, redirects, headers, body
  ownership, and cancellation.
- `src/runtime/storage/` owns SQLite/profile persistence and storage state.
- `src/runtime/profile/` owns persistent profile bundles, cookies, local state,
  fingerprint inputs, and policy configuration.
- `ResourceController.zig` owns process-level admission and RSS/VMS/resource
  policy. It must not silently alter browser semantics to improve a benchmark.
- `ArenaPool.zig` and frame/call arenas must have one owner and a terminal
  release/reset path.

Network and profile behavior must remain declarative and site-independent.
Never branch on hostname, product name, framework, CSS class, DOM ID, or page
markup shape.

## 9. Protocols and external APIs

### CDP

CDP lives under `src/protocols/cdp/`. `CDP.zig` coordinates transport,
connections, targets, sessions, and domain dispatch. Domain implementations
should be faithful projections of the engine.

Policy: freeze CDP feature expansion unless a CDP defect directly blocks core
testing or exposes a confirmed core lifecycle failure. Do not move browser
semantics into CDP just to raise a protocol benchmark score.

### MCP

MCP lives under `src/protocols/mcp/`. Tools for navigation, evaluation,
extraction, semantic trees, forms, and actions must delegate to core browser
behavior. MCP handles are generation-scoped and must not outlive their owning
page/document.

### CLI and SDK

`src/adapters/cli/main.zig` exposes fetch/server/MCP/profile commands. The
TypeScript SDK is a separate repository and communicates through CDP; do not
couple core internals to SDK implementation details.

## 10. Testing and benchmark workflow

### Standard commands

```bash
# Normal build
zig build

# ReleaseFast production-like build
zig build -Doptimize=ReleaseFast

# Full Zig tests
zig build test -Doptimize=ReleaseFast

# Rust layout tests
cargo test --manifest-path src/core/layout/Cargo.toml

# Deterministic benchmark
zig build benchmark -Doptimize=ReleaseFast -- \
  --suite startup,navigation,session-lifecycle,dom-js \
  --baseline koko-cdp --warmup 5 --iterations 30
```

Use the exact same binary/profile/workload/resource policy for before/after
comparisons. Record raw JSONL and the generated Markdown report. A one-sample
quick run is for smoke testing, not for claiming a performance regression or
improvement.

### Test priority

1. Focused unit tests for the changed owner.
2. Deterministic local HTML/browser regression fixture.
3. Rust layout tests when Stylo/Taffy/Parley is involved.
4. Full `zig build test`.
5. Relevant WPT and Chromium differential tests with matched viewport,
   lifecycle, and wait conditions.
6. Real websites only as integration evidence, never as the sole regression
   test.

Current local evidence at the last architecture verification:

- Rust layout crate: 23/23 tests passed.
- Full ReleaseFast suite: 796/835 passed, 39 failed, 122 skipped.
- Remaining failures are concentrated in iframe/document lifecycle,
  scheduler/microtask ordering, Worker/PromiseRejection, CSSStyleSheet, ICE,
  and some CDP/MCP cases. Treat these as backlog evidence, not as permission
  to weaken assertions.

WPT availability and external runner configuration must be checked before
claiming WPT results. Do not report a suite as passed when it was unavailable.

## 11. Known bottlenecks and safe priorities

### Highest-value architectural work

1. Make layout synchronization dependency-aware: stable DOM/layout mapping,
   dirty style/structure/text/viewport tracking, affected-ancestor/sibling
   propagation, and safe node removal/reparenting.
2. Reduce the remaining Stylo-to-Taffy string serialization and per-property
   FFI calls with a batched typed projection that preserves CSS unit and
   inheritance semantics. The current node-level cache gate is an interim
   reduction, not the typed projection itself.
3. Add deterministic mutation-heavy layout benchmarks that read diagnostic
   metrics and measure full versus incremental flush cost.
4. Add font-loading/discovery generation to Parley cache invalidation and use a
   bounded eviction policy that does not invalidate unrelated entries.
5. Fix lifecycle/scheduler failures in the owning Frame/realm/task component;
   do not patch them in CDP or exporters.

### Work that is already separated

- Ordinary DOM invalidation does not imply stylesheet snapshot reconstruction.
- CSSOM/stylesheet/adopted-sheet changes use stylesheet invalidation paths.
- CSSOM reads and geometry/layout preparation are distinct paths.
- Taffy and Parley are not production layout substitutes for Zig DOM ownership.

## 12. Change protocol for future agents

Before editing:

1. Read this file and `AGENTS.md`.
2. Use codebase-memory to locate the symbol, callers, call path, and ownership
   boundary. If the index is stale, read the source and re-index before making
   broad claims.
3. Inspect the implementation, callers, terminal cleanup paths, related tests,
   and architecture/bug notes.
4. State the broken invariant and reproduce it with a deterministic fixture.

While editing:

1. Assign one owner to each subsystem and avoid overlapping architectural
   rewrites.
2. Keep C ABI changes narrow, explicit, versioned, and batch-oriented.
3. Preserve one authoritative DOM and one production implementation of each
   responsibility.
4. Coalesce invalidations, but never remove required inheritance, selector,
   geometry, lifecycle, or teardown behavior.
5. Do not add site-specific logic, fake values, no-op APIs, sleeps, retries, or
   benchmark-only branches.

After editing:

1. Run formatting and focused tests.
2. Build once in the intended profile, then run the selected full validation
   batch against that binary.
3. Compare actual pass/fail counts and benchmark distributions, not anecdotes.
4. Record changed files, removed/retained implementations, limitations,
   performance counters, and remaining failures.
5. Update this document when the architectural truth changes.

## 13. Quick routing table

| Task | Start here | Do not start in |
|---|---|---|
| Navigation/teardown | `Frame.zig`, `Page.zig`, `Session.zig`, scheduler | CDP exporter |
| HTML parsing/DOM | `parser/`, `html5ever/`, `dom/` | Markdown/HTML dump |
| JavaScript/Promise/timer | `src/core/js/`, Frame realm lifecycle | MCP/CDP wrappers |
| CSS selector/cascade | `StyleEngine.zig`, Stylo bridge, CSSOM | Taffy layout |
| Layout/geometry | `Frame.flushLayout`, `LayoutEngine.zig`, Rust `lib.rs` | Synthetic geometry helpers |
| Text shaping | Rust `parley_adapter.rs`, layout measurement path | DOM text serializer |
| CSSOM | `src/core/webapi/css/`, StyleEngine invalidation | Protocol response formatter |
| IndexedDB/storage | `src/core/webapi/idb.zig`, runtime storage | CDP Storage domain |
| CDP parity | `src/protocols/cdp/domains/` only after core check | Core DOM implementation |
| Benchmark quality | `bench/runner.mjs`, `bench/suites/`, `bench/SPEC.md` | Ad hoc real-site timing |

## Modular Web Engine migration (phase 1)

Keep one repository and one binary. The canonical Web API context registry is
`src/core/js/ApiRegistry.zig`; existing bridge exports are compatibility aliases.
Preserve registration order, V8 class IDs, realm exposure and snapshot contracts.
The registry extraction is not a new engine package and does not change DOM
ownership. Next: audit dependencies, repair the incomplete public facade,
extract realm-owned host interfaces from Frame, and generate typed bindings
for a small product-selected WebIDL allowlist. No new no-op APIs, second DOM,
IPC or repository extraction before standalone engine build/tests are proven.

## Modular Web Engine migration (phases 2 and 3, initial cuts)

`src/core/browser/RealmState.zig` owns pure realm identity, stale-task and
entry policy. The old lifecycle kernel re-exports those types and retains
trace hooks. Frame still owns document lifetime, scheduler cancellation and
teardown; no second state store was introduced. Session consumes the engine's
`EmulationState.zig`; the CDP path re-exports the identical types.

`koko.Embedder` exposes a borrowed, synchronous session facade:
`Runtime.init(session)`, `newPage()`, `currentPage()`, and Page methods
`goto`, `wait`, `content`, `evalString`, `close`. The host must initialize
and own App/Browser/Notification/Session, service the network, retain Session
for all handles, and call on the owning V8 thread outside callbacks. Never
reuse a handle after closing or replacing its Session. Page handles resolve
the current root by ID instead of retaining a Frame pointer across navigation.
Wait outcomes are explicit; synchronous JS returns an owned string and does
not await promises. No new browser/realm/network owner is created.

The former nonfunctional public wrappers have been replaced; their signatures
are intentionally not preserved. Existing internal root Browser, Session,
Frame, CLI/CDP/MCP exports stay unchanged. This is a first embedder contract,
not a stable ABI or independently buildable package. Native contract test:
`TEST_FILTER="Engine embedder" node scripts/build-with-v8.mjs test`.
Continue extracting ownership and host service contracts only after native
build, lifecycle tests and benchmark gates pass.

## Modular Web Engine migration (phase 4, reflection pilot)

The WebIDL parser and metadata generator remain the inventory layer.
`compatibility/bindings/generate.mjs` adds deterministic production binding
generation from a reviewed policy in `compatibility/bindings/policy.json`.
The initial seven declarations in Anchor and Link preserve the exact native
reflection accessors and declaration order, within generated comment regions.
No new Web API is exposed and no registration or snapshot order changes.

- `npm run bindings:check`: offline drift check against policy and WebRef pin.
- `npm run bindings:verify`: require clean locked WebRef and validate each
  allowlisted attribute against resolved Window WebIDL, then check drift.
- `npm run bindings:generate`: same locked validation, then update only
  the approved generated regions. Run coverage:init first if needed.
- `npm run compatibility:test`: generator and existing scanner tests.

CI and local CI run the offline check. It does not prove WebIDL behavior.
Only plain writable non-null DOMString reflection is supported in v1.
Special conversion, overloads, constructors, unions, custom setters,
security-sensitive behavior and other APIs require explicit implementation and
review. The generator reuses AttributeReflection and the existing bridge;
it does not implement CEReactions, change native semantics or replace V8.
The native build, reflection regressions and runtime descriptors remain
separate acceptance gates. Add a reviewed policy group only after examining
the owner type, native semantics and tests. Never generate stubs or change
unrelated source. The long-term goal is a typed generator for selected APIs,
not full WebIDL coverage.

## Modular Web Engine migration (phase 5, first physical boundaries)

Canonical sources:
- `src/core/platform/RealmState.zig`, `EmulationState.zig`: leaf policies
  and host configuration; the existing profile type import is permitted.
- `src/core/modules/net/DataUrl.zig`, `ReferrerPolicy.zig`: resource
  algorithms; reuse the same URL implementation.
- `src/core/bindings/ApiRegistry.zig`: unchanged registration order and
  implementation imports, moved from js. Legacy paths are forwarding exports,
  not duplicate types or implementations.
- DOM/HTML/CSS/events/layout remain in their current core paths; V8 bridge
  implementation remains in js until native snapshot and lifecycle checks pass.

`compatibility/inventory/engine-layers.json` assigns each canonical registry
source to core or a module family. This is ownership policy, not a claim
that all implementations are physically separated. Architecture audit reports
all distinct registered source paths and rejects unclassified/ambiguous sources.
The gate checks platform leaf dependencies and prevents new module code from
importing the registry/public facade. Existing dependencies remain visible.
No feature flags, extra binary, or changes to JS exposure are introduced.

Do not bulk-move JsApi types: their qualified Zig names may participate in
bridge lookup and snapshots. Move one implementation family only with native
build, exposure, behavioral and performance evidence. The engine is not yet
independently buildable.

## Modular Web Engine migration (phase 6, Zig embedder build)

`src/engine.zig` is the narrow Zig module root. It does not export CLI,
CDP or MCP entry points. Configure `-Dengine-only=true` to expose the
`koko_engine` module instead of the legacy umbrella and skip creation of
normal CLI/snapshot/test targets. The module reuses the same dependency
link functions and pinned native libraries, rather than introducing a
second native dependency graph. The full runtime also exposes `koko.Engine`.

`npm run engine:build` links and installs `koko-engine-smoke`, a separate
consumer of the module. `npm run engine:smoke` builds and runs that consumer
against an ephemeral loopback HTTP fixture in a fresh temporary profile.
It checks HTTP delivery, inline JS, live DOM, navigation and stale-page
rejection. A 60-second process timeout bounds the smoke test. The host
owns App/Config/Notification/Browser/Session; Browser/V8 creation, use and
destruction happen on the same worker before stopping and joining Network.
The test does not launch the CLI or a protocol server. CI and full local CI
include this target. Direct source-build equivalents:
`zig build engine-build -Dengine-only=true` and
`zig build engine-smoke -Dengine-only=true`.

### P0 Web Engine skeleton and WebRef ownership

The P0 structural surface is now represented by the pinned WebRef descriptor
in `src/core/webapi/generated_manifest.json`. `catalog.zig` remains the only
ordered handwritten runtime catalog; generated WebRef stubs are co-located
under `modules/<spec>/generated/`, with context aggregates under
`src/core/webapi/generated/`. The descriptor retains
all definitions and members, including dictionaries, enums, typedefs,
callbacks, mixins, partial declarations, overload signatures, exposure
contexts, source locations and dependencies. `status.zig` defines the shared
implementation vocabulary, while `status_report.json` keeps structural
completeness separate from functional verification.

The extraction seam is `src/engine/contracts.zig` and
`src/engine/v8_adapter_contracts.zig`. They define opaque contracts
for runtime contexts, document/DOM lifecycle, object identity and ownership,
JavaScript adapter operations, binding registration, task/microtask and Promise
delivery, network, storage, workers, and rendering/layout. These contracts do
not import V8 or protocol/application code; existing runtime adapters remain
the implementations until the P1 extraction is proven.

This is an independent embedder build configuration, not a stable C ABI
or dependency-free static archive. Internal browser/runtime services and
native dependencies remain required. Protocol-related types and test-only
imports elsewhere must be audited separately; no claim of complete
transitive isolation is made until native link and execution pass.

### Phase 6 regression: Frame identity

The independent smoke test exposed a legacy reset of the session's frame ID
allocator in active-page teardown. Preserve the allocator high-water mark
for the lifetime of the Session, including synthetic and HTTP root
navigation. Navigation keeps its existing root ID; creating a new root
allocates a new ID. Do not reset the allocator on Page teardown. Old embedder
handles must fail rather than address a replacement page. The IDs remain
u32, with the existing wraparound behavior; handles are still scoped to a
live Session and must not be used after replacing that Session. The native
contract test and independent smoke check allocator continuity and stale
content/close calls.

## Runtime compatibility evidence (post architecture v1)

Source coverage remains unchanged: an own WebIDL member that exists on a
Koko subclass is still missing from the expected owner in the static report.
Known HTMLDocument placement candidates carry explicit evidence and a
VERIFY_RUNTIME_PLACEMENT action. Do not reimplement those members blindly.

`npm run coverage:runtime -- --profile spa-core --chrome-bin PATH` now captures
both engines on a deterministic loopback HTTP fixture, in fresh profiles.
The runtime report retains global metrics and adds member-level descriptors
(static/prototype and live Document/Window lookup), per-entry comparison,
source-missing/runtime-present findings, and seven explicit Document fixture
behavior checks. Full evidence is in `members.json`; the unchanged source
baseline is in `source/report.json`. Unsupported, unknown, reference-absent,
descriptor difference and observed missing states remain separate. An
overload shares descriptor evidence, not a verified signature. The fixture
does not exercise setters, all receiver types, secure-context variants,
workers or asynchronous APIs. Passing a case is not full WebIDL conformance.
CDP adapter startup or incomplete collection fails rather than inventing
missing APIs. Compare only reports with equivalent fixture and binary/profile
provenance.

### SPA P0 batch 1

The first P0 batch adds Script integrity/crossOrigin/blocking/supports, Link
integrity/blocking/disabled, DOMTokenList.supports, HTMLElement.spellcheck
and ShadowRoot.onslotchange. Blocking uses a realm-owned live token list;
integrity is content-attribute reflection only, not SRI validation.
crossOrigin reflects nullable enumerated state but is not evidence of
complete CORS fetch enforcement. Link.disabled updates existing sheets and
prevents initial load while disabled; async resource transitions still
require dedicated integration tests. ShadowRoot handler uses the existing
realm event-target map and dispatch path. Spellcheck exposes an inherited
hint, not a spellchecking UI. Supported-token policy deliberately does not
claim unimplemented sandbox or link processing behavior. Explicit WebIDL
length overrides cover fifteen variadic DOM operations without changing
their argument conversion.

Run the regression fixture with:
`TEST_FILTER="SPA P0 resource bindings" node scripts/build-with-v8.mjs test`.
Do not infer runtime coverage or full conformance from these source edits.

Remaining P0 work: namespace-aware Attr/NamedNodeMap storage, document-child
pre-insertion/replacement validity for DocumentType, ShadowRoot focus
delegation/manual slot assignment/live scoped stylesheet list, and
HTMLElement.outerText. These are not safe to represent as constant-return
or alias bindings. Keep them missing until implemented and tested.

### SPA P1 batch 1: form associations and resource reflection

Input.list resolves the first exact ID in the input's own DOM tree and
returns a datalist only for applicable input types. Width/height use the
existing layout geometry for rendered image inputs with a nonnegative
attribute fallback. Legacy image and iframe URL attributes share a
document-relative reflector, preserving the assigned content attribute.
Image x/y are document-relative coordinates from the existing layout
engine. IFrame.getSVGDocument reuses the contentDocument origin/readiness
guard and checks the SVG root; it never returns an HTML document or exposes
a cross-origin child. IFrame allow/allowFullscreen are content-attribute
reflection only, not implementation or enforcement of permissions policy.

Run the regression fixture with
`TEST_FILTER="SPA P1 form and resource bindings" node scripts/build-with-v8.mjs test`.
This first batch does not implement user-activation pickers, input range
editing/UTF-16 selection, date conversion, popover/command activation,
image decoding, credentialless/CSP policy, or event/observer lifetime
changes. Do not claim behavioral conformance from presence.

### SPA P2: stream and composed selection

Blob.textStream uses the existing TextDecoder/encoding backend and a fresh
ReadableStream with copied, string-valued output. It buffers a single decoded
chunk, like the existing in-memory Blob.stream; it is not incremental I/O.
Selection.getComposedRanges takes an independent StaticRange snapshot and
re-scopes unlisted shadow-root boundaries to host positions. It inherits the
current single-range selection model, rather than adding cross-tree selection.
Run `TEST_FILTER="SPA P2 stream and selection" node scripts/build-with-v8.mjs test`.

### SPA P2: WebCrypto key derivation

Wire the previously disconnected KDF module to CryptoKey and the WebCrypto
algorithm dictionaries. PBKDF2 and HKDF use the pinned BoringSSL functions,
and X25519 checks key type before accessing EVP_PKEY and frees its temporary
context. DeriveBits and deriveKey use distinct key usage checks. Derived
AES-GCM/HMAC keys reuse the validated raw import paths. Raw KDF keys must
be non-extractable. Unsupported key imports/exports reject instead of
returning random or empty placeholder keys. Synchronous derivation has a
1 MiB output cap and a PBKDF2 one-million-HMAC-operation budget. This is
a deliberate resource limit, not a claim of complete WebCrypto compliance.

Regression: `TEST_FILTER="SPA P2 key derivation" node scripts/build-with-v8.mjs test`.
Includes PBKDF2 and RFC 5869 known-answer cases, AES/HMAC round trips and
wrong-usage/nonextractability rejection. Native execution is required.

### SPA P2: raw authenticated key wrapping

SubtleCrypto.wrapKey/unwrapKey reuse the AES-GCM encryption primitive and
raw key import validation. Check wrapKey/unwrapKey usages independently
from encrypt/decrypt. Only extractable raw AES-GCM/HMAC keys may be wrapped;
unsupported formats reject. Decrypt/authenticate before constructing an
unwrapped key. The shared AES-GCM path validates C integer bounds and
permitted authentication tag lengths. The key-derivation fixture also
tests raw wrapping, tampering, and usage separation. AES-KW, JWK/SPKI/PKCS8
wrapping and newer encapsulation algorithms remain out of scope.
