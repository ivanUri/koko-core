//! Formatting-context planning over existing layout node identities.
//! A plan describes box grouping, not measured geometry. It never mutates
//! the DOM or Taffy tree. Unsupported contexts must not be treated as a
//! complete CSS formatting model.

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub enum Kind {
    #[default]
    Unknown,
    Hidden,
    Contents,
    Block,
    FlowRoot,
    Inline,
    AtomicInline,
    Flex,
    InlineFlex,
    Grid,
    InlineGrid,
    Text,
    OutOfFlow,
}

impl Kind {
    /// Classify the serialized computed display/position, not author text.
    /// This is intentionally only a candidate classification; float,
    /// writing-mode and other eligibility constraints are not covered yet.
    pub fn from_computed(display: &str, position: &str) -> Self {
        let display = display.trim();
        if display == "none" {
            return Self::Hidden;
        }
        match position.trim() {
            "absolute" | "fixed" => return Self::OutOfFlow,
            "static" | "relative" | "sticky" => {}
            _ => return Self::Unknown,
        }
        match display {
            "contents" => Self::Contents,
            "block" | "block flow" => Self::Block,
            "flow-root" | "block flow-root" => Self::FlowRoot,
            "inline" | "inline flow" => Self::Inline,
            "inline-block" | "inline flow-root" => Self::AtomicInline,
            "flex" | "block flex" => Self::Flex,
            "inline-flex" | "inline flex" => Self::InlineFlex,
            "grid" | "block grid" => Self::Grid,
            "inline-grid" | "inline grid" => Self::InlineGrid,
            _ => Self::Unknown,
        }
    }

    fn is_inline(self) -> bool {
        matches!(self, Self::Inline | Self::AtomicInline | Self::InlineFlex | Self::InlineGrid | Self::Text)
    }

    fn is_block(self) -> bool {
        matches!(self, Self::Block | Self::FlowRoot | Self::Flex | Self::Grid)
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Mode {
    Empty,
    Inline,
    Block,
    Flex,
    Grid,
    Unsupported,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Entry<N> {
    Box(N),
    /// A contiguous in-flow inline run within mixed block/inline flow.
    /// The wrapper has no DOM identity.
    AnonymousInline(Vec<N>),
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Plan<N> {
    pub mode: Mode,
    pub entries: Vec<Entry<N>>,
}

impl<N> Plan<N> {
    fn empty(mode: Mode) -> Self {
        Self { mode, entries: Vec::new() }
    }
}

/// Plan direct-child formatting in logical tree order. Mixed flows get
/// anonymous wrappers; pure inline flows do not. Out-of-flow boxes and
/// display:contents require a later, explicit ownership/static-position
/// model, so the entire plan remains unsupported rather than dropping them.
pub fn plan<N: Copy>(parent: Kind, children: &[(N, Kind)]) -> Plan<N> {
    if parent == Kind::Hidden {
        return Plan::empty(Mode::Empty);
    }
    let visible: Vec<_> = children.iter().copied()
        .filter(|(_, kind)| *kind != Kind::Hidden)
        .collect();
    if !matches!(parent, Kind::Block | Kind::FlowRoot | Kind::AtomicInline |
        Kind::Flex | Kind::InlineFlex | Kind::Grid | Kind::InlineGrid) {
        return Plan::empty(Mode::Unsupported);
    }
    if visible.is_empty() {
        return Plan::empty(Mode::Empty);
    }
    if visible.iter().any(|(_, kind)| !kind.is_inline() && !kind.is_block()) {
        return Plan::empty(Mode::Unsupported);
    }
    let mode = match parent {
        Kind::Flex | Kind::InlineFlex => Mode::Flex,
        Kind::Grid | Kind::InlineGrid => Mode::Grid,
        _ => Mode::Block,
    };
    if matches!(mode, Mode::Flex | Mode::Grid) {
        // Anonymous flex/grid text items are not implemented here.
        if visible.iter().any(|(_, kind)| *kind == Kind::Text) {
            return Plan::empty(Mode::Unsupported);
        }
        return Plan { mode, entries: visible.iter().map(|(id, _)| Entry::Box(*id)).collect() };
    }
    if visible.iter().all(|(_, kind)| kind.is_inline()) {
        return Plan { mode: Mode::Inline, entries: visible.iter().map(|(id, _)| Entry::Box(*id)).collect() };
    }
    let mut entries = Vec::new();
    let mut run = Vec::new();
    for (id, kind) in visible {
        if kind.is_inline() {
            run.push(id);
        } else {
            if !run.is_empty() {
                entries.push(Entry::AnonymousInline(std::mem::take(&mut run)));
            }
            entries.push(Entry::Box(id));
        }
    }
    if !run.is_empty() {
        entries.push(Entry::AnonymousInline(run));
    }
    Plan { mode: Mode::Block, entries }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Revision(u64);

impl Default for Revision {
    fn default() -> Self { Self(1) }
}

impl Revision {
    pub fn invalidate(&mut self) {
        self.0 = self.0.wrapping_add(1).max(1);
    }
    pub fn current(self) -> u64 { self.0 }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn classifies_display_and_position() {
        assert_eq!(Kind::from_computed("inline-block", "static"), Kind::AtomicInline);
        assert_eq!(Kind::from_computed("inline flow-root", "relative"), Kind::AtomicInline);
        assert_eq!(Kind::from_computed("inline-flex", "static"), Kind::InlineFlex);
        assert_eq!(Kind::from_computed("none", "absolute"), Kind::Hidden);
        assert_eq!(Kind::from_computed("block", "absolute"), Kind::OutOfFlow);
        assert_eq!(Kind::from_computed("table", "static"), Kind::Unknown);
    }

    #[test]
    fn mixed_children_create_anonymous_inline_runs() {
        let p = plan(Kind::Block, &[
            (1, Kind::Text), (2, Kind::AtomicInline), (3, Kind::Hidden),
            (4, Kind::Block), (5, Kind::Inline), (6, Kind::Text),
        ]);
        assert_eq!(p.mode, Mode::Block);
        assert_eq!(p.entries, vec![
            Entry::AnonymousInline(vec![1, 2]), Entry::Box(4),
            Entry::AnonymousInline(vec![5, 6]),
        ]);
    }

    #[test]
    fn pure_inline_and_flex_contexts_remain_distinct() {
        let children = [(1, Kind::AtomicInline), (2, Kind::InlineGrid)];
        assert_eq!(plan(Kind::Block, &children).mode, Mode::Inline);
        let flex = plan(Kind::Flex, &children);
        assert_eq!(flex.mode, Mode::Flex);
        assert_eq!(flex.entries, vec![Entry::Box(1), Entry::Box(2)]);
    }

    #[test]
    fn unsupported_context_is_not_a_partial_plan() {
        for kind in [Kind::Contents, Kind::OutOfFlow, Kind::Unknown] {
            let p = plan(Kind::Block, &[(1, Kind::Text), (2, kind)]);
            assert_eq!(p.mode, Mode::Unsupported);
            assert!(p.entries.is_empty());
        }
        assert_eq!(plan(Kind::Grid, &[(1, Kind::Text)]).mode, Mode::Unsupported);
    }

    #[test]
    fn mutation_invalidates_revision() {
        let mut revision = Revision::default();
        let old = revision.current();
        revision.invalidate();
        assert_ne!(old, revision.current());
    }
}
