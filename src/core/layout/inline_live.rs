//! Narrow, standards-oriented inline projection for ordinary empty atomic boxes.
//!
//! The canonical DOM projection is not mutated. A separate Taffy tree is
//! constructed only when a complete supported formatting context is present.
//! This first live integration accepts definite pixel-sized, in-flow empty
//! inline-blocks with top/bottom alignment in a definite-width block with an
//! explicit pixel line-height. Text shaping, mixed contexts, intrinsic sizes,
//! floats, bidi and baseline alignment remain outside this implementation.

use std::collections::HashSet;
use crate::{inline_layout, inline_projection, formatting_tree, LayoutNodeContext, PropertySnapshot};
use taffy::prelude::{auto, AlignContent, AlignItems, Display, FlexDirection, Style};
use taffy::{NodeId, TaffyTree};

#[derive(Clone, Debug, PartialEq)]
pub(super) struct Parent {
    width: f64,
    line_height: f64,
    wrap: bool,
}

#[derive(Clone, Debug, PartialEq)]
pub(super) struct Atomic {
    style: Style,
    advance: f64,
    height: f64,
    align: inline_layout::VerticalAlign,
}

pub(super) struct ProjectedTree {
    pub tree: TaffyTree<LayoutNodeContext>,
    pub atomic_nodes: HashSet<NodeId>,
}

// Opt-in read-only diagnostics. Never log DOM text, URLs, selectors or
// geometry. Property names and opaque layout identities suffice to inspect
// projection eligibility using local CSS fixtures.
pub(super) fn diagnostics_enabled() -> bool {
    static ENABLED: std::sync::OnceLock<bool> = std::sync::OnceLock::new();
    *ENABLED.get_or_init(|| std::env::var("KOKO_LAYOUT_DIAGNOSTICS").as_deref() == Ok("1"))
}

pub(super) fn trace_style(
    node: NodeId,
    snapshot: &PropertySnapshot,
    kind: formatting_tree::Kind,
    accepted: bool,
    stage: &str,
) {
    if !diagnostics_enabled() { return; }
    if !matches!(kind, formatting_tree::Kind::Block | formatting_tree::Kind::AtomicInline) {
        return;
    }
    let mut issues = Vec::new();
    let mut check = |name: &str, ok: bool| {
        if !ok {
            issues.push(format!("{}:{}", name,
                if prop(snapshot, name).is_some() { "unsupported" } else { "missing" }));
        }
    };
    for (name, expected) in [
        ("position", "static"), ("float", "none"),
        ("writing-mode", "horizontal-tb"), ("direction", "ltr"),
        ("overflow-x", "visible"), ("overflow-y", "visible"),
        ("max-width", "none"), ("max-height", "none"),
    ] {
        check(name, prop(snapshot, name) == Some(expected));
    }
    for name in ["min-width", "min-height"] {
        check(name, matches!(prop(snapshot, name), Some("auto" | "0px" | "0")));
    }
    check("width", px(snapshot, "width").is_some());
    check("box-sizing", matches!(prop(snapshot, "box-sizing"), Some("content-box" | "border-box")));
    for side in ["left", "right"] {
        for name in [format!("padding-{side}"), format!("border-{side}-width")] {
            check(&name, px(snapshot, &name).is_some());
        }
    }
    if kind == formatting_tree::Kind::Block {
        check("height", prop(snapshot, "height") == Some("auto"));
        check("text-align", matches!(prop(snapshot, "text-align"), Some("start" | "left")));
        check("white-space", matches!(prop(snapshot, "white-space"), Some("normal" | "nowrap")));
        check("line-height", px(snapshot, "line-height").is_some());
    } else {
        check("height", px(snapshot, "height").is_some());
        check("vertical-align", matches!(prop(snapshot, "vertical-align"), Some("top" | "bottom")));
        for side in ["top", "bottom"] {
            for name in [format!("padding-{side}"), format!("border-{side}-width")] {
                check(&name, px(snapshot, &name).is_some());
            }
        }
        for side in ["top", "right", "bottom", "left"] {
            let name = format!("margin-{side}");
            check(&name, px(snapshot, &name).is_some());
        }
    }
    eprintln!("[koko-layout-diag] stage={} node={:?} kind={:?} accepted={} issues={}",
        stage, node, kind, accepted, if issues.is_empty() { "none".to_owned() } else { issues.join(",") });
}

fn prop<'a>(snapshot: &'a PropertySnapshot, name: &str) -> Option<&'a str> {
    snapshot.values.get(name).map(|s| s.trim())
}

