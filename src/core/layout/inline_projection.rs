//! Experimental bridge from premeasured inline fragments to a Taffy box tree.
//!
//! Anonymous line boxes are ordinary in-flow block children. Their sizes
//! participate in Taffy's block layout before geometry is read, rather than
//! patching rectangles after layout. This bridge intentionally works with
//! measured fragments, not DOM nodes or input targets. It is not yet used by
//! the live document projection, whose handle and invalidation contracts
//! must be extended before anonymous nodes can be retained there.

use crate::inline_layout::{self, Item, Metrics};
use taffy::prelude::{
    length, AlignContent, AlignItems, BoxSizing, Display, FlexDirection, FlexWrap, Style,
};
use taffy::{NodeId, Size, TaffyTree};

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum ProjectionError {
    InvalidLayout(inline_layout::LayoutError),
    UnrepresentableSize,
    TreeOperation,
}

/// A synthetic fragment is an outer measured box, not a DOM border box.
/// Consumers must keep fragment ownership and CSS box edges separately.
#[derive(Clone, Copy, Debug)]
pub struct ProjectedFragment {
    pub item_index: usize,
    pub node: NodeId,
    pub line: NodeId,
}

/// Owns the synthetic nodes allocated by one successful build.
/// It must be destroyed on the same tree before replacing the projection.
/// Do not individually remove or reparent its owned descendants.
#[must_use]
#[derive(Debug)]
pub struct Projection {
    pub container: NodeId,
    pub lines: Vec<NodeId>,
    pub fragments: Vec<ProjectedFragment>,
    owned_nodes: Vec<NodeId>,
}

impl Projection {
    /// Remove only the synthetic nodes from this build, in reverse
    /// allocation order (fragments, lines, container). Any surrounding
    /// ordinary block nodes remain owned by their caller.
    pub fn destroy<T>(&mut self, tree: &mut TaffyTree<T>) -> Result<(), ProjectionError> {
        while let Some(&node) = self.owned_nodes.last() {
            if tree.get_node_context(node).is_none() {
                return Err(ProjectionError::TreeOperation);
            }
            tree.remove(node).map_err(|_| ProjectionError::TreeOperation)?;
            self.owned_nodes.pop();
        }
        self.lines.clear();
        self.fragments.clear();
        Ok(())
    }

    pub fn is_destroyed(&self) -> bool {
        self.owned_nodes.is_empty()
    }
}

fn px(value: f64) -> Result<f32, ProjectionError> {
    if !value.is_finite() || value < 0.0 || value > f32::MAX as f64 {
        return Err(ProjectionError::UnrepresentableSize);
    }
    Ok(value as f32)
}

fn new_node<T: Default>(
    tree: &mut TaffyTree<T>,
    created: &mut Vec<NodeId>,
    style: Style,
) -> Result<NodeId, ProjectionError> {
    let node = tree
        .new_leaf_with_context(style, T::default())
        .map_err(|_| ProjectionError::TreeOperation)?;
    created.push(node);
    Ok(node)
}

