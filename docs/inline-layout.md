# Inline layout: phase 1

The CSS layout differential suite on 2026-12-01 confirmed that the
existing block, flex, grid and resolved-size cases passed (9 of 10).
The inline-flow case remained a mismatch. Taffy's existing tree does
not currently construct a complete CSS inline formatting context.

## Implemented boundary

`src/core/layout/inline_layout.rs` is a standalone Rust line-box
assembler. Its input is premeasured, in-flow fragments, a parent line
strut and legal break opportunities. It emits line boxes and logical
fragment positions. It supports horizontal LTR, soft/forced breaks,
baseline/top/bottom alignment and overflow of unbreakable groups. It
rejects non-finite or invalid measurements.

It does not perform CSS cascade, DOM traversal, glyph shaping, Unicode
line breaking, viewport transformation or any input actions. No
existing DOM geometry path is switched to it in this phase.

## Verification

Run the standalone unit tests without rebuilding the full engine:

```sh
rustc --edition=2021 --test src/core/layout/inline_layout.rs -o /tmp/koko-inline-layout-tests
/tmp/koko-inline-layout-tests
```

Or use the Rust crate test filter:

```sh
cargo test --manifest-path src/core/layout/Cargo.toml inline_layout::tests
```

## Remaining work

- Design anonymous inline boxes and mixed block/inline formatting,
  using actual computed style rather than a parallel DOM.
- Adapt Parley's shaped text and break opportunity output to the
  measured-fragment interface. Do not substitute estimated glyph widths.
- Model intrinsic sizing, margins, whitespace, bidi, writing modes,
  nested boxes and unsupported CSS explicitly.
- Design integration at the layout-computation boundary so line size
  contributes to normal flow, rather than rewriting rectangles after
  layout.
- Add ordinary local HTML/CSS fixtures and compare both CSSOM and
  geometry to Chromium. The current differential result is not expected
  to change until integration is complete.

This module is a foundation, not a claim of full CSS inline conformance.

## Phase 2: experimental Taffy projection

`src/core/layout/inline_projection.rs` consumes the line assembler's
premeasured fragments and creates an independent formatting subtree:
an auto-height block containing anonymous, fixed-height line boxes.
Each line contains synthetic, non-shrinking outer fragment boxes.
The line sizes participate in Taffy's normal block flow. No published
DOM rectangle is rewritten.

Run the integration tests:

```sh
cargo test --manifest-path src/core/layout/Cargo.toml inline_projection::tests
```

The tests exercise wrapping, the following block's flow position,
vertical alignment, and rejection of unrepresentable sizes without
allocating nodes. They have not yet been executed against the pinned
Taffy dependency.

The bridge is registered in the layout crate, but is not called from
the live DOM layout path. It neither accepts DOM handles nor returns
action coordinates. The remaining live-layout work requires a
formatting tree ownership model distinct from DOM handles, accurate
CSS eligibility and inherited text metrics, and invalidation across
style/tree changes. In particular, the existing style projection
does not yet model inline-block participation in mixed inline/block
formatting contexts. Do not mark the browser differential case as
fixed until an end-to-end run actually passes.

## Phase 3A: formatting plan and ownership

`formatting_tree.rs` classifies computed display/position and groups
consecutive inline children into anonymous runs for mixed block/inline
flow. The plan has explicit empty, inline, block, flex, grid, and
unsupported modes. It excludes display:none children, but does not
silently discard unknown, out-of-flow, or display:contents nodes.

The Rust layout session records candidate formatting kinds when it
receives computed style or text from Zig. Its on-demand
`formatting_plan` method reads current Taffy child order and returns a
session-local revision along with the plan. Style, topology, text and
document reset invalidations advance that revision. A candidate is
not a guarantee that the CSS mapper or a full formatting context
supports the node.

The experimental projection now owns a private list of synthetic
nodes and exposes explicit destruction on the same tree. Tests cover
repeated rebuild and removal while preserving unrelated block nodes.
The live text path also explicitly invalidates Taffy's measurement
cache when text content or text style changes; zero-length null input
is handled without constructing a null Rust slice.

```sh
cargo test --manifest-path src/core/layout/Cargo.toml formatting
cargo test --manifest-path src/core/layout/Cargo.toml inline_projection::tests
```