fn px(snapshot: &PropertySnapshot, name: &str) -> Option<f64> {
    let value = prop(snapshot, name)?;
    let n = if value == "0" { 0.0 } else { value.strip_suffix("px")?.parse::<f64>().ok()? };
    (n.is_finite() && n >= 0.0 && n <= f32::MAX as f64).then_some(n)
}

fn edges(snapshot: &PropertySnapshot, prefix: &str, suffix: &str, sides: &[&str]) -> Option<f64> {
    let mut total = 0.0;
    for side in sides {
        total += px(snapshot, &format!("{prefix}{side}{suffix}"))?;
    }
    (total.is_finite() && total <= f32::MAX as f64).then_some(total)
}

fn unconstrained(snapshot: &PropertySnapshot) -> bool {
    ["min-width", "min-height"].iter().all(|name|
        matches!(prop(snapshot, name), Some("auto" | "0px" | "0")))
        && ["max-width", "max-height"].iter().all(|name| prop(snapshot, name) == Some("none"))
}

fn ordinary_flow(snapshot: &PropertySnapshot) -> bool {
    prop(snapshot, "position") == Some("static")
        && prop(snapshot, "float") == Some("none")
        && prop(snapshot, "writing-mode") == Some("horizontal-tb")
        && prop(snapshot, "direction") == Some("ltr")
        && prop(snapshot, "overflow-x") == Some("visible")
        && prop(snapshot, "overflow-y") == Some("visible")
        && unconstrained(snapshot)
}

fn border_padding(snapshot: &PropertySnapshot, sides: &[&str]) -> Option<f64> {
    Some(edges(snapshot, "padding-", "", sides)? + edges(snapshot, "border-", "-width", sides)?)
}

fn box_width(snapshot: &PropertySnapshot, content: bool) -> Option<f64> {
    let value = px(snapshot, "width")?;
    let extra = border_padding(snapshot, &["left", "right"])?;
    let size = match (prop(snapshot, "box-sizing")?, content) {
        ("content-box", true) => value,
        ("border-box", false) => value.max(extra),
        ("content-box", false) => value + extra,
        ("border-box", true) => (value - extra).max(0.0),
        _ => return None,
    };
    (size.is_finite() && size <= f32::MAX as f64).then_some(size)
}

pub(super) fn parent(snapshot: &PropertySnapshot, kind: formatting_tree::Kind) -> Option<Parent> {
    if kind != formatting_tree::Kind::Block || !ordinary_flow(snapshot)
        || prop(snapshot, "height") != Some("auto")
        || !matches!(prop(snapshot, "text-align"), Some("start" | "left"))
    {
        return None;
    }
    let wrap = match prop(snapshot, "white-space")? {
        "normal" => true,
        "nowrap" => false,
        _ => return None,
    };
    Some(Parent {
        width: box_width(snapshot, true)?,
        line_height: px(snapshot, "line-height")?,
        wrap,
    })
}

pub(super) fn atomic(snapshot: &PropertySnapshot, style: Style) -> Option<Atomic> {
    if !ordinary_flow(snapshot) {
        return None;
    }
    let align = match prop(snapshot, "vertical-align")? {
        "top" => inline_layout::VerticalAlign::Top,
        "bottom" => inline_layout::VerticalAlign::Bottom,
        _ => return None,
    };
    let vertical = &["top", "bottom"];
    let height = px(snapshot, "height")?;
    let extra = border_padding(snapshot, vertical)?;
    let height = match prop(snapshot, "box-sizing")? {
        "content-box" => height + extra,
        "border-box" => height.max(extra),
        _ => return None,
    } + edges(snapshot, "margin-", "", vertical)?;
    let advance = box_width(snapshot, false)? + edges(snapshot, "margin-", "", &["left", "right"])?;
    if !advance.is_finite() || !height.is_finite()
        || advance > f32::MAX as f64 || height > f32::MAX as f64 {
        return None;
    }
    Some(Atomic { style, advance, height, align })
}

