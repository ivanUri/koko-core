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
