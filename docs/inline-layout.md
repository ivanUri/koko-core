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