/// Collect only complete pure-inline contexts. Empty or unsupported children
/// are not silently discarded. This preserves the existing layout path for
/// all contexts that do not meet the narrow contract.
pub(super) fn build(
    source: &TaffyTree<LayoutNodeContext>,
    root: NodeId,
    candidates: impl Iterator<Item = NodeId>,
) -> Result<Option<ProjectedTree>, ()> {
    let mut groups = Vec::new();
    for node in candidates {
        let Some(context) = source.get_node_context(node) else { continue; };
        let Some(parent) = context.inline_parent.as_ref() else { continue; };
        // A definite authored width is not necessarily the used width in
        // flex/grid. Restrict the initial integration to ordinary block
        // ancestry and reachable contexts in the current compute root.
        let mut ancestor = node;
        let mut remaining = source.total_node_count();
        while ancestor != root && remaining > 0 {
            let Some(next) = source.parent(ancestor) else { break; };
            let Some(owner) = source.get_node_context(next) else { break; };
            if !matches!(owner.formatting_kind, formatting_tree::Kind::Block | formatting_tree::Kind::FlowRoot) {
                break;
            }
            ancestor = next;
            remaining -= 1;
        }
        if ancestor != root {
            if diagnostics_enabled() {
                eprintln!("[koko-layout-diag] stage=context node={:?} result=rejected reason=unsupported_ancestry", node);
            }
            continue;
        }
        let children = source.children(node).map_err(|_| ())?;
        if children.is_empty() { continue; }

        let mut boxes = Vec::with_capacity(children.len());
        for &child in &children {
            let Some(context) = source.get_node_context(child) else {
                if diagnostics_enabled() {
                    eprintln!("[koko-layout-diag] stage=context node={:?} result=rejected reason=missing_child_context", node);
                }
                break;
            };
            if context.formatting_kind != formatting_tree::Kind::AtomicInline
                || context.text.is_some() || !source.children(child).map_err(|_| ())?.is_empty() {
                if diagnostics_enabled() {
                    eprintln!("[koko-layout-diag] stage=context node={:?} result=rejected reason=unsupported_child_kind_or_content kind={:?}", node, context.formatting_kind);
                }
                break;
            }
            let Some(atomic) = context.inline_atomic.as_ref() else {
                if diagnostics_enabled() {
                    eprintln!("[koko-layout-diag] stage=context node={:?} result=rejected reason=child_candidate_absent child={:?}", node, child);
                }
                break;
            };
            boxes.push((child, atomic.clone()));
        }
        if boxes.len() == children.len() {
            if diagnostics_enabled() {
                eprintln!("[koko-layout-diag] stage=context node={:?} result=accepted children={}", node, boxes.len());
            }
            groups.push((node, parent.clone(), boxes));
        }
    }
    if diagnostics_enabled() {
        eprintln!("[koko-layout-diag] stage=projection groups={}", groups.len());
    }
    if groups.is_empty() { return Ok(None); }

    let mut tree = source.clone();
    let mut atomic_nodes = HashSet::new();
    for (parent_id, parent, boxes) in groups {
        let items: Vec<_> = boxes.iter().map(|(_, atomic)| inline_layout::Item {
            advance: atomic.advance,
            metrics: inline_layout::Metrics { ascent: atomic.height, descent: 0.0 },
            align: atomic.align,
            break_before: if parent.wrap { inline_layout::BreakBefore::Allowed }
                          else { inline_layout::BreakBefore::Prohibited },
        }).collect();
        // Only top/bottom alignment is allowed in this phase. The strut's
        // baseline split is immaterial to line height or fragment alignment.
        let strut = inline_layout::Metrics { ascent: parent.line_height, descent: 0.0 };
        let projection = inline_projection::build(&mut tree, parent.width, strut, &items)
            .map_err(|_| ())?;
        tree.set_children(parent_id, &[]).map_err(|_| ())?;
        for fragment in &projection.fragments {
            let (child, atomic) = &boxes[fragment.item_index];
            let mut wrapper = tree.style(fragment.node).map_err(|_| ())?.clone();
            wrapper.display = Display::Flex;
            wrapper.flex_direction = FlexDirection::Row;
            wrapper.align_items = AlignItems::START;
            wrapper.justify_content = AlignContent::START;
            tree.set_style(fragment.node, wrapper).map_err(|_| ())?;
            let mut style = atomic.style.clone();
            style.flex_grow = 0.0;
            style.flex_shrink = 0.0;
            style.flex_basis = auto();
            style.align_self = Some(AlignItems::START);
            tree.set_style(*child, style).map_err(|_| ())?;
            tree.set_children(fragment.node, &[*child]).map_err(|_| ())?;
            atomic_nodes.insert(*child);
        }
        tree.set_children(parent_id, &[projection.container]).map_err(|_| ())?;
        // The cloned tree owns the anonymous nodes for this compute.
    }
    Ok(Some(ProjectedTree { tree, atomic_nodes }))
}
