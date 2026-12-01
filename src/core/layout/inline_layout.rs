//! Bounded line-box assembly for premeasured, in-flow inline fragments.
//!
//! The caller owns CSS box construction, whitespace processing, Unicode
//! line-break opportunities, and text shaping (Parley). This module does not
//! traverse the DOM, measure glyphs, project viewport coordinates, or dispatch
//! input. Its output is in logical content-box coordinates.
//!
//! This initial implementation covers horizontal LTR flow, indivisible
//! fragments, baseline/top/bottom alignment, and soft/forced line breaks.
//! It is not a complete CSS inline formatting context: bidi reordering,
//! floats, inline fragmentation, negative advances, and vertical writing
//! modes require separate integration.

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum BreakBefore {
    Prohibited,
    Allowed,
    Forced,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum VerticalAlign {
    Baseline,
    Top,
    Bottom,
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Metrics {
    pub ascent: f64,
    pub descent: f64,
}

impl Metrics {
    fn valid(self) -> bool {
        self.ascent.is_finite()
            && self.descent.is_finite()
            && self.ascent >= 0.0
            && self.descent >= 0.0
            && (self.ascent + self.descent).is_finite()
    }

    fn height(self) -> f64 {
        self.ascent + self.descent
    }
}

/// Each item's advance and metrics describe its outer inline fragment.
/// Text metrics and legal break opportunities must be provided by the
/// caller, rather than inferred from DOM node names or character counts.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Item {
    pub advance: f64,
    pub metrics: Metrics,
    pub align: VerticalAlign,
    pub break_before: BreakBefore,
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Fragment {
    pub item_index: usize,
    pub inline_start: f64,
    pub block_start: f64,
    pub inline_size: f64,
    pub block_size: f64,
}

#[derive(Clone, Debug, PartialEq)]
pub struct LineBox {
    pub block_start: f64,
    pub block_size: f64,
    pub baseline: f64,
    pub inline_size: f64,
    pub fragments: Vec<Fragment>,
}

#[derive(Clone, Debug, Default, PartialEq)]
pub struct InlineLayout {
    pub lines: Vec<LineBox>,
    pub block_size: f64,
    pub max_inline_size: f64,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum LayoutError {
    InvalidMetric,
    Overflow,
}

fn checked(value: f64) -> Result<f64, LayoutError> {
    if value.is_finite() {
        Ok(value)
    } else {
        Err(LayoutError::Overflow)
    }
}

/// Assemble lines from already shaped/sized fragments. Consecutive items
/// without a legal break form one group. An oversized group overflows intact
/// instead of being split or producing an empty line.
pub fn layout(
    available_inline_size: f64,
    strut: Metrics,
    items: &[Item],
) -> Result<InlineLayout, LayoutError> {
    if !available_inline_size.is_finite() || available_inline_size < 0.0 || !strut.valid() {
        return Err(LayoutError::InvalidMetric);
    }
    for item in items {
        if !item.advance.is_finite() || item.advance < 0.0 || !item.metrics.valid() {
            return Err(LayoutError::InvalidMetric);
        }
    }

    let mut result = InlineLayout::default();
    let mut start = 0usize;
    let mut cursor = 0usize;
    let mut width = 0.0;
    while cursor < items.len() {
        let group_start = cursor;
        let mut group_width = items[cursor].advance;
        cursor += 1;
        while cursor < items.len() && items[cursor].break_before == BreakBefore::Prohibited {
            group_width = checked(group_width + items[cursor].advance)?;
            cursor += 1;
        }
        let forced = items[group_start].break_before == BreakBefore::Forced;
        let next_width = checked(width + group_width)?;
        if group_start > start && (forced || next_width > available_inline_size) {
            push_line(&mut result, strut, &items[start..group_start], start, width)?;
            start = group_start;
            width = group_width;
        } else {
            width = next_width;
        }
    }
    if start < items.len() {
        push_line(&mut result, strut, &items[start..], start, width)?;
    }
    Ok(result)
}

fn push_line(
    result: &mut InlineLayout,
    strut: Metrics,
    items: &[Item],
    first_index: usize,
    width: f64,
) -> Result<(), LayoutError> {
    let mut ascent = strut.ascent;
    let mut descent = strut.descent;
    let mut top_height: f64 = 0.0;
    let mut bottom_height: f64 = 0.0;
    for item in items {
        match item.align {
            VerticalAlign::Baseline => {
                ascent = ascent.max(item.metrics.ascent);
                descent = descent.max(item.metrics.descent);
            }
            VerticalAlign::Top => top_height = top_height.max(item.metrics.height()),
            VerticalAlign::Bottom => bottom_height = bottom_height.max(item.metrics.height()),
        }
    }

    // Preserve the baseline-aligned extents; top/bottom fragments may enlarge
    // the line but cannot move its respective top/bottom edge outside it.
    let baseline_height = checked(ascent + descent)?;
    let height = baseline_height.max(top_height).max(bottom_height);
    if bottom_height > baseline_height && bottom_height >= top_height {
        ascent = checked(ascent + (height - baseline_height))?;
    }
    let block_start = result.block_size;
    let baseline = checked(block_start + ascent)?;
    let next_block_start = checked(block_start + height)?;
    let mut x = 0.0;
    let mut fragments = Vec::with_capacity(items.len());
    for (offset, item) in items.iter().enumerate() {
        let item_height = item.metrics.height();
        let y = match item.align {
            VerticalAlign::Baseline => baseline - item.metrics.ascent,
            VerticalAlign::Top => block_start,
            VerticalAlign::Bottom => next_block_start - item_height,
        };
        fragments.push(Fragment {
            item_index: first_index + offset,
            inline_start: x,
            block_start: y,
            inline_size: item.advance,
            block_size: item_height,
        });
        x = checked(x + item.advance)?;
    }
    result.lines.push(LineBox {
        block_start,
        block_size: height,
        baseline,
        inline_size: width,
        fragments,
    });
    result.block_size = next_block_start;
    result.max_inline_size = result.max_inline_size.max(width);
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    fn item(advance: f64, ascent: f64, descent: f64, align: VerticalAlign, break_before: BreakBefore) -> Item {
        Item { advance, metrics: Metrics { ascent, descent }, align, break_before }
    }

    const STRUT: Metrics = Metrics { ascent: 14.0, descent: 6.0 };

    #[test]
    fn fragments_share_a_line_and_respect_strut() {
        let items = [
            item(35.0, 8.0, 4.0, VerticalAlign::Top, BreakBefore::Allowed),
            item(24.0, 10.0, 5.0, VerticalAlign::Top, BreakBefore::Allowed),
        ];
        let result = layout(100.0, STRUT, &items).unwrap();
        assert_eq!(result.lines.len(), 1);
        assert_eq!(result.block_size, 20.0);
        assert_eq!(result.lines[0].fragments[1].inline_start, 35.0);
        assert_eq!(result.lines[0].fragments[1].block_start, 0.0);
    }

    #[test]
    fn wraps_only_at_legal_opportunities() {
        let items = [
            item(40.0, 10.0, 2.0, VerticalAlign::Baseline, BreakBefore::Allowed),
            item(35.0, 10.0, 2.0, VerticalAlign::Baseline, BreakBefore::Allowed),
            item(30.0, 10.0, 2.0, VerticalAlign::Baseline, BreakBefore::Prohibited),
        ];
        let result = layout(60.0, STRUT, &items).unwrap();
        assert_eq!(result.lines.len(), 2);
        assert_eq!(result.lines[1].inline_size, 65.0);
        assert_eq!(result.lines[1].fragments[0].item_index, 1);
        assert_eq!(result.lines[1].fragments[1].inline_start, 35.0);
        assert_eq!(result.block_size, 40.0);
    }

    #[test]
    fn baseline_and_bottom_alignment() {
        let items = [
            item(20.0, 10.0, 3.0, VerticalAlign::Baseline, BreakBefore::Allowed),
            item(30.0, 8.0, 22.0, VerticalAlign::Bottom, BreakBefore::Allowed),
        ];
        let result = layout(100.0, STRUT, &items).unwrap();
        let line = &result.lines[0];
        assert_eq!(line.block_size, 30.0);
        assert_eq!(line.baseline, 24.0);
        assert_eq!(line.fragments[0].block_start, 14.0);
        assert_eq!(line.fragments[1].block_start, 0.0);
    }

    #[test]
    fn forced_break_and_empty_input() {
        let items = [
            item(5.0, 2.0, 1.0, VerticalAlign::Baseline, BreakBefore::Allowed),
            item(6.0, 2.0, 1.0, VerticalAlign::Baseline, BreakBefore::Forced),
        ];
        assert_eq!(layout(100.0, STRUT, &items).unwrap().lines.len(), 2);
        assert_eq!(layout(100.0, STRUT, &[]).unwrap(), InlineLayout::default());
    }

    #[test]
    fn invalid_and_overflowing_metrics_fail() {
        let invalid = [item(f64::NAN, 2.0, 1.0, VerticalAlign::Baseline, BreakBefore::Allowed)];
        assert_eq!(layout(100.0, STRUT, &invalid), Err(LayoutError::InvalidMetric));
        let overflow = [
            item(f64::MAX, 2.0, 1.0, VerticalAlign::Baseline, BreakBefore::Allowed),
            item(f64::MAX, 2.0, 1.0, VerticalAlign::Baseline, BreakBefore::Prohibited),
        ];
        assert_eq!(layout(100.0, STRUT, &overflow), Err(LayoutError::Overflow));
    }
}