The new tests have not yet been run. The live browser compute path
still uses the existing Taffy projection and does not consume the
formatting plan. Anonymous inline runs are logical groupings, not yet
live DOM-associated line boxes. Parley fragment metrics, CSS
eligibility (including float, writing-mode and inline fragmentation),
and production layout snapshot integration remain separate work.
The 10-case browser differential benchmark must be rerun after
building Koko to check for regressions; this phase does not establish
a fix for the previous inline-flow mismatch.

## Phase 3B: bounded live formatting projection

The layout session now selects a separate Taffy projection for a
complete supported ordinary inline context before computing layout.
The canonical tree and DOM handles are preserved. Anonymous line and
fragment boxes are owned by the temporary projection tree; invalidation,
reset and the next compute discard it. Absolute geometry comes from
the computed tree. Local snapshots retain coordinates relative to the
original projected parent.

This first live path is deliberately narrow: an ordinary definite-width
block with auto height, horizontal LTR flow, explicit pixel line-height,
and direct empty in-flow inline-block children with definite pixel
sizes, nonnegative pixel box edges and top/bottom vertical alignment.
It does not implement general CSS inline formatting. Unknown or missing
style inputs, mixed text, baseline alignment, intrinsic sizing, floats,
and unsupported ancestry continue to use the previous path. A candidate
alone does not qualify as a supported box; a successful compute must
commit the projection.

The Zig coordinator supplies optional formatting properties from Stylo,
and checks committed inline-box status when the legacy mapper reports
unsupported. Input dispatch and selector logic are unchanged.

### Verification

```sh
cargo test --manifest-path src/core/layout/Cargo.toml --lib
node scripts/dev-build.mjs --zig=/opt/homebrew/bin/zig
node bench/suites/layout-correctness.cjs
```

The new Rust regression exercises line wrapping, normal-flow height,
local geometry, canonical child identity, width-change invalidation, and
fallback when one child becomes unsupported. These tests and the Zig
build have not been executed in the authoring environment. The browser
differential result is not verified. General mixed text and Parley
fragment/baseline integration remain open, and the extra projection
tree requires performance measurement before wider rollout.

## Read-only layout diagnostics

Use this opt-in trace with the repository's ordinary local CSS fixtures:

```sh
node scripts/dev-build.mjs --zig=/opt/homebrew/bin/zig
KOKO_LAYOUT_DIAGNOSTICS=1 node bench/suites/layout-correctness.cjs --case inline-flow --allow-mismatches --output bench-results/inline-diagnostics.json
```

The runner captures the tagged stderr lines under
`results[].koko.diagnostics` (maximum 2000 records per fixture, with
total and truncation indicators). The trace reports mapper stages,
parent/atomic candidacy, missing or unsupported property names,
context rejection, projection group counts and committed inline box
counts. It contains no DOM text, selectors, URLs, or coordinates.
The diagnostic output does not change layout eligibility, geometry,
fixture expectations or input handling. The report still compares
the original geometry and CSSOM fields; allowing mismatches only
changes the runner's mismatch exit status, not its recorded verdict.
No trace is emitted by default. Native compilation and end-to-end
execution of this diagnostic change have not yet been verified.

## Lifecycle hardening

The canonical Taffy tree is now the single authority for child order
and typed box styles. The redundant per-node copies of children and
Style have been removed. Child replacements compare against current
tree topology, including changes made through append and free.
Node deletion retains the handle until the tree operation succeeds.

A separate style confirmation flag distinguishes a successful canonical
style projection from the legacy fallback state after an unsupported
mapping. Recovery to a supported style performs a real update rather
than skipping against an earlier accepted value. The old fallback box
data has not been removed: a complete unsupported-box policy is still
needed to prevent stale geometry from influencing surrounding flow.

Regression tests:
```sh
cargo test --manifest-path src/core/layout/Cargo.toml topology_replacement_observes_append_and_free
cargo test --manifest-path src/core/layout/Cargo.toml rejected_box_style_cannot_be_counted_as_confirmed_on_recovery
cargo test --manifest-path src/core/layout/Cargo.toml serializes_writing_mode_and_vertical_align
cargo test --manifest-path src/core/layout/Cargo.toml --lib
```

The experimental full-tree inline projection remains in place. This
change reduces duplicated per-node storage, but does not eliminate the
full-tree clone or establish a performance improvement by measurement.
Formatting-plan integration, complete unsupported-style propagation,
incremental projection ownership, and expanded CSS eligibility remain
open architecture work. No new native test results are claimed.