/// Append an unattached formatting subtree to the supplied layout tree.
/// The caller may attach the returned container to an outer block layout.
/// Each line's height is fixed by the inline assembler; the container's
/// height is auto so the surrounding normal flow accounts for every line.
///
/// This bounded bridge handles horizontal LTR outer boxes without a DOM
/// identity. It does not infer text metrics, CSS eligibility, intrinsic
/// sizes, or ownership. A production caller must supply those separately.
pub fn build<T: Default>(
    tree: &mut TaffyTree<T>,
    available_inline_size: f64,
    strut: Metrics,
    items: &[Item],
) -> Result<Projection, ProjectionError> {
    let layout = inline_layout::layout(available_inline_size, strut, items)
        .map_err(ProjectionError::InvalidLayout)?;
    let width = px(available_inline_size)?;

    // Validate the complete result before allocating any Taffy nodes.
    px(layout.block_size)?;
    px(layout.max_inline_size)?;
    for line in &layout.lines {
        px(line.block_size)?;
        for fragment in &line.fragments {
            px(fragment.inline_size)?;
            px(fragment.block_size)?;
            px((fragment.block_start - line.block_start).max(0.0))?;
        }
    }

    let mut created = Vec::new();
    let projected = (|| {
        let container = new_node(
            tree,
            &mut created,
            Style {
                display: Display::Block,
                box_sizing: BoxSizing::BorderBox,
                size: Size {
                    width: length(width),
                    height: taffy::prelude::auto()
                },
                ..Style::default()
            },
        )?;
        let mut lines = Vec::with_capacity(layout.lines.len());
        let mut fragments = Vec::with_capacity(items.len());
        for line in &layout.lines {
            let row = new_node(
                tree,
                &mut created,
                Style {
                    display: Display::Flex,
                    box_sizing: BoxSizing::BorderBox,
                    size: Size {
                        width: length(width),
                        height: length(px(line.block_size)?),
                    },
                    flex_direction: FlexDirection::Row,
                    flex_wrap: FlexWrap::NoWrap,
                    flex_shrink: 0.0,
                    align_items: AlignItems::START,
                    justify_content: AlignContent::START,
                    ..Style::default()
                },
            )?;
            let mut row_children = Vec::with_capacity(line.fragments.len());
            for fragment in &line.fragments {
                let mut style = Style {
                    display: Display::Block,
                    box_sizing: BoxSizing::BorderBox,
                    size: Size {
                        width: length(px(fragment.inline_size)?),
                        height: length(px(fragment.block_size)?),
                    },
                    flex_grow: 0.0,
                    flex_shrink: 0.0,
                    ..Style::default()
                };
                // The assembler already resolved the item's alignment.
                // Use an in-flow offset inside this anonymous line, not a
                // document-space adjustment to a published rectangle.
                style.margin.top =
                    length(px((fragment.block_start - line.block_start).max(0.0))?);
                let node = new_node(tree, &mut created, style)?;
                row_children.push(node);
                fragments.push(ProjectedFragment {
                    item_index: fragment.item_index,
                    node,
                    line: row,
                });
            }
            tree.set_children(row, &row_children)
                .map_err(|_| ProjectionError::TreeOperation)?;
            lines.push(row);
        }
        tree.set_children(container, &lines)
            .map_err(|_| ProjectionError::TreeOperation)?;
        Ok(Projection {
            container,
            lines,
            fragments,
            owned_nodes: std::mem::take(&mut created),
        })
    })();
    if projected.is_err() {
        for node in created.into_iter().rev() {
            let _ = tree.remove(node);
        }
    }
    projected
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::inline_layout::{BreakBefore, VerticalAlign};
    use taffy::AvailableSpace;

    fn item(width: f64, height: f64, align: VerticalAlign) -> Item {
        Item {
            advance: width,
            metrics: Metrics { ascent: height, descent: 0.0 },
            align,
            break_before: BreakBefore::Allowed,
        }
    }

    fn compute(tree: &mut TaffyTree<()>, root: NodeId, width: f32) {
        tree.compute_layout_with_measure(
            root,
            Size {
                width: AvailableSpace::Definite(width),
                height: AvailableSpace::Definite(400.0),
            },
            |inputs, _, _, style| {
                taffy::compute_leaf_layout(
                    inputs,
                    style,
                    |_, _| 0.0,
                    |known_dimensions, _| known_dimensions.unwrap_or(Size::ZERO),
                )
            },
        ).unwrap();
    }

    #[test]
    fn anonymous_lines_contribute_to_following_block_flow() {
        let mut tree = TaffyTree::<()>::new();
        let strut = Metrics { ascent: 18.0, descent: 6.0 };
        let items = [
            item(45.0, 16.0, VerticalAlign::Top),
            item(35.0, 18.0, VerticalAlign::Top),
            item(40.0, 12.0, VerticalAlign::Top),
        ];
        let projection = build(&mut tree, 100.0, strut, &items).unwrap();
        assert_eq!(projection.lines.len(), 2);

        let following = tree.new_leaf_with_context(
            Style {
                display: Display::Block,
                size: Size { width: length(100.0), height: length(15.0) },
                ..Style::default()
            },
            (),
        ).unwrap();
        let root = tree.new_leaf_with_context(
            Style {
                display: Display::Block,
                size: Size { width: length(100.0), height: taffy::prelude::auto() },
                ..Style::default()
            },
            (),
        ).unwrap();
        tree.set_children(root, &[projection.container, following]).unwrap();
        compute(&mut tree, root, 100.0);

        assert_eq!(tree.layout(projection.container).unwrap().size.height, 48.0);
        assert_eq!(tree.layout(projection.lines[1]).unwrap().location.y, 24.0);
        assert_eq!(tree.layout(following).unwrap().location.y, 48.0);
        assert_eq!(tree.layout(projection.fragments[1].node).unwrap().location.x, 45.0);
        assert_eq!(tree.layout(projection.fragments[2].node).unwrap().location.x, 0.0);
        assert_eq!(tree.layout(root).unwrap().size.height, 63.0);
    }

    #[test]
    fn line_strut_and_bottom_alignment_are_preserved() {
        let mut tree = TaffyTree::<()>::new();
        let items = [
            item(25.0, 10.0, VerticalAlign::Top),
            item(30.0, 12.0, VerticalAlign::Bottom),
        ];
        let projection = build(&mut tree, 80.0, Metrics { ascent: 15.0, descent: 5.0 }, &items).unwrap();
        compute(&mut tree, projection.container, 80.0);
        assert_eq!(tree.layout(projection.container).unwrap().size.height, 20.0);
        let first = tree.layout(projection.fragments[0].node).unwrap();
        let second = tree.layout(projection.fragments[1].node).unwrap();
        assert_eq!(first.location.y, 0.0);
        assert_eq!(second.location.y, 8.0);
        assert_eq!(second.location.x, 25.0);
    }

    #[test]
    fn rebuilding_anonymous_subtree_releases_only_owned_nodes() {
        let mut tree = TaffyTree::<()>::new();
        let root = tree.new_leaf_with_context(
            Style {
                display: Display::Block,
                size: Size { width: length(100.0), height: taffy::prelude::auto() },
                ..Style::default()
            },
            (),
        ).unwrap();
        let following = tree.new_leaf_with_context(
            Style {
                display: Display::Block,
                size: Size { width: length(100.0), height: length(15.0) },
                ..Style::default()
            },
            (),
        ).unwrap();
        tree.set_children(root, &[following]).unwrap();
        let ordinary_count = tree.total_node_count();
        let strut = Metrics { ascent: 18.0, descent: 6.0 };
        let items = [
            item(45.0, 16.0, VerticalAlign::Top),
            item(35.0, 18.0, VerticalAlign::Top),
        ];
        for width in [100.0, 60.0, 100.0] {
            let mut projection = build(&mut tree, width, strut, &items).unwrap();
            tree.set_children(root, &[projection.container, following]).unwrap();
            compute(&mut tree, root, 100.0);
            assert_eq!(tree.layout(following).unwrap().location.y,
                if width == 100.0 { 24.0 } else { 48.0 });
            projection.destroy(&mut tree).unwrap();
            assert!(projection.is_destroyed());
            assert_eq!(tree.total_node_count(), ordinary_count);
            assert_eq!(tree.children(root).unwrap(), vec![following]);
            compute(&mut tree, root, 100.0);
            assert_eq!(tree.layout(following).unwrap().location.y, 0.0);
        }
    }

    #[test]
    fn invalid_projection_does_not_allocate_nodes() {
        let mut tree = TaffyTree::<()>::new();
        let before = tree.total_node_count();
        let items = [item(f64::MAX, 1.0, VerticalAlign::Top)];
        assert!(matches!(
            build(&mut tree, 100.0, Metrics { ascent: 10.0, descent: 2.0 }, &items),
            Err(ProjectionError::UnrepresentableSize)
        ));
        assert_eq!(tree.total_node_count(), before);
    }
}
