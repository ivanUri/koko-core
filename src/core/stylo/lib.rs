//! Minimal panic-safe C ABI around Stylo.
//!
//! The embedder owns the DOM. This crate stores opaque node handles and asks
//! the embedder for node data through callbacks; it never creates a duplicate
//! Rust DOM. Stylesheet replacement is parsed by Stylo itself and committed as
//! one batch. Computed values and boolean CSS queries are resolved through
//! the callback-backed Stylo DOM adapter without creating a second DOM.

use servo_arc::Arc;
use selectors::matching::ElementSelectorFlags;
use std::collections::{HashMap, HashSet};
use std::ffi::c_void;
use std::panic::{catch_unwind, AssertUnwindSafe};
use std::ptr;
use std::rc::Rc;
use std::sync::Once;

use style::context::QuirksMode;
use style::properties::{parse_style_attribute, PropertyId};
use style::selector_parser::PseudoElement;
use style::stylesheets::{CssRuleType, UrlExtraData};

mod dom_adapter;
mod sheet_delta;
mod stylist_store;

// ABI v4 adds the computed-style revision output to the restyle query. The
// Zig side owns the matching function-pointer declaration and must advance in
// lockstep; this Rust library intentionally does not accept the old layout.
const ABI_VERSION: u32 = 4;

const DOM_INVALIDATION_SUBTREE: u32 = 0;
const DOM_INVALIDATION_ATTRIBUTES: u32 = 1;
const DOM_INVALIDATION_TEXT: u32 = 2;
const DOM_INVALIDATION_NODE_INSERTED: u32 = 3;
const DOM_INVALIDATION_NODE_REMOVED: u32 = 4;
const DOM_INVALIDATION_DOCUMENT: u32 = 5;

#[repr(C)]
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
pub enum StyloStatus {
    Ok = 0,
    InvalidArgument = 1,
    NullPointer = 2,
    InvalidUtf8 = 3,
    CallbackMissing = 4,
    CallbackFailed = 5,
    Unsupported = 6,
    Panic = 7,
    BufferTooSmall = 8,
    ParseError = 9,
}

#[repr(C)]
#[derive(Clone, Copy, Debug, Default)]
pub struct StyloSlice {
    pub ptr: *const u8,
    pub len: usize,
}

impl StyloSlice {
    fn as_bytes(self) -> Result<&'static [u8], StyloStatus> {
        if self.len == 0 {
            return Ok(&[]);
        }
        if self.ptr.is_null() {
            return Err(StyloStatus::NullPointer);
        }
        // The caller owns the bytes for the duration of this synchronous ABI
        // call; no slice is retained by the engine.
        Ok(unsafe { std::slice::from_raw_parts(self.ptr, self.len) })
    }

    fn as_str(self) -> Result<&'static str, StyloStatus> {
        std::str::from_utf8(self.as_bytes()?).map_err(|_| StyloStatus::InvalidUtf8)
    }
}

#[repr(C)]
#[derive(Clone, Copy, Debug, Default)]
pub struct StyloNodeInfo {
    pub node_id: u64,
    pub parent_id: u64,
    pub first_child_id: u64,
    pub last_child_id: u64,
    pub prev_sibling_id: u64,
    pub next_sibling_id: u64,
    pub shadow_host_id: u64,
    pub shadow_root_id: u64,
    pub kind: u32,
    /// Event/state bits using `stylo_dom::ElementState` bit positions.
    pub flags: u64,
    /// UTF-8 byte length for character-data nodes; zero for other nodes.
    pub text_len: u32,
    pub tag_name: StyloSlice,
    /// Element namespace URI. Empty means no namespace (used by unit-test
    /// callback DOMs); HTML documents should provide the XHTML URI.
    pub namespace_name: StyloSlice,
    pub id: StyloSlice,
    pub classes: StyloSlice,
    pub style: StyloSlice,
    /// NUL-separated attribute names copied by the adapter during the callback.
    pub attribute_names: StyloSlice,
}

pub type StyloReadNodeCallback = unsafe extern "C" fn(
    ctx: *mut c_void,
    node: *const c_void,
    out: *mut StyloNodeInfo,
) -> StyloStatus;

pub type StyloReadAttrCallback = unsafe extern "C" fn(
    ctx: *mut c_void,
    node: *const c_void,
    name: StyloSlice,
    namespace: StyloSlice,
    out: *mut StyloSlice,
) -> StyloStatus;

#[repr(C)]
#[derive(Clone, Copy, Debug, Default)]
pub struct StyloDomCallbacks {
    pub ctx: *mut c_void,
    pub read_node: Option<StyloReadNodeCallback>,
    pub read_attr: Option<StyloReadAttrCallback>,
    /// Moves whenever what the callbacks report may have changed. Without it
    /// every call into the engine reads the DOM again.
    pub dom_version: Option<unsafe extern "C" fn(ctx: *mut c_void) -> u64>,
}

#[repr(C)]
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
pub enum StyloStylesheetOrigin {
    UserAgent = 0,
    User = 1,
    Author = 2,
}

#[repr(C)]
#[derive(Clone, Copy, Debug)]
pub struct StyloStylesheetInput {
    pub sheet_id: u64,
    /// Stable ShadowRoot node id; zero is the document scope.
    pub scope_id: u64,
    pub origin: StyloStylesheetOrigin,
    pub enabled: u8,
    pub reserved: [u8; 7],
    pub css: StyloSlice,
    /// Media query list gating the whole sheet; empty applies to every medium.
    pub media: StyloSlice,
}

#[repr(C)]
#[derive(Clone, Copy, Debug, Default)]
pub struct StyloFlushResult {
    pub invalidation_generation: u64,
    pub changed_node_count: usize,
}

#[repr(C)]
#[derive(Clone, Copy, Debug, Default)]
pub struct StyloMetrics {
    pub stylesheet_rebuilds: u64,
    pub stylesheet_parses: u64,
    pub stylesheet_bytes: u64,
    pub dom_invalidations: u64,
    pub restyled_nodes: u64,
    pub computed_cache_hits: u64,
    pub computed_cache_misses: u64,
    pub ffi_calls: u64,
    pub copied_bytes: u64,
    /// Node snapshots read through the DOM callbacks.
    pub dom_reads: u64,
    /// Times every computed style was dropped, by cause.
    pub stylesheet_clears: u64,
    pub document_clears: u64,
    pub relational_clears: u64,
    /// Computed styles dropped because a mutation could reach them.
    pub evicted_styles: u64,
}

#[repr(C)]
pub struct StyloEngine {
    inner: Engine,
}

struct Engine {
    media: MediaDevice,
    callbacks: StyloDomCallbacks,
    shared_lock: Rc<style::shared_lock::SharedRwLock>,
    /// One Stylo stylist per tree-scoped stylesheet set. Scope zero is the
    /// document; a ShadowRoot uses its stable node id as the scope key.
    stylists: HashMap<u64, stylist_store::StylistStore>,
    node_records: HashMap<u64, Box<dom_adapter::NodeRecord>>,
    computed_styles: HashMap<u64, Arc<style::properties::ComputedValues>>,
    /// Revision at which each cached computed style was successfully
    /// resolved. Cache membership alone is not sufficient evidence that the
    /// style is current: a DOM invalidation can leave a stale entry until the
    /// coalesced invalidation pass runs.
    /// The style each node last resolved to and the revision at which a value
    /// layout reads last changed. It outlives `computed_styles` eviction, so a
    /// restyle that reaches the same values keeps its revision.
    layout_styles: HashMap<u64, (Arc<style::properties::ComputedValues>, u64)>,
    computed_style_revisions: HashMap<u64, u64>,
    pending_dom_invalidations: HashMap<u64, u32>,
    /// Tombstones for removal notifications. The current ABI has no separate
    /// per-node destruction acknowledgement, and a removed node can still be
    /// detached and reinserted. Keep this explicit lifecycle state separate
    /// from `node_records`; never probe a removal pointer to guess liveness.
    pending_removed_nodes: HashSet<u64>,
    url_data: UrlExtraData,
    invalidation_generation: u64,
    /// How far a DOM mutation can reach through the selectors of the current
    /// stylesheets. Derived state: rebuilt on every stylesheet replacement.
    dependencies: SelectorDependencies,
    /// The rules and device the cached styles were computed from. Absent when a
    /// change to them cannot be narrowed.
    snapshot: Option<(MediaDevice, Vec<sheet_delta::Rule>)>,
    /// The stylesheets changed and their replacement has not arrived yet.
    stylesheets_stale: bool,
    /// Which `:has()` rules a change since the last flush could be seen by,
    /// indexed like `dependencies.has`.
    has_reached: Vec<bool>,
    metrics: StyloMetrics,
    last_error: String,
    /// A node record read in the current epoch needs no second read. An epoch
    /// is one FFI call, or a caller's batch during which the DOM cannot change.
    read_epoch: u64,
    read_batch_depth: u32,
    /// The DOM version the records of this epoch were read at.
    dom_version: u64,
}

fn invalidation_bit(kind: u32) -> u32 {
    1 << kind.min(31)
}

/// What the current selectors let a DOM mutation reach, beyond the mutated
/// element and its descendants.
#[derive(Clone, Debug, Default, Eq, PartialEq)]
struct SelectorDependencies {
    /// Any element: a shadow tree stylesheet.
    unbounded: bool,
    /// One entry per `:has()`.
    has: Vec<HasRule>,
    /// An element's attributes or state can restyle its siblings.
    attributes_reach_siblings: bool,
    /// An element's children or text can restyle its siblings.
    content_reaches_siblings: bool,
}

impl SelectorDependencies {
    fn of(inputs: &[StyloStylesheetInput]) -> Result<Self, StyloStatus> {
        let mut found = Self::default();
        for input in inputs {
            // A non-document scope is a ShadowRoot stylesheet, which can cross
            // into the light tree through `:host` and `::slotted`.
            if input.scope_id != 0 {
                found.unbounded = true;
            }
            found.scan(&input.css.as_str()?.to_ascii_lowercase());
        }
        Ok(found)
    }

    /// Examine rule preludes only: `+` and `~` in declarations are arithmetic
    /// or text, not combinators. Any text that ends in `{` is a prelude.
    fn scan(&mut self, css: &str) {
        let bytes = css.as_bytes();
        let mut prelude = Vec::new();
        let mut index = 0;
        let mut quote = None;
        let mut brackets = 0usize;
        while index < bytes.len() {
            let byte = bytes[index];
            index += 1;
            if byte == b'\\' {
                // An escaped character is part of a name, never syntax. Keep a
                // mark that the name is not spelled out here.
                if quote.is_none() {
                    prelude.push(byte);
                }
                index += 1;
                continue;
            }
            if let Some(end) = quote {
                if byte == end {
                    quote = None;
                }
                continue;
            }
            match byte {
                b'"' | b'\'' => quote = Some(byte),
                b'/' if bytes.get(index) == Some(&b'*') => {
                    index += 1;
                    while index < bytes.len() && !bytes[index..].starts_with(b"*/") {
                        index += 1;
                    }
                    index += 2;
                }
                b'[' => {
                    brackets += 1;
                    prelude.push(byte);
                }
                b']' => {
                    brackets = brackets.saturating_sub(1);
                    prelude.push(byte);
                }
                // `[class~=x]` is an attribute operator.
                b'~' | b'+' if brackets != 0 => {}
                b'{' => {
                    self.inspect(&prelude);
                    prelude.clear();
                }
                b';' | b'}' => prelude.clear(),
                _ => prelude.push(byte),
            }
        }
    }

    fn inspect(&mut self, prelude: &[u8]) {
        let prelude = String::from_utf8_lossy(prelude);
        let prelude = prelude.trim();
        // Conditions of at-rules are not selectors; `@scope` holds selectors.
        if prelude.starts_with('@') && !prelude.starts_with("@scope") {
            return;
        }
        if prelude.contains(":has(") {
            if prelude.starts_with("@scope") {
                self.has.push(HasRule::anywhere());
            } else {
                HasRule::collect(prelude, None, false, &mut self.has);
            }
        }
        let sibling = prelude.contains('+') || prelude.contains('~');
        // `:nth-child(2n+1)` has a `+` of its own; widening is then merely
        // larger than needed. `of <selector>` counts siblings by attribute.
        if sibling || (prelude.contains(":nth-") && prelude.contains(" of ")) {
            self.attributes_reach_siblings = true;
        }
        if sibling && prelude.contains(":empty") {
            self.content_reaches_siblings = true;
        }
    }
}

/// Element names a selector requires, compared without case: quirks mode
/// matches ids and classes so.
#[derive(Clone, Debug, Default, Eq, PartialEq)]
struct Names {
    ids: HashSet<String>,
    classes: HashSet<String>,
    tags: HashSet<String>,
    attributes: HashSet<String>,
}

impl Names {
    fn extend(&mut self, other: Names) {
        self.ids.extend(other.ids);
        self.classes.extend(other.classes);
        self.tags.extend(other.tags);
        self.attributes.extend(other.attributes);
    }

    fn is_empty(&self) -> bool {
        self.ids.is_empty()
            && self.classes.is_empty()
            && self.tags.is_empty()
            && self.attributes.is_empty()
    }

    fn matches(&self, record: &dom_adapter::NodeRecord) -> bool {
        let has = |set: &HashSet<String>, name: &str| {
            !set.is_empty() && set.contains(&name.to_ascii_lowercase())
        };
        record.info.kind == dom_adapter::NODE_KIND_ELEMENT
            && (has(&self.tags, &record.tag)
                || has(&self.ids, &record.id)
                || record.classes.iter().any(|class| has(&self.classes, class))
                || record.attribute_names.iter().any(|name| has(&self.attributes, name)))
    }
}

/// One name a compound requires, the most selective kind it has.
struct CompoundName<'a> {
    kind: u8,
    name: &'a str,
    /// It matches by position among its siblings.
    positional: bool,
}

/// One `:has()`. It can only start or stop matching an anchor that is an
/// ancestor of a change, or a sibling of one of those; what a change above or
/// before the anchor does is covered by ordinary invalidation.
#[derive(Clone, Debug, Eq, PartialEq)]
struct HasRule {
    /// Names the element carrying `:has()` must have. `None`: any element.
    anchor: Option<Names>,
    /// Names one of its ancestors must have.
    ancestor: Option<Names>,
    argument: HasDependencies,
    /// The selector goes on to the anchor's siblings.
    reaches_siblings: bool,
}

impl HasRule {
    fn anywhere() -> Self {
        Self {
            anchor: None,
            ancestor: None,
            argument: HasDependencies { any: true, adjacent: true, ..Default::default() },
            reaches_siblings: true,
        }
    }

    /// Record every `:has()` of the selector list `list`. `anchor` names the
    /// element the list itself is matched against, when it is known.
    fn collect(list: &str, anchor: Option<&Names>, siblings: bool, rules: &mut Vec<HasRule>) {
        for complex in HasDependencies::split(list, |c| c == ',') {
            let complex = complex.trim();
            let compounds =
                HasDependencies::split(complex, |c| c.is_whitespace() || "+~>".contains(c));
            // A `+` or `~` outside every argument moves the subject sideways.
            let sideways = siblings
                || HasDependencies::split(complex, |c| c == '+' || c == '~').len() > 1;
            let offset = |part: &str| part.as_ptr() as usize - complex.as_ptr() as usize;
            for (index, compound) in compounds.iter().enumerate() {
                if !compound.contains(":has(") {
                    continue;
                }
                let own = Self::required(compound);
                let outer = anchor.filter(|_| index + 1 == compounds.len());
                let element = own.clone().or_else(|| outer.cloned());
                let ancestor = index.checked_sub(1).and_then(|before| {
                    let previous = compounds[before];
                    let between = &complex[offset(previous) + previous.len()..offset(compound)];
                    (!between.contains(['+', '~'])).then(|| Self::required(previous)).flatten()
                });
                let mut found = false;
                for (pseudo, argument) in Self::arguments(compound) {
                    if pseudo == "has" {
                        let mut names = HasDependencies::default();
                        names.add_argument(argument);
                        rules.push(HasRule {
                            anchor: element.clone(),
                            ancestor: ancestor.clone(),
                            argument: names,
                            reaches_siblings: sideways,
                        });
                        found = true;
                    } else if argument.contains(":has(") {
                        Self::collect(argument, element.as_ref(), sideways, rules);
                        found = true;
                    }
                }
                if !found {
                    rules.push(Self::anywhere());
                }
            }
        }
    }

    /// The functional pseudo-classes of a compound, outermost only.
    fn arguments(compound: &str) -> Vec<(&str, &str)> {
        let mut found = Vec::new();
        let mut rest = compound;
        while let Some(open) = rest.find('(') {
            let head = &rest[..open];
            let pseudo = head.rfind(':').map_or("", |colon| &head[colon + 1..]);
            let inner = &rest[open + 1..];
            let Some(end) = HasDependencies::closing(inner) else {
                break;
            };
            found.push((pseudo, &inner[..end]));
            rest = &inner[end + 1..];
        }
        found
    }

    /// Names an element matching `compound` must carry one of.
    fn required(compound: &str) -> Option<Names> {
        let mut names = Names::default();
        if sheet_delta::add_subject(compound, &mut names).is_some() {
            return Some(names);
        }
        // `:is(a, b)` requires what one of its branches requires.
        let (_, list) = Self::arguments(compound)
            .into_iter()
            .find(|(pseudo, _)| *pseudo == "is" || *pseudo == "where")?;
        let mut names = Names::default();
        for branch in HasDependencies::split(list, |c| c == ',') {
            let subject = HasDependencies::split(branch.trim(), |c| {
                c.is_whitespace() || "+~>".contains(c)
            })
            .pop()?;
            names.extend(Self::required(subject)?);
        }
        (!names.is_empty()).then_some(names)
    }
}

/// The names a `:has()` argument looks for. A change can only alter what it
/// matches if an element it changes, inserts or removes carries one,
/// or if it changes the siblings of one that reads its siblings.
#[derive(Clone, Debug, Default, Eq, PartialEq)]
struct HasDependencies {
    /// An argument not reducible to names: it reads state, or one of its
    /// compounds can match any element.
    any: bool,
    names: Names,
    /// Compounds matched by position or through a sibling combinator.
    siblings: Names,
    /// The argument can look past the anchor's descendants, at its siblings.
    adjacent: bool,
}

impl HasDependencies {
    /// Whether changes can be told apart by name.
    fn keyed(&self) -> bool {
        !self.any && !self.names.is_empty()
    }

    /// Where the parenthesis opened just before `text` closes.
    fn closing(text: &str) -> Option<usize> {
        let mut depth = 1usize;
        text.bytes().position(|byte| {
            match byte {
                b'(' => depth += 1,
                b')' => depth -= 1,
                _ => {}
            }
            depth == 0
        })
    }

    /// Cut at the characters `separator` accepts outside brackets and
    /// parentheses, dropping empty pieces.
    fn split(text: &str, separator: fn(char) -> bool) -> Vec<&str> {
        let mut pieces = Vec::new();
        let (mut depth, mut start) = (0usize, 0);
        for (at, c) in text.char_indices() {
            match c {
                '[' | '(' => depth += 1,
                ']' | ')' => depth = depth.saturating_sub(1),
                _ if depth == 0 && separator(c) => {
                    pieces.push(&text[start..at]);
                    start = at + c.len_utf8();
                }
                _ => {}
            }
        }
        pieces.push(&text[start..]);
        pieces.retain(|piece| !piece.is_empty());
        pieces
    }

    fn add_argument(&mut self, argument: &str) {
        if argument.contains('\\') {
            self.any = true;
            self.adjacent = true;
            return;
        }
        for complex in Self::split(argument, |c| c == ',') {
            // Every compound of a chain holding `+` or `~` reads siblings.
            let adjacent =
                Self::split(complex, |c| c == '+' || c == '~').len() > 1
                    || complex.trim_start().starts_with(['+', '~']);
            self.adjacent |= complex.contains(['+', '~']);
            let compounds = Self::split(complex, |c| c.is_whitespace() || "+~>".contains(c));
            if compounds.is_empty() {
                self.any = true;
            }
            for compound in compounds {
                let Some(found) = Self::compound_name(compound) else {
                    self.any = true;
                    continue;
                };
                let sets = [
                    Some(&mut self.names),
                    (adjacent || found.positional).then_some(&mut self.siblings),
                ];
                for names in sets.into_iter().flatten() {
                    let set = match found.kind {
                        0 => &mut names.ids,
                        1 => &mut names.classes,
                        2 => &mut names.tags,
                        _ => &mut names.attributes,
                    };
                    set.insert(found.name.to_owned());
                }
            }
        }
    }

    /// `None` when the compound can match any element, or reads more than
    /// the element, its attributes and its position.
    fn compound_name(compound: &str) -> Option<CompoundName<'_>> {
        let is_name = |c: char| c.is_ascii_alphanumeric() || c == '-' || c == '_' || !c.is_ascii();
        let name_end = |text: &str| text.find(|c: char| !is_name(c)).unwrap_or(text.len());
        let mut found: Option<(u8, &str)> = None;
        let mut positional = false;
        let mut require = |kind: u8, name| {
            if found.is_none_or(|(best, _)| kind < best) {
                found = Some((kind, name));
            }
        };
        let mut rest = compound;
        while let Some(first) = rest.chars().next() {
            match first {
                '*' => rest = &rest[1..],
                '[' => {
                    let end = rest.find(']')?;
                    let inner = rest[1..end].trim_start();
                    let length = name_end(inner);
                    let after = inner[length..].trim_start();
                    // `[ns|name]` names another attribute; `|=` is an operator.
                    if length == 0 || (after.starts_with('|') && !after.starts_with("|=")) {
                        return None;
                    }
                    require(3, &inner[..length]);
                    rest = &rest[end + 1..];
                }
                ':' => {
                    let body = &rest[1..];
                    let length = name_end(body);
                    let pseudo = &body[..length];
                    let after = &body[length..];
                    let argument = match after.strip_prefix('(') {
                        Some(inner) => {
                            let end = Self::closing(inner)?;
                            rest = &inner[end + 1..];
                            Some(&inner[..end])
                        }
                        None => {
                            rest = after;
                            None
                        }
                    };
                    match (pseudo, argument) {
                        // These test the element itself, which its own name
                        // already covers.
                        ("not" | "is" | "where", Some(list)) => {
                            for branch in Self::split(list, |c| c == ',') {
                                let branch = branch.trim();
                                let complex = Self::split(branch, |c| {
                                    c.is_whitespace() || "+~>".contains(c)
                                });
                                if complex.len() != 1 || branch.contains(':') {
                                    return None;
                                }
                            }
                        }
                        (
                            "first-child" | "last-child" | "only-child" | "first-of-type"
                            | "last-of-type" | "only-of-type",
                            None,
                        ) => positional = true,
                        (
                            "nth-child" | "nth-last-child" | "nth-of-type" | "nth-last-of-type",
                            Some(step),
                        ) if !step.contains(" of ") => positional = true,
                        _ => return None,
                    }
                }
                _ => {
                    let prefix = usize::from(first == '.' || first == '#');
                    let body = &rest[prefix..];
                    let length = name_end(body);
                    // A namespace, or syntax this does not read.
                    if length == 0 || body[length..].starts_with('|') {
                        return None;
                    }
                    let kind = match first {
                        '#' => 0,
                        '.' => 1,
                        _ => 2,
                    };
                    require(kind, &body[..length]);
                    rest = &body[length..];
                }
            }
        }
        found.map(|(kind, name)| CompoundName {
            kind,
            name,
            positional,
        })
    }
}

/// Whether two styles agree on everything the layout projection reads. Each
/// property in Koko's layout and text property lists lives in one of these
/// style structs; a property added from another struct must be compared here.
fn same_layout_values(
    a: &style::properties::ComputedValues,
    b: &style::properties::ComputedValues,
) -> bool {
    a.writing_mode == b.writing_mode
        && a.get_box() == b.get_box()
        && a.get_position() == b.get_position()
        && a.get_margin() == b.get_margin()
        && a.get_padding() == b.get_padding()
        && a.get_border() == b.get_border()
        && a.get_column() == b.get_column()
        && a.get_font() == b.get_font()
        && a.get_inherited_box() == b.get_inherited_box()
        && a.get_inherited_text() == b.get_inherited_text()
}

impl Engine {
    fn new(callbacks: StyloDomCallbacks) -> Self {
        init_stylo_prefs();
        let shared_lock = Rc::new(style::shared_lock::SharedRwLock::new());
        let mut stylists = HashMap::new();
        stylists.insert(
            0,
            stylist_store::StylistStore::new(1, Rc::clone(&shared_lock)),
        );
        Self {
            media: MediaDevice::default(),
            callbacks,
            shared_lock,
            stylists,
            node_records: HashMap::new(),
            computed_styles: HashMap::new(),
            layout_styles: HashMap::new(),
            computed_style_revisions: HashMap::new(),
            pending_dom_invalidations: HashMap::new(),
            pending_removed_nodes: HashSet::new(),
            snapshot: None,
            stylesheets_stale: false,
            url_data: UrlExtraData::from(
                url::Url::parse("about:blank")
                    .expect("the static about:blank URL must always be valid"),
            ),
            invalidation_generation: 0,
            dependencies: SelectorDependencies::default(),
            has_reached: Vec::new(),
            metrics: StyloMetrics::default(),
            last_error: String::new(),
            read_epoch: 1,
            read_batch_depth: 0,
            dom_version: 0,
        }
    }

    fn end_read_epoch(&mut self) {
        self.read_epoch = self.read_epoch.wrapping_add(1);
    }

    /// Ends the epoch if the DOM may have changed since it began.
    fn refresh_read_epoch(&mut self) {
        match self.callbacks.dom_version {
            Some(callback) => {
                let version = unsafe { callback(self.callbacks.ctx) };
                if version != self.dom_version {
                    self.dom_version = version;
                    self.end_read_epoch();
                }
            }
            None => self.end_read_epoch(),
        }
    }

    fn set_read_batch(&mut self, open: bool) {
        let outer = self.read_batch_depth == 0;
        if open {
            self.read_batch_depth = self.read_batch_depth.saturating_add(1);
        } else {
            self.read_batch_depth = self.read_batch_depth.saturating_sub(1);
        }
        // Only the outermost batch bounds an epoch: a nested one is opened by
        // a reader that the outer caller already promised not to mutate under.
        if outer || self.read_batch_depth == 0 {
            self.refresh_read_epoch();
        }
    }

    fn error(&mut self, status: StyloStatus, message: impl Into<String>) -> StyloStatus {
        self.last_error = format!("{status:?}: {}", message.into());
        status
    }

    pub(crate) fn ensure_node_record_mut(
        &mut self,
        node_id: u64,
    ) -> Option<&mut dom_adapter::NodeRecord> {
        if node_id == 0 {
            return None;
        }
        let epoch = self.read_epoch;
        if self
            .node_records
            .get(&node_id)
            .is_some_and(|record| record.read_epoch == epoch)
        {
            return self.node_records.get_mut(&node_id).map(Box::as_mut);
        }
        let callback = self.callbacks.read_node?;
        self.metrics.dom_reads = self.metrics.dom_reads.wrapping_add(1);
        let mut info = StyloNodeInfo::default();
        let node = node_id as usize as *const c_void;
        let status = unsafe { callback(self.callbacks.ctx, node, &mut info) };
        if status != StyloStatus::Ok || info.node_id != node_id {
            return None;
        }
        if self.node_records.contains_key(&node_id) {
            let record = self.node_records.get_mut(&node_id)?;
            if !record.matches(info) && !record.update(info) {
                return None;
            }
            record.read_epoch = epoch;
            return Some(record);
        }
        let mut record = dom_adapter::NodeRecord::new(info)?;
        record.read_epoch = epoch;
        self.node_records.insert(node_id, Box::new(record));
        self.node_records.get_mut(&node_id).map(Box::as_mut)
    }

    pub(crate) fn ensure_node_record(
        &mut self,
        node_id: u64,
    ) -> Option<&'static dom_adapter::NodeRecord> {
        let record = self.ensure_node_record_mut(node_id)? as *mut dom_adapter::NodeRecord;
        Some(unsafe { &*record })
    }

    fn replace_stylesheets(&mut self, inputs: &[StyloStylesheetInput]) -> Result<(), StyloStatus> {
        let dependencies = SelectorDependencies::of(inputs)?;
        let rules = sheet_delta::rules(inputs)?;
        self.metrics.stylesheet_rebuilds = self.metrics.stylesheet_rebuilds.wrapping_add(1);
        self.metrics.stylesheet_parses = self
            .metrics
            .stylesheet_parses
            .wrapping_add(inputs.len() as u64);
        self.metrics.stylesheet_bytes = self
            .metrics
            .stylesheet_bytes
            .wrapping_add(inputs.iter().map(|input| input.css.len as u64).sum::<u64>());
        let mut grouped: HashMap<u64, Vec<StyloStylesheetInput>> = HashMap::new();
        for input in inputs {
            grouped.entry(input.scope_id).or_default().push(*input);
        }

        // Build every scope off to the side so a parse failure leaves the
        // previous document/shadow stylesheet snapshot intact.
        let mut next_stylists = HashMap::with_capacity(grouped.len().max(1));
        for (scope_id, scope_inputs) in grouped {
            let mut stylist =
                stylist_store::StylistStore::with_media(scope_id.max(1), Rc::clone(&self.shared_lock), self.media);
            stylist.replace(&scope_inputs)?;
            next_stylists.insert(scope_id, stylist);
        }
        next_stylists
            .entry(0)
            .or_insert_with(|| stylist_store::StylistStore::with_media(1, Rc::clone(&self.shared_lock), self.media));
        self.stylists = next_stylists;
        // Changes still waiting were judged against the previous rules.
        if self.dependencies.has != dependencies.has {
            let waiting = !self.pending_dom_invalidations.is_empty()
                || !self.pending_removed_nodes.is_empty();
            self.has_reached = vec![waiting; dependencies.has.len()];
        }
        self.dependencies = dependencies;
        self.end_read_epoch();
        let reached = match (&self.snapshot, &rules) {
            (Some((media, old)), Some(new)) if *media == self.media => {
                sheet_delta::subjects(old, new)
            }
            _ => None,
        };
        self.snapshot = rules.map(|rules| (self.media, rules));
        self.stylesheets_stale = false;
        // Inline declaration blocks are locked by the StylistStore that
        // parsed them. Replacing the stores invalidates those locks too, so
        // never reuse a cached block across a stylesheet snapshot.
        for record in self.node_records.values_mut() {
            record.style_attribute = None;
            record.selector_flags.set(ElementSelectorFlags::empty());
        }
        match reached {
            Some(names) => self.evict_named(&names),
            None => self.discard_styles(),
        }
        self.invalidation_generation = self.invalidation_generation.wrapping_add(1);
        Ok(())
    }

    fn discard_styles(&mut self) {
        self.count_stylesheet_clear();
        self.computed_styles.clear();
        self.computed_style_revisions.clear();
    }

    /// Drop the styles of the elements carrying one of `names`, and of whatever
    /// inherits from them.
    fn evict_named(&mut self, names: &Names) {
        if names.is_empty() {
            return;
        }
        let roots: HashSet<u64> = self
            .node_records
            .iter()
            .filter_map(|(&node_id, record)| names.matches(record).then_some(node_id))
            .collect();
        self.evict_within(&roots);
    }

    fn evict_within(&mut self, roots: &HashSet<u64>) {
        let stale = self
            .computed_styles
            .keys()
            .copied()
            .filter(|&candidate| self.is_within_any(candidate, roots))
            .collect::<Vec<_>>();
        self.metrics.evicted_styles =
            self.metrics.evicted_styles.wrapping_add(stale.len() as u64);
        for node_id in stale {
            self.computed_styles.remove(&node_id);
            self.computed_style_revisions.remove(&node_id);
        }
    }

    fn stylesheet_count(&self) -> usize {
        self.stylists
            .values()
            .map(stylist_store::StylistStore::stylesheet_count)
            .sum()
    }

    fn stylesheet_rule_count(&self, sheet_id: u64) -> usize {
        self.stylists
            .values()
            .map(|stylist| stylist.rule_count(sheet_id))
            .find(|count| *count != 0)
            .unwrap_or(0)
    }

    pub(crate) fn shared_lock(&self) -> &style::shared_lock::SharedRwLock {
        self.shared_lock.as_ref()
    }

    fn count_stylesheet_clear(&mut self) {
        if !self.computed_styles.is_empty() {
            self.metrics.stylesheet_clears = self.metrics.stylesheet_clears.wrapping_add(1);
        }
    }

    /// What the change reaches is only known once the replacement arrives. A
    /// style read before then discards everything.
    fn invalidate_stylesheets(&mut self) {
        self.end_read_epoch();
        self.stylesheets_stale = true;
        self.invalidation_generation = self.invalidation_generation.wrapping_add(1);
        self.last_error.clear();
    }

    /// The parent a style depends on: the DOM parent, or the host of a shadow
    /// root. Zero at the top of the tree, `None` when the record is missing.
    fn style_parent(&self, node_id: u64) -> Option<u64> {
        let info = &self.node_records.get(&node_id)?.info;
        Some(if info.parent_id != 0 {
            info.parent_id
        } else {
            info.shadow_host_id
        })
    }

    /// Reclaim removed sidecars only after the coalesced invalidation pass has
    /// consumed their former topology. A same-turn detached read or
    /// reinsertion retains the record until this point; a later reinsertion
    /// recreates it through `sync_node`. Never probe a removed opaque pointer
    /// to decide whether it is still alive.
    fn removed_subtree_records(&self, removed_nodes: &HashSet<u64>) -> Vec<u64> {
        if removed_nodes.is_empty() {
            return Vec::new();
        }
        self
            .node_records
            .keys()
            .copied()
            .filter(|candidate_id| {
                {
                    // Walk the ancestor chain once, rather than once per removed root.
                    let mut current = *candidate_id;
                    let mut remaining = self.node_records.len();
                    while current != 0 && remaining != 0 {
                        if removed_nodes.contains(&current) { return true; }
                        remaining -= 1;
                        current = self.node_records.get(&current)
                            .map(|record| record.info.parent_id).unwrap_or(0);
                    }
                    false
                }
            })
            .collect::<Vec<_>>()
    }

    fn reclaim_records(&mut self, candidates: Vec<u64>) {
        for node_id in candidates {
            self.node_records.remove(&node_id);
            self.computed_styles.remove(&node_id);
            self.computed_style_revisions.remove(&node_id);
            self.layout_styles.remove(&node_id);
            self.pending_removed_nodes.remove(&node_id);
        }
    }

    /// The node whose whole subtree a mutation of `node_id` can restyle.
    /// `None` when Stylo never read the node, so nothing cached depends on it.
    ///
    /// Selectors reach from an element to its descendants, and with sibling
    /// combinators to its following siblings and their descendants. Widening to
    /// the parent's subtree covers the latter.
    fn invalidation_root(&self, node_id: u64, kinds: u32) -> Option<u64> {
        let record = self.node_records.get(&node_id)?;
        // A text or comment node only matters through its parent element.
        let target = if record.info.kind == dom_adapter::NODE_KIND_TEXT {
            self.style_parent(node_id)?
        } else {
            node_id
        };
        let widen = (kinds & invalidation_bit(DOM_INVALIDATION_ATTRIBUTES) != 0
            && self.dependencies.attributes_reach_siblings)
            || (kinds
                & (invalidation_bit(DOM_INVALIDATION_SUBTREE)
                    | invalidation_bit(DOM_INVALIDATION_TEXT))
                != 0
                && self.dependencies.content_reaches_siblings);
        if !widen {
            return (target != 0).then_some(target);
        }
        let parent = self.style_parent(target)?;
        let parent_is_element = self.node_records.get(&parent).is_some_and(|record| {
            record.info.kind == dom_adapter::NODE_KIND_ELEMENT
                || record.info.kind == dom_adapter::NODE_KIND_SHADOW_ROOT
        });
        // The document element has no element siblings.
        Some(if parent_is_element { parent } else { target })
    }

    fn is_within_any(&self, node_id: u64, roots: &HashSet<u64>) -> bool {
        let mut current = node_id;
        // Bounds malformed or cyclic topology.
        let mut remaining = self.node_records.len().saturating_add(1);
        while current != 0 && remaining != 0 {
            if roots.contains(&current) {
                return true;
            }
            remaining -= 1;
            current = match self.style_parent(current) {
                Some(parent) => parent,
                // Unknown ancestry is not proof of independence.
                None => return true,
            };
        }
        remaining == 0
    }

    fn apply_pending_dom_invalidations(&mut self) {
        if std::mem::take(&mut self.stylesheets_stale) {
            self.snapshot = None;
            self.discard_styles();
        }
        if self.pending_dom_invalidations.is_empty() && self.pending_removed_nodes.is_empty() {
            return;
        }
        let pending = std::mem::take(&mut self.pending_dom_invalidations);
        let removed_nodes = std::mem::take(&mut self.pending_removed_nodes);
        // Document invalidation subsumes every candidate. Avoid building
        // scope maps or walking topology for a full flush. Reclamation and
        // revision advancement must still happen exactly once.
        let document_wide = pending
            .values()
            .any(|&kinds| kinds & invalidation_bit(DOM_INVALIDATION_DOCUMENT) != 0);
        let removed = self.removed_subtree_records(&removed_nodes);
        let mut reached = std::mem::take(&mut self.has_reached);
        reached.resize(self.dependencies.has.len(), false);
        for (rule, reached) in self.dependencies.has.iter().zip(reached.iter_mut()) {
            let argument = &rule.argument;
            *reached |= !pending.is_empty() && argument.any
                || argument.keyed()
                    && removed.iter().any(|node_id| {
                        self.node_records
                            .get(node_id)
                            .is_some_and(|record| argument.names.matches(record))
                    });
        }
        // Shadow stylesheets can reach any element.
        if document_wide || (self.dependencies.unbounded && !pending.is_empty()) {
            if !self.computed_styles.is_empty() {
                let cause = if document_wide {
                    &mut self.metrics.document_clears
                } else {
                    &mut self.metrics.relational_clears
                };
                *cause = cause.wrapping_add(1);
            }
            self.computed_styles.clear();
            self.computed_style_revisions.clear();
        } else {
            let mut roots: HashSet<u64> = pending
                .iter()
                .filter_map(|(&node_id, &kinds)| self.invalidation_root(node_id, kinds))
                .collect();
            let anchors = self.anchor_roots(&pending, &removed_nodes, &reached);
            if anchors.as_ref().is_none_or(|found| !found.is_empty())
                && !self.computed_styles.is_empty()
            {
                self.metrics.relational_clears = self.metrics.relational_clears.wrapping_add(1);
            }
            match anchors {
                Some(found) => {
                    roots.extend(found);
                    self.evict_within(&roots);
                }
                None => {
                    self.computed_styles.clear();
                    self.computed_style_revisions.clear();
                }
            }
        }
        self.reclaim_records(removed);
        self.invalidation_generation = self.invalidation_generation.wrapping_add(1);
    }

    /// The subtrees whose `:has()` anchors a change may have flipped. `None`
    /// when the way up from a change cannot be followed.
    fn anchor_roots(
        &mut self,
        pending: &HashMap<u64, u32>,
        removed: &HashSet<u64>,
        reached: &[bool],
    ) -> Option<HashSet<u64>> {
        let mut roots = HashSet::new();
        if !reached.contains(&true) {
            return Some(roots);
        }
        // A removed node is covered by the change to its former parent.
        let mut chain = HashSet::new();
        for &node_id in pending.keys().filter(|id| !removed.contains(id)) {
            let mut current = node_id;
            while current != 0 && chain.insert(current) {
                // Invalidation keeps topology in the records it already has.
                if !self.node_records.contains_key(&current) {
                    self.ensure_node_record(current)?;
                }
                let info = &self.node_records.get(&current)?.info;
                current = if info.parent_id != 0 {
                    info.parent_id
                } else {
                    info.shadow_host_id
                };
            }
        }
        for (&node_id, record) in &self.node_records {
            if record.info.kind != dom_adapter::NODE_KIND_ELEMENT {
                continue;
            }
            let above = chain.contains(&node_id);
            let beside = chain.contains(&record.info.parent_id);
            if !above && !beside {
                continue;
            }
            for (rule, _) in self
                .dependencies
                .has
                .iter()
                .zip(reached)
                .filter(|(rule, reached)| **reached && (above || rule.argument.adjacent))
            {
                if rule.anchor.as_ref().is_some_and(|names| !names.matches(record))
                    || rule
                        .ancestor
                        .as_ref()
                        .is_some_and(|names| !self.has_ancestor(node_id, names))
                {
                    continue;
                }
                let parent = self.style_parent(node_id).filter(|parent| {
                    self.node_records.get(parent).is_some_and(|record| {
                        record.info.kind == dom_adapter::NODE_KIND_ELEMENT
                    })
                });
                roots.insert(match parent {
                    Some(parent) if rule.reaches_siblings => parent,
                    _ => node_id,
                });
            }
        }
        Some(roots)
    }

    /// Unknown ancestry counts as a match.
    fn has_ancestor(&self, node_id: u64, names: &Names) -> bool {
        let mut current = node_id;
        for _ in 0..4096 {
            current = match self.style_parent(current) {
                Some(0) => return false,
                Some(parent) => parent,
                None => return true,
            };
            match self.node_records.get(&current) {
                Some(record) if names.matches(record) => return true,
                Some(_) => {}
                None => return true,
            }
        }
        true
    }

    fn invalidate_dom(&mut self, node: *const c_void, kind: u32) -> StyloStatus {
        if node.is_null() {
            return self.error(StyloStatus::NullPointer, "node is null");
        }
        self.metrics.dom_invalidations = self.metrics.dom_invalidations.wrapping_add(1);
        self.end_read_epoch();
        let node_id = node as usize as u64;
        self.has_reached.resize(self.dependencies.has.len(), false);
        let track_has = self
            .dependencies
            .has
            .iter()
            .zip(&self.has_reached)
            .any(|(rule, reached)| !reached && rule.argument.keyed());
        // The names the element carried before this change.
        if track_has && kind == DOM_INVALIDATION_ATTRIBUTES {
            self.mark_has_record(node_id);
        }
        if kind != DOM_INVALIDATION_NODE_REMOVED {
            let status = self.sync_node(node, None);
            if status != StyloStatus::Ok {
                // A DOM change already happened. A metadata read failure
                // must not leave old computed styles marked clean. Coalesce
                // a full cache invalidation, retaining the parsed sheets.
                self.pending_dom_invalidations
                    .insert(node_id, invalidation_bit(DOM_INVALIDATION_DOCUMENT));
                return status;
            }
            if kind == DOM_INVALIDATION_NODE_INSERTED {
                // The node is authoritative again. Keep its sidecar and any
                // detached-node state so reinsertion does not lose pending
                // selector dependencies or style data.
                self.pending_removed_nodes.remove(&node_id);
            }
            // A removed node is never read: its records are examined at the
            // flush. Child list changes arrive as one of those two kinds.
            if track_has {
                match kind {
                    DOM_INVALIDATION_ATTRIBUTES => self.mark_has_record(node_id),
                    DOM_INVALIDATION_NODE_INSERTED => self.mark_has_subtree(node_id),
                    // The child list changed: what stayed may now match by
                    // position, or no longer.
                    DOM_INVALIDATION_SUBTREE => self.mark_has_children(node_id),
                    _ => {}
                }
            }
        } else {
            // Keep the sidecar for topology-sensitive invalidation and
            // detached-node access. The removal pointer is never dereferenced
            // here: only an explicit reinsertion or document teardown can
            // prove that the sidecar is no longer needed.
            self.pending_removed_nodes.insert(node_id);
            self.computed_styles.remove(&node_id);
            self.computed_style_revisions.remove(&node_id);
        }

        // Keep the parsed stylesheet stores intact. Defer cache filtering so
        // repeated mutations before a synchronous style/layout flush are
        // coalesced into one conservative pass over the cached records.
        self.pending_dom_invalidations
            .entry(node_id)
            .and_modify(|previous| *previous |= invalidation_bit(kind))
            .or_insert(invalidation_bit(kind));
        self.last_error.clear();
        StyloStatus::Ok
    }

    fn mark_has(
        rules: &[HasRule],
        reached: &mut [bool],
        record: &dom_adapter::NodeRecord,
        names: fn(&HasDependencies) -> &Names,
    ) {
        for (rule, reached) in rules.iter().zip(reached) {
            *reached |= rule.argument.keyed() && names(&rule.argument).matches(record);
        }
    }

    /// A change that cannot be read counts for every rule.
    fn mark_has_all(&mut self) {
        self.has_reached.fill(true);
    }

    fn mark_has_record(&mut self, node_id: u64) {
        if let Some(record) = self.node_records.get(&node_id) {
            Self::mark_has(&self.dependencies.has, &mut self.has_reached, record, |argument| {
                &argument.names
            });
        }
    }

    fn mark_has_children(&mut self, parent: u64) {
        if self.dependencies.has.iter().all(|rule| rule.argument.siblings.is_empty()) {
            return;
        }
        let Some(record) = self.ensure_node_record(parent) else {
            return self.mark_has_all();
        };
        let mut child = record.info.first_child_id;
        let mut remaining = 1usize << 20;
        while child != 0 {
            let Some(next) = remaining.checked_sub(1) else {
                return self.mark_has_all();
            };
            remaining = next;
            if self.ensure_node_record(child).is_none() {
                return self.mark_has_all();
            }
            let record = &self.node_records[&child];
            child = record.info.next_sibling_id;
            Self::mark_has(&self.dependencies.has, &mut self.has_reached, record, |argument| {
                &argument.siblings
            });
        }
    }

    fn mark_has_subtree(&mut self, root: u64) {
        let mut stack = vec![root];
        let mut remaining = 1usize << 20;
        while let Some(node_id) = stack.pop() {
            if self.ensure_node_record(node_id).is_none() {
                return self.mark_has_all();
            }
            self.mark_has_record(node_id);
            let mut child = self.node_records[&node_id].info.first_child_id;
            while child != 0 {
                let Some(next) = remaining.checked_sub(1) else {
                    return self.mark_has_all();
                };
                remaining = next;
                stack.push(child);
                let Some(record) = self.ensure_node_record(child) else {
                    return self.mark_has_all();
                };
                child = record.info.next_sibling_id;
            }
        }
    }

    fn reset_document(&mut self) {
        // This is the only per-engine lifecycle boundary that proves no
        // detached node can be queried or reinserted again. Release all Rust
        // sidecars here; NODE_REMOVED alone is intentionally insufficient.
        self.end_read_epoch();
        self.node_records.clear();
        self.layout_styles.clear();
        self.snapshot = None;
        self.stylesheets_stale = false;
        self.computed_styles.clear();
        self.computed_style_revisions.clear();
        self.pending_dom_invalidations.clear();
        self.pending_removed_nodes.clear();
        self.dependencies = SelectorDependencies::default();
        self.has_reached.clear();
        self.invalidation_generation = self.invalidation_generation.wrapping_add(1);
        self.last_error.clear();
    }

    /// Apply coalesced DOM invalidations and report whether this node needs a
    /// new computed-style projection. The query is intentionally about the
    /// style cache only: layout dependencies remain conservative in Zig and
    /// still determine whether a layout flush is required.
    fn node_needs_restyle(&mut self, node_id: u64) -> Result<(bool, u64), StyloStatus> {
        if node_id == 0 {
            return Err(StyloStatus::InvalidArgument);
        }
        self.apply_pending_dom_invalidations();
        let Some(&revision) = self.computed_style_revisions.get(&node_id) else {
            // A legacy/partial cache entry without an independent revision is
            // deliberately considered dirty.
            return Ok((true, 0));
        };
        Ok((!self.computed_styles.contains_key(&node_id), revision))
    }

    fn resolve_node_style(
        &mut self,
        engine_ptr: *mut StyloEngine,
        node_id: u64,
    ) -> Result<Arc<style::properties::ComputedValues>, StyloStatus> {
        if node_id == 0 {
            return Err(StyloStatus::InvalidArgument);
        }
        self.apply_pending_dom_invalidations();
        if self.computed_style_revisions.contains_key(&node_id) {
            if let Some(style) = self.computed_styles.get(&node_id) {
                self.metrics.computed_cache_hits = self.metrics.computed_cache_hits.wrapping_add(1);
                return Ok(style.clone());
            }
        } else {
            // Never promote an entry with no projection-independent revision
            // back to a clean cache hit.
            self.computed_styles.remove(&node_id);
        }
        self.metrics.computed_cache_misses = self.metrics.computed_cache_misses.wrapping_add(1);
        self.metrics.restyled_nodes = self.metrics.restyled_nodes.wrapping_add(1);
        let (kind, parent_id) = {
            let record = self
                .ensure_node_record(node_id)
                .ok_or(StyloStatus::CallbackFailed)?;
            (record.info.kind, record.info.parent_id)
        };
        if kind != dom_adapter::NODE_KIND_ELEMENT {
            return Err(StyloStatus::Unsupported);
        }
        // The authoritative DOM reports the document node as the parent of
        // the document element. It is not a style-bearing element, so stop
        // inheritance at that boundary. For a shadow root, inherit through
        // its host; the adapter exposes the same relationship through
        // `TElement::inheritance_parent`.
        let parent_style = if parent_id == 0 {
            None
        } else {
            let parent = self
                .ensure_node_record(parent_id)
                .ok_or(StyloStatus::CallbackFailed)?;
            match parent.info.kind {
                dom_adapter::NODE_KIND_ELEMENT => {
                    Some(self.resolve_node_style(engine_ptr, parent_id)?)
                }
                dom_adapter::NODE_KIND_SHADOW_ROOT if parent.info.shadow_host_id != 0 => {
                    Some(self.resolve_node_style(engine_ptr, parent.info.shadow_host_id)?)
                }
                _ => None,
            }
        };
        let scope_id = self.style_scope_for_node(node_id)?;
        let element = dom_adapter::KokoElement::from_engine_node(engine_ptr, node_id)
            .ok_or(StyloStatus::CallbackFailed)?;
        let stylist = self
            .stylists
            .get(&scope_id)
            .ok_or(StyloStatus::CallbackFailed)?;
        let resolved = stylist.resolve_element(
            engine_ptr,
            element,
            parent_style.as_deref(),
            parent_style.as_deref(),
        );
        let style = resolved.primary_style().clone();
        let record = self
            .ensure_node_record_mut(node_id)
            .ok_or(StyloStatus::CallbackFailed)?;
        record.data.borrow_mut().set_styles(resolved);
        let revision = match self.layout_styles.get(&node_id) {
            Some((previous, revision)) if same_layout_values(previous, &style) => *revision,
            _ => self.invalidation_generation,
        };
        self.layout_styles.insert(node_id, (style.clone(), revision));
        self.computed_styles.insert(node_id, style.clone());
        self.computed_style_revisions.insert(node_id, revision);
        Ok(style)
    }

    fn style_scope_for_node(&mut self, node_id: u64) -> Result<u64, StyloStatus> {
        let mut current = node_id;
        for _ in 0..4096 {
            let parent_id = self
                .ensure_node_record(current)
                .ok_or(StyloStatus::CallbackFailed)?
                .info
                .parent_id;
            if parent_id == 0 {
                return Ok(0);
            }
            let parent = self
                .ensure_node_record(parent_id)
                .ok_or(StyloStatus::CallbackFailed)?;
            if parent.info.kind == dom_adapter::NODE_KIND_SHADOW_ROOT {
                return Ok(parent.info.node_id);
            }
            current = parent_id;
        }
        Err(StyloStatus::CallbackFailed)
    }

    fn serialize_pseudo_property(
        &mut self,
        engine_ptr: *mut StyloEngine,
        node_id: u64,
        pseudo: StyloSlice,
        property: StyloSlice,
        out: *mut u8,
        capacity: usize,
        written: *mut usize,
    ) -> StyloStatus {
        let pseudo_name = match pseudo.as_str() {
            Ok(value) => value.trim(),
            Err(status) => return self.error(status, "pseudo-element is not UTF-8"),
        };
        let pseudo = match pseudo_name.to_ascii_lowercase().as_str() {
            ":before" | "::before" => PseudoElement::Before,
            ":after" | "::after" => PseudoElement::After,
            ":first-letter" | "::first-letter" => PseudoElement::FirstLetter,
            ":first-line" | "::first-line" => PseudoElement::FirstLine,
            ":selection" | "::selection" => PseudoElement::Selection,
            ":marker" | "::marker" => PseudoElement::Marker,
            _ => return self.error(StyloStatus::Unsupported, "unsupported pseudo-element"),
        };
        if let Err(status) = self.resolve_node_style(engine_ptr, node_id) {
            return self.error(status, "pseudo style resolution failed");
        }
        let property = match property.as_str() {
            Ok(value) if !value.is_empty() => value,
            Ok(_) => return self.error(StyloStatus::InvalidArgument, "property is empty"),
            Err(status) => return self.error(status, "property is not UTF-8"),
        };
        let property_id = match PropertyId::parse_enabled_for_all_content(property) {
            Ok(property_id) => property_id,
            Err(()) => return self.error(StyloStatus::ParseError, "unknown property"),
        };
        let style = self
            .node_records
            .get(&node_id)
            .map(|record| record.data.borrow().styles.pseudos.get(&pseudo).cloned())
            .flatten();
        let Some(style) = style else {
            if !self.node_records.contains_key(&node_id) {
                return self.error(StyloStatus::CallbackFailed, "pseudo node is missing");
            }
            return self.error(
                StyloStatus::Unsupported,
                "pseudo-element has no computed style",
            );
        };
        let serialized = match stylist_store::StylistStore::serialize_computed_property(&style, &property_id) {
            Ok(value) => value,
            Err(status) => return self.error(status, "cannot serialize computed pseudo property"),
        };
        let status = copy_buffer(serialized.as_bytes(), out, capacity, written);
        if status != StyloStatus::Ok {
            return self.error(status, "pseudo property output buffer is too small");
        }
        self.last_error.clear();
        StyloStatus::Ok
    }

    fn query_computed_boolean(
        &mut self,
        engine_ptr: *mut StyloEngine,
        node_id: u64,
        property: &str,
        predicate: impl FnOnce(&str) -> bool,
    ) -> Result<bool, StyloStatus> {
        let computed = self.resolve_node_style(engine_ptr, node_id)?;
        let property_id = PropertyId::parse_enabled_for_all_content(property)
            .map_err(|()| StyloStatus::ParseError)?;
        let serialized =
            stylist_store::StylistStore::serialize_computed_property(&computed, &property_id)?;
        Ok(predicate(serialized.trim()))
    }

    fn flush_styles(
        &mut self,
        engine_ptr: *mut StyloEngine,
        nodes: &[u64],
    ) -> Result<usize, StyloStatus> {
        self.apply_pending_dom_invalidations();
        for stylist in self.stylists.values_mut() {
            stylist.flush();
        }
        let mut changed = 0;
        for node_id in nodes {
            self.resolve_node_style(engine_ptr, *node_id)?;
            changed += 1;
        }
        Ok(changed)
    }

    fn copied_node_bytes(info: &StyloNodeInfo) -> u64 {
        info.tag_name.len as u64
            + info.namespace_name.len as u64
            + info.id.len as u64
            + info.classes.len as u64
            + info.style.len as u64
            + info.attribute_names.len as u64
    }

    fn sync_node(&mut self, node: *const c_void, out: Option<*mut StyloNodeInfo>) -> StyloStatus {
        if node.is_null() {
            return self.error(StyloStatus::NullPointer, "node is null");
        }
        let callback = match self.callbacks.read_node {
            Some(callback) => callback,
            None => return self.error(StyloStatus::CallbackMissing, "read_node is unset"),
        };
        self.end_read_epoch();
        let mut local_info = StyloNodeInfo::default();
        let info = out.unwrap_or(&mut local_info as *mut StyloNodeInfo);
        let status = unsafe { callback(self.callbacks.ctx, node, info) };
        if status != StyloStatus::Ok {
            return self.error(status, "read_node callback failed");
        }
        if unsafe { (*info).node_id } == 0 {
            return self.error(StyloStatus::InvalidArgument, "callback returned node_id 0");
        }
        self.metrics.copied_bytes = self
            .metrics
            .copied_bytes
            .wrapping_add(Self::copied_node_bytes(unsafe { &*info }));
        if self
            .ensure_node_record_mut(unsafe { (*info).node_id })
            .is_none()
        {
            return self.error(StyloStatus::CallbackFailed, "node metadata is invalid");
        }
        self.last_error.clear();
        StyloStatus::Ok
    }

    fn serialize_specified_property(
        &mut self,
        property: StyloSlice,
        value: StyloSlice,
        out: *mut u8,
        capacity: usize,
        written: *mut usize,
    ) -> StyloStatus {
        let property = match property.as_str() {
            Ok(property) if !property.is_empty() => property,
            Ok(_) => return self.error(StyloStatus::InvalidArgument, "property is empty"),
            Err(status) => return self.error(status, "property is not UTF-8"),
        };
        let value = match value.as_str() {
            Ok(value) => value,
            Err(status) => return self.error(status, "value is not UTF-8"),
        };
        let property_id = match PropertyId::parse_enabled_for_all_content(property) {
            Ok(property_id) => property_id,
            Err(()) => return self.error(StyloStatus::ParseError, "unknown property"),
        };
        let declaration = format!("{property}: {value}");
        let block = parse_style_attribute(
            &declaration,
            &self.url_data,
            None,
            QuirksMode::NoQuirks,
            CssRuleType::Style,
        );
        if block.is_empty() {
            return self.error(StyloStatus::ParseError, "invalid property value");
        }
        let mut serialized = String::new();
        if block
            .property_value_to_css(&property_id, &mut serialized)
            .is_err()
        {
            return self.error(StyloStatus::Panic, "Stylo property serialization failed");
        }
        if serialized.is_empty() {
            return self.error(StyloStatus::ParseError, "property was not retained");
        }
        let status = copy_buffer(serialized.as_bytes(), out, capacity, written);
        if status != StyloStatus::Ok {
            return self.error(status, "property output buffer is too small");
        }
        self.last_error.clear();
        StyloStatus::Ok
    }
}

fn with_engine<T>(
    engine: *mut StyloEngine,
    f: impl FnOnce(&mut Engine) -> T,
) -> Result<T, StyloStatus> {
    if engine.is_null() {
        return Err(StyloStatus::NullPointer);
    }
    catch_unwind(AssertUnwindSafe(|| unsafe {
        (*engine).inner.metrics.ffi_calls = (*engine).inner.metrics.ffi_calls.wrapping_add(1);
        // The DOM may have changed since the previous call.
        if (*engine).inner.read_batch_depth == 0 {
            (*engine).inner.refresh_read_epoch();
        }
        f(&mut (*engine).inner)
    }))
    .map_err(|_| StyloStatus::Panic)
}

fn copy_buffer(bytes: &[u8], out: *mut u8, capacity: usize, written: *mut usize) -> StyloStatus {
    if written.is_null() {
        return StyloStatus::NullPointer;
    }
    unsafe { *written = bytes.len() };
    if bytes.is_empty() {
        return StyloStatus::Ok;
    }
    if out.is_null() {
        return StyloStatus::NullPointer;
    }
    if capacity < bytes.len() {
        return StyloStatus::BufferTooSmall;
    }
    unsafe { ptr::copy_nonoverlapping(bytes.as_ptr(), out, bytes.len()) };
    StyloStatus::Ok
}

#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_abi_version() -> u32 {
    ABI_VERSION
}

#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_new(
    callbacks: *const StyloDomCallbacks,
    out_engine: *mut *mut StyloEngine,
) -> StyloStatus {
    catch_unwind(AssertUnwindSafe(|| {
        if callbacks.is_null() || out_engine.is_null() {
            return StyloStatus::NullPointer;
        }
        let callbacks = unsafe { *callbacks };
        let engine = Box::new(StyloEngine {
            inner: Engine::new(callbacks),
        });
        unsafe { *out_engine = Box::into_raw(engine) };
        StyloStatus::Ok
    }))
    .unwrap_or(StyloStatus::Panic)
}

#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_destroy(engine: *mut StyloEngine) -> StyloStatus {
    if engine.is_null() {
        return StyloStatus::NullPointer;
    }
    catch_unwind(AssertUnwindSafe(|| unsafe { drop(Box::from_raw(engine)) }))
        .map(|_| StyloStatus::Ok)
        .unwrap_or(StyloStatus::Panic)
}

#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_replace_stylesheets(
    engine: *mut StyloEngine,
    inputs: *const StyloStylesheetInput,
    count: usize,
) -> StyloStatus {
    match with_engine(engine, |inner| {
        if count != 0 && inputs.is_null() {
            return inner.error(StyloStatus::NullPointer, "inputs is null");
        }
        let inputs = if count == 0 {
            &[]
        } else {
            unsafe { std::slice::from_raw_parts(inputs, count) }
        };
        match inner.replace_stylesheets(inputs) {
            Ok(()) => {
                inner.last_error.clear();
                StyloStatus::Ok
            }
            Err(status) => inner.error(status, "stylesheet replacement rejected"),
        }
    }) {
        Ok(status) | Err(status) => status,
    }
}

#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_invalidate_stylesheets(
    engine: *mut StyloEngine,
) -> StyloStatus {
    match with_engine(engine, |inner| {
        inner.invalidate_stylesheets();
        StyloStatus::Ok
    }) {
        Ok(status) | Err(status) => status,
    }
}

#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_sync_node(
    engine: *mut StyloEngine,
    node: *const c_void,
) -> StyloStatus {
    match with_engine(engine, |inner| inner.sync_node(node, None)) {
        Ok(status) | Err(status) => status,
    }
}

/// Invalidate computed styles for one authoritative DOM mutation without
/// rebuilding stylesheet parsing/cascade state. The node pointer is the
/// stable Koko node identity, not an owned Rust DOM node.
#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_invalidate_dom(
    engine: *mut StyloEngine,
    node: *const c_void,
    kind: u32,
) -> StyloStatus {
    match with_engine(engine, |inner| inner.invalidate_dom(node, kind)) {
        Ok(status) | Err(status) => status,
    }
}

#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_reset_document(engine: *mut StyloEngine) -> StyloStatus {
    match with_engine(engine, |inner| {
        inner.reset_document();
        StyloStatus::Ok
    }) {
        Ok(status) | Err(status) => status,
    }
}

/// Report whether a node's cached computed style was invalidated and the
/// independent revision at which it was resolved. The revision is separate
/// from cache membership so the Zig layout projection can detect a newly
/// created Taffy node or a projection that lagged behind Stylo.
#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_node_needs_restyle(
    engine: *mut StyloEngine,
    node_id: u64,
    generation: u64,
    out_value: *mut u8,
    out_revision: *mut u64,
) -> StyloStatus {
    match with_engine(engine, |inner| {
        if node_id == 0 || out_value.is_null() || out_revision.is_null() {
            return inner.error(StyloStatus::InvalidArgument, "node or output is invalid");
        }
        if generation == 0 {
            return inner.error(StyloStatus::InvalidArgument, "generation is zero");
        }
        match inner.node_needs_restyle(node_id) {
            Ok((needs_restyle, revision)) => {
                unsafe { *out_value = u8::from(needs_restyle) };
                unsafe { *out_revision = revision };
                inner.last_error.clear();
                StyloStatus::Ok
            }
            Err(status) => inner.error(status, "cannot inspect computed-style cache"),
        }
    }) {
        Ok(status) | Err(status) => status,
    }
}

/// Read one authoritative node into caller-owned storage without retaining a
/// Rust-side DOM mirror.
#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_sync_node_info(
    engine: *mut StyloEngine,
    node: *const c_void,
    out: *mut StyloNodeInfo,
) -> StyloStatus {
    match with_engine(engine, |inner| {
        if out.is_null() {
            return inner.error(StyloStatus::NullPointer, "out is null");
        }
        inner.sync_node(node, Some(out))
    }) {
        Ok(status) | Err(status) => status,
    }
}

#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_invalidation_generation(
    engine: *const StyloEngine,
    out_generation: *mut u64,
) -> StyloStatus {
    catch_unwind(AssertUnwindSafe(|| {
        if engine.is_null() || out_generation.is_null() {
            return StyloStatus::NullPointer;
        }
        unsafe { *out_generation = (*engine).inner.invalidation_generation };
        StyloStatus::Ok
    }))
    .unwrap_or(StyloStatus::Panic)
}

/// Open (non-zero) or close a batch of queries during which the caller does not
/// change the DOM, so each node is read at most once. Batches nest.
#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_set_read_batch(
    engine: *mut StyloEngine,
    open: u8,
) -> StyloStatus {
    match with_engine(engine, |inner| {
        inner.set_read_batch(open != 0);
        StyloStatus::Ok
    }) {
        Ok(status) => status,
        Err(status) => status,
    }
}

#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_metrics(
    engine: *const StyloEngine,
    out_metrics: *mut StyloMetrics,
) -> StyloStatus {
    catch_unwind(AssertUnwindSafe(|| {
        if engine.is_null() || out_metrics.is_null() {
            return StyloStatus::NullPointer;
        }
        unsafe { *out_metrics = (*engine).inner.metrics };
        StyloStatus::Ok
    }))
    .unwrap_or(StyloStatus::Panic)
}

#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_flush_styles(
    engine: *mut StyloEngine,
    nodes: *const u64,
    node_count: usize,
    out_result: *mut StyloFlushResult,
) -> StyloStatus {
    match with_engine(engine, |inner| {
        if node_count != 0 && nodes.is_null() {
            return inner.error(StyloStatus::NullPointer, "nodes is null");
        }
        if out_result.is_null() {
            return inner.error(StyloStatus::NullPointer, "out_result is null");
        }
        let node_slice = if node_count == 0 {
            &[]
        } else {
            unsafe { std::slice::from_raw_parts(nodes, node_count) }
        };
        let changed_node_count = match inner.flush_styles(engine, node_slice) {
            Ok(count) => count,
            Err(status) => return inner.error(status, "style flush requires DOM traversal"),
        };
        unsafe {
            *out_result = StyloFlushResult {
                invalidation_generation: inner.invalidation_generation,
                changed_node_count,
            };
        }
        inner.last_error.clear();
        StyloStatus::Ok
    }) {
        Ok(status) | Err(status) => status,
    }
}

#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_serialize_property(
    engine: *mut StyloEngine,
    node_id: u64,
    property: StyloSlice,
    out: *mut u8,
    capacity: usize,
    written: *mut usize,
) -> StyloStatus {
    match with_engine(engine, |inner| {
        if node_id == 0 {
            return inner.error(StyloStatus::InvalidArgument, "node_id is zero");
        }
        if property.as_str().is_err() {
            return inner.error(StyloStatus::InvalidUtf8, "property is not UTF-8");
        }
        if written.is_null() {
            return inner.error(StyloStatus::NullPointer, "written is null");
        }
        let property = match property.as_str() {
            Ok(property) => property,
            Err(status) => return inner.error(status, "property is not UTF-8"),
        };
        let property_id = match PropertyId::parse_enabled_for_all_content(property) {
            Ok(property_id) => property_id,
            Err(()) => return inner.error(StyloStatus::ParseError, "unknown property"),
        };
        let computed = match inner.resolve_node_style(engine, node_id) {
            Ok(style) => style,
            Err(status) => return inner.error(status, "computed style resolution failed"),
        };
        let serialized = match stylist_store::StylistStore::serialize_computed_property(&computed, &property_id) {
            Ok(value) => value,
            Err(status) => return inner.error(status, "cannot serialize computed property"),
        };
        let status = copy_buffer(serialized.as_bytes(), out, capacity, written);
        if status != StyloStatus::Ok {
            return inner.error(status, "computed property output buffer is too small");
        }
        inner.last_error.clear();
        StyloStatus::Ok
    }) {
        Ok(status) | Err(status) => status,
    }
}

#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_query_visibility(
    engine: *mut StyloEngine,
    node_id: u64,
    _generation: u64,
    out_value: *mut u8,
) -> StyloStatus {
    match with_engine(engine, |inner| {
        if out_value.is_null() {
            return inner.error(StyloStatus::NullPointer, "out_value is null");
        }
        let hidden = match inner.query_computed_boolean(engine, node_id, "visibility", |value| {
            value.eq_ignore_ascii_case("hidden") || value.eq_ignore_ascii_case("collapse")
        }) {
            Ok(value) => value,
            Err(status) => return inner.error(status, "visibility resolution failed"),
        };
        unsafe { *out_value = u8::from(hidden) };
        inner.last_error.clear();
        StyloStatus::Ok
    }) {
        Ok(status) | Err(status) => status,
    }
}

#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_query_pointer_events(
    engine: *mut StyloEngine,
    node_id: u64,
    _generation: u64,
    out_value: *mut u8,
) -> StyloStatus {
    match with_engine(engine, |inner| {
        if out_value.is_null() {
            return inner.error(StyloStatus::NullPointer, "out_value is null");
        }
        let blocked =
            match inner.query_computed_boolean(engine, node_id, "pointer-events", |value| {
                value.eq_ignore_ascii_case("none")
            }) {
                Ok(value) => value,
                Err(status) => return inner.error(status, "pointer-events resolution failed"),
            };
        unsafe { *out_value = u8::from(blocked) };
        inner.last_error.clear();
        StyloStatus::Ok
    }) {
        Ok(status) | Err(status) => status,
    }
}

#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_serialize_pseudo_property(
    engine: *mut StyloEngine,
    node_id: u64,
    pseudo: StyloSlice,
    property: StyloSlice,
    out: *mut u8,
    capacity: usize,
    written: *mut usize,
) -> StyloStatus {
    match with_engine(engine, |inner| {
        if node_id == 0 {
            return inner.error(StyloStatus::InvalidArgument, "node_id is zero");
        }
        if written.is_null() {
            return inner.error(StyloStatus::NullPointer, "written is null");
        }
        inner.serialize_pseudo_property(engine, node_id, pseudo, property, out, capacity, written)
    }) {
        Ok(status) | Err(status) => status,
    }
}

/// Parse and canonicalize one specified property value through Stylo's CSSOM
/// declaration parser. This is intentionally separate from computed-style
/// serialization, which reads the callback-backed computed style.
#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_serialize_specified_property(
    engine: *mut StyloEngine,
    property: StyloSlice,
    value: StyloSlice,
    out: *mut u8,
    capacity: usize,
    written: *mut usize,
) -> StyloStatus {
    match with_engine(engine, |inner| {
        inner.serialize_specified_property(property, value, out, capacity, written)
    }) {
        Ok(status) | Err(status) => status,
    }
}

/// Return the number of parsed stylesheet objects retained by the engine.
#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_stylesheet_count(
    engine: *const StyloEngine,
    out_count: *mut usize,
) -> StyloStatus {
    catch_unwind(AssertUnwindSafe(|| {
        if engine.is_null() || out_count.is_null() {
            return StyloStatus::NullPointer;
        }
        unsafe { *out_count = (*engine).inner.stylesheet_count() };
        StyloStatus::Ok
    }))
    .unwrap_or(StyloStatus::Panic)
}

/// Return the number of top-level Stylo rules in one retained stylesheet.
#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_stylesheet_rule_count(
    engine: *const StyloEngine,
    sheet_id: u64,
    out_count: *mut usize,
) -> StyloStatus {
    catch_unwind(AssertUnwindSafe(|| {
        if engine.is_null() || out_count.is_null() || sheet_id == 0 {
            return StyloStatus::NullPointer;
        }
        unsafe { *out_count = (*engine).inner.stylesheet_rule_count(sheet_id) };
        StyloStatus::Ok
    }))
    .unwrap_or(StyloStatus::Panic)
}

#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_last_error(
    engine: *const StyloEngine,
    out: *mut u8,
    capacity: usize,
    written: *mut usize,
) -> StyloStatus {
    catch_unwind(AssertUnwindSafe(|| {
        if engine.is_null() {
            return StyloStatus::NullPointer;
        }
        copy_buffer(
            unsafe { (*engine).inner.last_error.as_bytes() },
            out,
            capacity,
            written,
        )
    }))
    .unwrap_or(StyloStatus::Panic)
}

#[cfg(test)]
mod tests {
    use super::*;

    unsafe extern "C" fn read_node(
        _ctx: *mut c_void,
        _node: *const c_void,
        out: *mut StyloNodeInfo,
    ) -> StyloStatus {
        unsafe { (*out).node_id = 7 };
        StyloStatus::Ok
    }

    unsafe extern "C" fn read_node_tree(
        _ctx: *mut c_void,
        node: *const c_void,
        out: *mut StyloNodeInfo,
    ) -> StyloStatus {
        let node_id = node as usize as u64;
        let (tag, parent) = if node_id == 1 {
            (b"main" as &[u8], 0)
        } else {
            (b"div" as &[u8], 1)
        };
        let id = if node_id == 2 {
            b"stylo-target" as &[u8]
        } else {
            &[]
        };
        let inline = if node_id == 2 {
            b"color: blue" as &[u8]
        } else {
            &[]
        };
        let attribute_names = if node_id == 2 {
            b"data-kind\0" as &[u8]
        } else {
            &[]
        };
        let namespace = b"http://www.w3.org/1999/xhtml";
        unsafe {
            (*out).node_id = node_id;
            (*out).parent_id = parent;
            (*out).kind = dom_adapter::NODE_KIND_ELEMENT;
            (*out).tag_name = StyloSlice {
                ptr: tag.as_ptr(),
                len: tag.len(),
            };
            (*out).id = StyloSlice {
                ptr: if id.is_empty() {
                    ptr::null()
                } else {
                    id.as_ptr()
                },
                len: id.len(),
            };
            (*out).namespace_name = StyloSlice {
                ptr: namespace.as_ptr(),
                len: namespace.len(),
            };
            (*out).style = StyloSlice {
                ptr: if inline.is_empty() {
                    ptr::null()
                } else {
                    inline.as_ptr()
                },
                len: inline.len(),
            };
            (*out).attribute_names = StyloSlice {
                ptr: if attribute_names.is_empty() {
                    ptr::null()
                } else {
                    attribute_names.as_ptr()
                },
                len: attribute_names.len(),
            };
        }
        StyloStatus::Ok
    }

    unsafe extern "C" fn read_attr_tree(
        _ctx: *mut c_void,
        _node: *const c_void,
        name: StyloSlice,
        _namespace: StyloSlice,
        out: *mut StyloSlice,
    ) -> StyloStatus {
        let Ok(name) = name.as_str() else {
            return StyloStatus::InvalidUtf8;
        };
        if name != "data-kind" {
            unsafe { *out = StyloSlice::default() };
            return StyloStatus::Ok;
        }
        let value = b"primary";
        unsafe {
            *out = StyloSlice {
                ptr: value.as_ptr(),
                len: value.len(),
            };
        }
        StyloStatus::Ok
    }

    fn callbacks() -> StyloDomCallbacks {
        StyloDomCallbacks {
            ctx: ptr::null_mut(),
            read_node: Some(read_node),
            read_attr: None,
            dom_version: None,
        }
    }

    fn tree_callbacks() -> StyloDomCallbacks {
        StyloDomCallbacks {
            ctx: ptr::null_mut(),
            read_node: Some(read_node_tree),
            read_attr: Some(read_attr_tree),
            dom_version: None,
        }
    }

    fn assert_computed_properties(css: &str, node_id: u64, properties: &[(&str, &str)]) {
        let mut engine = StyloEngine {
            inner: Engine::new(tree_callbacks()),
        };
        let input = StyloStylesheetInput {
            sheet_id: 1,
            scope_id: 0,
            origin: StyloStylesheetOrigin::Author,
            enabled: 1,
            reserved: [0; 7],
            media: StyloSlice { ptr: std::ptr::null(), len: 0 },
            css: StyloSlice {
                ptr: css.as_ptr(),
                len: css.len(),
            },
        };
        assert_eq!(
            koko_stylo_engine_replace_stylesheets(&mut engine, &input, 1),
            StyloStatus::Ok
        );
        for &(property, expected) in properties {
            let mut output = [0u8; 128];
            let mut written = 0;
            let status = koko_stylo_engine_serialize_property(
                &mut engine,
                node_id,
                StyloSlice {
                    ptr: property.as_ptr(),
                    len: property.len(),
                },
                output.as_mut_ptr(),
                output.len(),
                &mut written,
            );
            assert_eq!(status, StyloStatus::Ok, "{property}");
            assert_eq!(&output[..written], expected.as_bytes(), "{property}");
        }
    }

    #[test]
    fn computes_animation_and_transition_properties() {
        assert_computed_properties(
            "* { animation: spin 2s 1s 3; transition: opacity 250ms ease 50ms, width 1s }",
            2,
            &[
                ("animation-name", "spin"),
                ("animation-duration", "2s"),
                ("animation-delay", "1s"),
                ("animation-iteration-count", "3"),
                ("transition-property", "opacity, width"),
                ("transition-duration", "0.25s, 1s"),
                ("transition-delay", "0.05s, 0s"),
            ],
        );
    }

    fn assert_computed_properties_ok(css: &str, node_id: u64, properties: &[&str]) {
        let mut engine = StyloEngine {
            inner: Engine::new(tree_callbacks()),
        };
        let input = StyloStylesheetInput {
            sheet_id: 1,
            scope_id: 0,
            origin: StyloStylesheetOrigin::Author,
            enabled: 1,
            reserved: [0; 7],
            media: StyloSlice { ptr: std::ptr::null(), len: 0 },
            css: StyloSlice {
                ptr: css.as_ptr(),
                len: css.len(),
            },
        };
        assert_eq!(
            koko_stylo_engine_replace_stylesheets(&mut engine, &input, 1),
            StyloStatus::Ok
        );
        for &property in properties {
            let mut output = [0u8; 512];
            let mut written = 0;
            let status = koko_stylo_engine_serialize_property(
                &mut engine,
                node_id,
                StyloSlice {
                    ptr: property.as_ptr(),
                    len: property.len(),
                },
                output.as_mut_ptr(),
                output.len(),
                &mut written,
            );
            assert_eq!(status, StyloStatus::Ok, "{property}");
            assert!(written > 0, "{property} serialized to an empty value");
        }
    }

    #[test]
    fn serializes_common_computed_shorthands() {
        assert_computed_properties_ok(
            "* { overflow: hidden scroll; font: italic small-caps 700 16px/1.5 Arial; }",
            2,
            &["overflow", "font"],
        );
    }

    #[test]
    fn serializes_grid_tracks_and_placement() {
        assert_computed_properties(
            "",
            2,
            &[
                ("grid-template-columns", "none"),
                ("grid-template-rows", "none"),
                ("grid-column", "auto"),
                ("grid-row", "auto"),
                ("grid-area", "auto"),
            ],
        );
        assert_computed_properties(
            "main { font-size: 10px; grid-template-columns: [start] 2em minmax(min-content, 1fr);
                    grid-template-rows: auto max-content 25%; }
             div { grid-template-columns: inherit; grid-template-rows: inherit;
                   grid-area: 2 / named / span 3; grid-column-end: 4;
                   row-gap: 5px; column-gap: 8px; }",
            2,
            &[
                ("grid-template-columns", "[start] 20px minmax(min-content, 1fr)"),
                ("grid-template-rows", "auto max-content 25%"),
                ("row-gap", "5px"),
                ("column-gap", "8px"),
                (
                    "grid-template",
                    "auto max-content 25% / [start] 20px minmax(min-content, 1fr)",
                ),
                ("gap", "5px 8px"),
                ("grid-column", "named / 4"),
                ("grid-row", "2 / span 3"),
                ("grid-area", "2 / named / span 3 / 4"),
            ],
        );
        assert_computed_properties("div { grid-area: named }", 2, &[("grid-area", "named")]);
    }

    #[test]
    fn serializes_writing_mode_and_vertical_align() {
        assert_computed_properties("", 2, &[
            ("writing-mode", "horizontal-tb"),
            ("vertical-align", "baseline"),
        ]);
        // A shorthand applied to the element itself, rather than inherited
        // from its parent, must serialize the computed alignment.
        assert_computed_properties(
            "div { vertical-align: top; }",
            2,
            &[("vertical-align", "top")],
        );
        assert_computed_properties(
            "main { writing-mode: vertical-rl; } div { vertical-align: middle; }",
            2,
            &[("writing-mode", "vertical-rl"), ("vertical-align", "middle")],
        );
        assert_computed_properties(
            "main { writing-mode: vertical-rl; } div { writing-mode: vertical-lr; vertical-align: bottom; }",
            2,
            &[("writing-mode", "vertical-lr"), ("vertical-align", "bottom")],
        );
        assert_computed_properties(
            "main { writing-mode: vertical-lr; vertical-align: top; } div { writing-mode: horizontal-tb; }",
            2,
            &[("writing-mode", "horizontal-tb"), ("vertical-align", "baseline")],
        );
        assert_computed_properties(
            "main { font-size: 10px; } div { vertical-align: 2em; }",
            2,
            &[("vertical-align", "20px")],
        );
    }

    #[test]
    fn serializes_inherited_css_text_values() {
        assert_computed_properties(
            "",
            2,
            &[
                ("hyphens", "manual"),
                ("text-justify", "auto"),
                ("text-wrap", "wrap"),
                ("text-wrap-mode", "wrap"),
                ("text-wrap-style", "auto"),
                ("white-space", "normal"),
                ("white-space-collapse", "collapse"),
            ],
        );
        assert_computed_properties(
            "main { hyphens: none; text-justify: inter-character;
                    text-wrap-style: balance; white-space: pre-wrap; }",
            2,
            &[
                ("hyphens", "none"),
                ("text-justify", "inter-character"),
                ("text-wrap", "balance"),
                ("text-wrap-mode", "wrap"),
                ("text-wrap-style", "balance"),
                ("white-space", "pre-wrap"),
                ("white-space-collapse", "preserve"),
            ],
        );
        assert_computed_properties(
            "main { text-wrap: nowrap }",
            2,
            &[("text-wrap", "nowrap"), ("white-space", "nowrap")],
        );
    }

    #[test]
    fn replacement_is_atomic_and_generation_bumps_once() {
        let mut engine = Engine::new(callbacks());
        let css = b"div { color: red }";
        let input = StyloStylesheetInput {
            sheet_id: 1,
            scope_id: 0,
            origin: StyloStylesheetOrigin::Author,
            enabled: 1,
            reserved: [0; 7],
            media: StyloSlice { ptr: std::ptr::null(), len: 0 },
            css: StyloSlice {
                ptr: css.as_ptr(),
                len: css.len(),
            },
        };
        assert_eq!(engine.replace_stylesheets(&[input]), Ok(()));
        assert_eq!(engine.stylesheet_count(), 1);
        assert_eq!(engine.invalidation_generation, 1);
    }

    #[test]
    fn selector_level4_features_are_parsed_by_stylo() {
        let mut engine = Engine::new(tree_callbacks());
        let css = b".card:has(> :is(.a, .b)) p { color: red } \
                    li:nth-child(2n of .x) { color: blue }";
        let input = StyloStylesheetInput {
            sheet_id: 1,
            scope_id: 0,
            origin: StyloStylesheetOrigin::Author,
            enabled: 1,
            reserved: [0; 7],
            media: StyloSlice { ptr: std::ptr::null(), len: 0 },
            css: StyloSlice {
                ptr: css.as_ptr(),
                len: css.len(),
            },
        };

        // Both selectors must be accepted by Stylo's stylesheet parser. The
        // DOM adapter remains the sole source of matching nodes; this test is
        // deliberately not backed by a second Rust DOM.
        assert_eq!(engine.replace_stylesheets(&[input]), Ok(()));
        assert_eq!(engine.stylesheet_count(), 1);
    }

    #[test]
    fn sync_reads_authoritative_callback() {
        let mut engine = Engine::new(callbacks());
        assert_eq!(
            engine.sync_node(1usize as *const c_void, None),
            StyloStatus::Ok
        );
        assert_eq!(engine.invalidation_generation, 0);
    }

    #[test]
    fn dom_invalidation_preserves_stylesheet_store() {
        let mut engine = StyloEngine {
            inner: Engine::new(tree_callbacks()),
        };
        let css = b"div { color: red }";
        let input = StyloStylesheetInput {
            sheet_id: 1,
            scope_id: 0,
            origin: StyloStylesheetOrigin::Author,
            enabled: 1,
            reserved: [0; 7],
            media: StyloSlice { ptr: std::ptr::null(), len: 0 },
            css: StyloSlice {
                ptr: css.as_ptr(),
                len: css.len(),
            },
        };
        assert_eq!(
            koko_stylo_engine_replace_stylesheets(&mut engine, &input, 1),
            StyloStatus::Ok
        );
        assert_eq!(engine.inner.stylesheet_count(), 1);
        let nodes = [2u64];
        let mut result = StyloFlushResult::default();
        assert_eq!(
            koko_stylo_engine_flush_styles(&mut engine, nodes.as_ptr(), 1, &mut result),
            StyloStatus::Ok
        );
        let mut needs_restyle = 0xff;
        let mut computed_revision = u64::MAX;
        assert_eq!(
            koko_stylo_engine_node_needs_restyle(
                &mut engine,
                2,
                1,
                &mut needs_restyle,
                &mut computed_revision,
            ),
            StyloStatus::Ok
        );
        assert_eq!(needs_restyle, 0);
        assert_eq!(computed_revision, engine.inner.invalidation_generation);
        assert_eq!(
            koko_stylo_engine_invalidate_dom(
                &mut engine,
                2usize as *const c_void,
                DOM_INVALIDATION_ATTRIBUTES,
            ),
            StyloStatus::Ok
        );
        let generation_before_flush = engine.inner.invalidation_generation;
        assert_eq!(engine.inner.stylesheet_count(), 1);
        assert_eq!(engine.inner.invalidation_generation, generation_before_flush);
        assert_eq!(
            koko_stylo_engine_node_needs_restyle(
                &mut engine,
                2,
                1,
                &mut needs_restyle,
                &mut computed_revision,
            ),
            StyloStatus::Ok
        );
        assert_eq!(needs_restyle, 1);
        assert_eq!(
            koko_stylo_engine_flush_styles(&mut engine, nodes.as_ptr(), 1, &mut result),
            StyloStatus::Ok
        );
        assert_eq!(
            koko_stylo_engine_node_needs_restyle(
                &mut engine,
                2,
                1,
                &mut needs_restyle,
                &mut computed_revision,
            ),
            StyloStatus::Ok
        );
        assert_eq!(needs_restyle, 0);
        assert_eq!(
            engine.inner.invalidation_generation,
            generation_before_flush.wrapping_add(1)
        );
        // Restyling to the same values keeps the revision.
        assert_eq!(computed_revision, generation_before_flush);
        assert_eq!(engine.inner.stylesheet_count(), 1);

        let mut revision_after = |css: &[u8]| {
            let input = StyloStylesheetInput {
                css: StyloSlice {
                    ptr: css.as_ptr(),
                    len: css.len(),
                },
                ..input
            };
            assert_eq!(
                koko_stylo_engine_replace_stylesheets(&mut engine, &input, 1),
                StyloStatus::Ok
            );
            assert_eq!(
                koko_stylo_engine_flush_styles(&mut engine, nodes.as_ptr(), 1, &mut result),
                StyloStatus::Ok
            );
            let mut needs_restyle = 0xff;
            let mut revision = u64::MAX;
            assert_eq!(
                koko_stylo_engine_node_needs_restyle(
                    &mut engine,
                    2,
                    1,
                    &mut needs_restyle,
                    &mut revision,
                ),
                StyloStatus::Ok
            );
            revision
        };
        // A new stylesheet that leaves layout values alone keeps it too.
        assert_eq!(revision_after(b"div { color: blue }"), generation_before_flush);
        // A layout value that changes moves it.
        assert_ne!(revision_after(b"div { width: 10px }"), generation_before_flush);
    }

    fn synthetic_record(
        node_id: u64,
        parent_id: u64,
        kind: u32,
        shadow_host_id: u64,
        shadow_root_id: u64,
    ) -> Box<dom_adapter::NodeRecord> {
        Box::new(
            dom_adapter::NodeRecord::new(StyloNodeInfo {
                node_id,
                parent_id,
                kind,
                shadow_host_id,
                shadow_root_id,
                ..StyloNodeInfo::default()
            })
            .expect("synthetic sidecar metadata is valid"),
        )
    }

    #[test]
    fn stylesheet_replacement_keeps_styles_no_changed_rule_reaches() {
        fn replace(engine: &mut Engine, css: &str) {
            let input = StyloStylesheetInput {
                sheet_id: 1,
                scope_id: 0,
                origin: StyloStylesheetOrigin::Author,
                enabled: 1,
                reserved: [0; 7],
            media: StyloSlice { ptr: std::ptr::null(), len: 0 },
                css: StyloSlice { ptr: css.as_ptr(), len: css.len() },
            };
            engine.replace_stylesheets(&[input]).unwrap();
        }
        let retained = |css: &str, media_changed: bool| {
            let mut engine = cached_tree("");
            let style = engine.computed_styles[&1].clone();
            replace(&mut engine, "div { color: red }");
            for id in [1, 2, 3, 4, 5, 8] {
                engine.computed_styles.insert(id, style.clone());
            }
            engine.node_records.get_mut(&3).unwrap().classes = vec!["x".into()];
            if media_changed {
                engine.media.width += 1.0;
            }
            engine.invalidate_stylesheets();
            replace(&mut engine, css);
            let mut retained: Vec<u64> = engine.computed_styles.keys().copied().collect();
            retained.sort_unstable();
            retained
        };
        // Node 3 carries the class; node 5 inherits from it.
        assert_eq!(retained("div { color: red } .x { color: blue }", false), [1, 2, 4, 8]);
        assert_eq!(retained("div { color: red }", false), [1, 2, 3, 4, 5, 8]);
        assert!(retained("div { color: red } * { color: blue }", false).is_empty());
        assert!(retained("div { color: red }", true).is_empty());
    }

    #[test]
    fn topology_walks_terminate_on_cycles_and_missing_records() {
        let mut engine = Engine::new(callbacks());
        engine.node_records.insert(
            1,
            synthetic_record(1, 2, dom_adapter::NODE_KIND_ELEMENT, 0, 0),
        );
        engine.node_records.insert(
            2,
            synthetic_record(2, 1, dom_adapter::NODE_KIND_ELEMENT, 0, 0),
        );
        let roots = HashSet::from([99]);
        // A cycle and a broken chain cannot prove independence.
        assert!(engine.is_within_any(1, &roots));
        engine.node_records.insert(
            3,
            synthetic_record(3, 98, dom_adapter::NODE_KIND_ELEMENT, 0, 0),
        );
        assert!(engine.is_within_any(3, &roots));
        assert_eq!(engine.invalidation_root(42, invalidation_bit(0)), None);
    }

    /// document 100 > html 1 > body 2 > (div 3 > span 5 > text 6), div 4.
    /// Shadow root 7 hangs off div 4 and holds element 8.
    fn cached_tree(css: &str) -> Engine {
        let mut resolver = StyloEngine {
            inner: Engine::new(tree_callbacks()),
        };
        let engine_ptr: *mut StyloEngine = &mut resolver;
        let style = resolver
            .inner
            .resolve_node_style(engine_ptr, 2)
            .expect("the callback tree resolves");

        let mut engine = Engine::new(callbacks());
        engine.dependencies = SelectorDependencies::default();
        engine.dependencies.scan(css);
        let text = 2;
        for (id, parent, kind, host, root) in [
            (100, 0, 0, 0, 0),
            (1, 100, dom_adapter::NODE_KIND_ELEMENT, 0, 0),
            (2, 1, dom_adapter::NODE_KIND_ELEMENT, 0, 0),
            (3, 2, dom_adapter::NODE_KIND_ELEMENT, 0, 0),
            (4, 2, dom_adapter::NODE_KIND_ELEMENT, 0, 7),
            (5, 3, dom_adapter::NODE_KIND_ELEMENT, 0, 0),
            (6, 5, text, 0, 0),
            (7, 0, dom_adapter::NODE_KIND_SHADOW_ROOT, 4, 0),
            (8, 7, dom_adapter::NODE_KIND_ELEMENT, 0, 0),
        ] {
            engine
                .node_records
                .insert(id, synthetic_record(id, parent, kind, host, root));
        }
        for id in [1, 2, 3, 4, 5, 8] {
            engine.computed_styles.insert(id, style.clone());
            engine.computed_style_revisions.insert(id, 0);
        }
        engine
    }

    fn retained_after(css: &str, node_id: u64, kind: u32) -> Vec<u64> {
        let mut engine = cached_tree(css);
        engine
            .pending_dom_invalidations
            .insert(node_id, invalidation_bit(kind));
        engine.apply_pending_dom_invalidations();
        let mut retained: Vec<u64> = engine.computed_styles.keys().copied().collect();
        retained.sort_unstable();
        retained
    }

    #[test]
    fn mutation_restyles_only_what_selectors_can_reach() {
        let plain = "div span { width: calc(1px + 2px) } a[class~=\"x + y\"] { content: '~' }";
        assert_eq!(
            retained_after(plain, 3, DOM_INVALIDATION_ATTRIBUTES),
            [1, 2, 4, 8]
        );
        assert_eq!(
            retained_after(plain, 6, DOM_INVALIDATION_SUBTREE),
            [1, 2, 3, 4, 8]
        );
        // A shadow tree inherits from its host.
        assert_eq!(
            retained_after(plain, 4, DOM_INVALIDATION_ATTRIBUTES),
            [1, 2, 3, 5]
        );
        assert_eq!(
            retained_after(plain, 42, DOM_INVALIDATION_NODE_REMOVED),
            [1, 2, 3, 4, 5, 8]
        );
        // Replacing the document's children leaves nothing to trust.
        assert!(retained_after(plain, 100, DOM_INVALIDATION_SUBTREE).is_empty());
    }

    #[test]
    fn sibling_selectors_widen_to_the_parent() {
        for css in [
            ".a + .b {}",
            "@media (min-width: 1px) { .a ~ .b {} }",
            "li:nth-child(1 of .a) {}",
        ] {
            assert_eq!(
                retained_after(css, 3, DOM_INVALIDATION_ATTRIBUTES),
                [1],
                "{css}"
            );
        }
        // Adding a child to body leaves body's own siblings alone.
        assert_eq!(
            retained_after(".a + .b {}", 3, DOM_INVALIDATION_SUBTREE),
            [1, 2, 4, 8]
        );
        assert_eq!(
            retained_after("div:empty + p {}", 3, DOM_INVALIDATION_SUBTREE),
            [1]
        );
    }

    /// The arguments of every `:has()` in `css`, taken together.
    fn has_arguments(css: &str) -> HasDependencies {
        let mut found = SelectorDependencies::default();
        found.scan(css);
        let mut all = HasDependencies::default();
        for rule in found.has {
            all.any |= rule.argument.any;
            all.names.extend(rule.argument.names);
            all.siblings.extend(rule.argument.siblings);
        }
        all
    }

    fn names(values: &[&str]) -> HashSet<String> {
        values.iter().map(|v| v.to_string()).collect()
    }

    #[test]
    fn has_arguments_reduce_to_names() {
        let has = has_arguments(".a:has(> .b c.d, [data-x=\"+\"] #e) .f:not(:has(iframe[src])) {}");
        assert!(has.keyed() && has.siblings.is_empty());
        assert_eq!(has.names.classes, names(&["b", "d"]));
        assert_eq!(has.names.attributes, names(&["data-x"]));
        assert_eq!(has.names.ids, names(&["e"]));
        assert_eq!(has.names.tags, names(&["iframe"]));

        let has = has_arguments(
            "p:has(+ br) {} p:has(>ol:first-child) {} p:has(.x:not([hidden], .y)) {} \
             p:has(li:nth-child(2n + 1)) {} p:has(.m ~ .n) {}",
        );
        assert!(has.keyed());
        assert_eq!(has.names.classes, names(&["x", "m", "n"]));
        assert_eq!(has.siblings.tags, names(&["br", "ol", "li"]));
        assert_eq!(has.siblings.classes, names(&["m", "n"]));

        for css in [
            "p:has(:first-child) {}",
            "p:has(.x:hover) {}",
            "p:has(.x:empty) {}",
            "p:has(:not(.x)) {}",
            "p:has(.a:not(.b .c)) {}",
            "p:has(li:nth-child(2 of .x)) {}",
            "p:has(*) {}",
            "p:has(.a\\:b) {}",
            "p:has([xml|lang]) {}",
            "p:has(svg|a) {}",
        ] {
            assert!(has_arguments(css).any, "{css}");
        }
    }

    #[test]
    fn has_rules_name_their_anchor() {
        let mut found = SelectorDependencies::default();
        found.scan(
            ".box .card:has(.b) p {} :is(.x li:has(details)) > y {} a:has(+ br) + i {} \
             .tree :has(.c) {} :is(:is(details) summary):hover:has(a) {} .q:not(:has(.r)) {}",
        );
        let classes = |rule: &Option<Names>| rule.as_ref().map(|n| n.classes.clone());
        let tags = |rule: &Option<Names>| rule.as_ref().map(|n| n.tags.clone());
        let rules = &found.has;
        assert_eq!(classes(&rules[0].anchor), Some(names(&["card"])));
        assert_eq!(classes(&rules[0].ancestor), Some(names(&["box"])));
        assert!(!rules[0].reaches_siblings && !rules[0].argument.adjacent);
        assert_eq!(tags(&rules[1].anchor), Some(names(&["li"])));
        assert_eq!(classes(&rules[1].ancestor), Some(names(&["x"])));
        assert!(rules[2].reaches_siblings && rules[2].argument.adjacent);
        assert!(rules[3].anchor.is_none());
        assert_eq!(classes(&rules[3].ancestor), Some(names(&["tree"])));
        assert_eq!(tags(&rules[4].anchor), Some(names(&["summary"])));
        assert_eq!(classes(&rules[5].anchor), Some(names(&["q"])));
    }

    #[test]
    fn has_restyles_only_below_the_anchors_of_a_change() {
        // 5 sits under 3; 4 is beside 3. The change is to 5.
        let retained = |css: &str| {
            let mut engine = cached_tree(css);
            engine.node_records.get_mut(&3).unwrap().classes = vec!["a".into()];
            engine.node_records.get_mut(&4).unwrap().classes = vec!["a".into()];
            engine
                .pending_dom_invalidations
                .insert(5, invalidation_bit(DOM_INVALIDATION_ATTRIBUTES));
            engine.apply_pending_dom_invalidations();
            let mut retained: Vec<u64> = engine.computed_styles.keys().copied().collect();
            retained.sort_unstable();
            retained
        };
        // Only the anchor above the change, not the one beside it.
        assert_eq!(retained(".a:has(:hover) {}"), [1, 2, 4, 8]);
        assert_eq!(retained(".none:has(:hover) {}"), [1, 2, 3, 4, 8]);
    }

    #[test]
    fn relational_selectors_restyle_everything() {
        // A `:has()` on nothing nameable can match the document element.
        assert!(retained_after(":has(:hover) {}", 6, DOM_INVALIDATION_SUBTREE).is_empty());
        assert!(retained_after(".a {}", 3, DOM_INVALIDATION_DOCUMENT).is_empty());
    }

    #[test]
    fn empty_cache_document_flush_reclaims_and_advances_once() {
        let mut engine = Engine::new(callbacks());
        engine.node_records.insert(
            9,
            synthetic_record(9, 0, dom_adapter::NODE_KIND_ELEMENT, 0, 0),
        );
        engine.pending_removed_nodes.insert(9);
        engine.pending_dom_invalidations.insert(9, DOM_INVALIDATION_DOCUMENT);
        let generation = engine.invalidation_generation;
        engine.apply_pending_dom_invalidations();
        assert!(engine.node_records.is_empty());
        assert!(engine.pending_dom_invalidations.is_empty());
        assert!(engine.pending_removed_nodes.is_empty());
        assert_eq!(engine.invalidation_generation, generation.wrapping_add(1));
        engine.apply_pending_dom_invalidations();
        assert_eq!(engine.invalidation_generation, generation.wrapping_add(1));
    }

    #[test]
    fn removed_records_reclaim_after_invalidation_without_pointer_probe() {
        let mut engine = Engine::new(tree_callbacks());
        engine.node_records.insert(
            9,
            synthetic_record(9, 1, dom_adapter::NODE_KIND_ELEMENT, 0, 0),
        );
        engine.pending_removed_nodes.insert(9);
        engine
            .pending_dom_invalidations
            .insert(9, DOM_INVALIDATION_NODE_REMOVED);
        engine.apply_pending_dom_invalidations();

        // The record is retained until the pending invalidation has consumed
        // its former topology, then reclaimed without probing its pointer.
        assert!(!engine.node_records.contains_key(&9));
        assert!(!engine.pending_removed_nodes.contains(&9));

        engine.reset_document();
        assert!(engine.node_records.is_empty());
        assert!(engine.pending_removed_nodes.is_empty());
    }

    #[test]
    fn reinsertion_clears_pending_removal_without_dropping_sidecar() {
        let mut engine = Engine::new(tree_callbacks());
        engine.node_records.insert(
            9,
            synthetic_record(9, 1, dom_adapter::NODE_KIND_ELEMENT, 0, 0),
        );
        engine.pending_removed_nodes.insert(9);
        assert_eq!(
            engine.invalidate_dom(
                9usize as *const c_void,
                DOM_INVALIDATION_NODE_INSERTED,
            ),
            StyloStatus::Ok
        );
        assert!(!engine.pending_removed_nodes.contains(&9));
        assert!(engine.node_records.contains_key(&9));
    }

    #[test]
    fn flush_without_nodes_builds_cascade_data() {
        let mut engine = StyloEngine {
            inner: Engine::new(callbacks()),
        };
        let mut result = StyloFlushResult::default();
        assert_eq!(
            koko_stylo_engine_flush_styles(&mut engine, ptr::null(), 0, &mut result),
            StyloStatus::Ok
        );
    }

    #[test]
    fn specified_property_serialization_uses_stylo() {
        let mut engine = StyloEngine {
            inner: Engine::new(callbacks()),
        };
        let property = b"margin";
        let value = b"1px 2px";
        let mut output = [0u8; 32];
        let mut written = 0;
        assert_eq!(
            koko_stylo_engine_serialize_specified_property(
                &mut engine,
                StyloSlice {
                    ptr: property.as_ptr(),
                    len: property.len(),
                },
                StyloSlice {
                    ptr: value.as_ptr(),
                    len: value.len(),
                },
                output.as_mut_ptr(),
                output.len(),
                &mut written,
            ),
            StyloStatus::Ok
        );
        assert_eq!(&output[..written], b"1px 2px");
    }

    #[test]
    fn a_batch_reads_each_node_once() {
        let mut engine = StyloEngine {
            inner: Engine::new(tree_callbacks()),
        };
        let css = b"main div { color: red } div.a { width: 1px }";
        let input = StyloStylesheetInput {
            sheet_id: 1,
            scope_id: 0,
            origin: StyloStylesheetOrigin::Author,
            enabled: 1,
            reserved: [0; 7],
            media: StyloSlice { ptr: std::ptr::null(), len: 0 },
            css: StyloSlice {
                ptr: css.as_ptr(),
                len: css.len(),
            },
        };
        assert_eq!(
            koko_stylo_engine_replace_stylesheets(&mut engine, &input, 1),
            StyloStatus::Ok
        );
        let query = |engine: &mut StyloEngine| {
            let property = "color";
            let mut output = [0u8; 64];
            let mut written = 0;
            let before = engine.inner.metrics.dom_reads;
            assert_eq!(
                koko_stylo_engine_serialize_property(
                    engine,
                    2,
                    StyloSlice {
                        ptr: property.as_ptr(),
                        len: property.len(),
                    },
                    output.as_mut_ptr(),
                    output.len(),
                    &mut written,
                ),
                StyloStatus::Ok
            );
            engine.inner.metrics.dom_reads - before
        };
        // The element and its parent, however often selectors look at them.
        assert_eq!(query(&mut engine), 2);
        // A cached style is answered without going back to the DOM.
        assert_eq!(query(&mut engine), 0);

        assert_eq!(koko_stylo_engine_set_read_batch(&mut engine, 1), StyloStatus::Ok);
        query(&mut engine);
        assert_eq!(query(&mut engine), 0);
        assert_eq!(
            koko_stylo_engine_invalidate_dom(
                &mut engine,
                2usize as *const c_void,
                DOM_INVALIDATION_ATTRIBUTES,
            ),
            StyloStatus::Ok
        );
        assert!(query(&mut engine) > 0, "a mutation ends the reuse");
        assert_eq!(engine.inner.metrics.evicted_styles, 1);
        assert_eq!(koko_stylo_engine_set_read_batch(&mut engine, 0), StyloStatus::Ok);
        assert_eq!(query(&mut engine), 0);
    }

    unsafe extern "C" fn read_version(ctx: *mut c_void) -> u64 {
        unsafe { *(ctx as *const u64) }
    }

    #[test]
    fn records_outlive_a_call_until_the_dom_version_moves() {
        let mut version = 1u64;
        let version_ptr = &mut version as *mut u64;
        let mut engine = StyloEngine {
            inner: Engine::new(StyloDomCallbacks {
                ctx: version_ptr.cast(),
                dom_version: Some(read_version),
                ..tree_callbacks()
            }),
        };
        let read = |engine: &mut StyloEngine| {
            let before = engine.inner.metrics.dom_reads;
            with_engine(engine, |inner| assert!(inner.ensure_node_record(2).is_some())).unwrap();
            engine.inner.metrics.dom_reads - before
        };
        assert_eq!(read(&mut engine), 1);
        assert_eq!(read(&mut engine), 0, "the DOM did not change between the calls");
        unsafe { *version_ptr += 1 };
        assert_eq!(read(&mut engine), 1, "the version moved");
        assert_eq!(read(&mut engine), 0);
    }

    #[test]
    fn flush_resolves_computed_values_through_callback_dom() {
        let mut engine = StyloEngine {
            inner: Engine::new(tree_callbacks()),
        };
        let css = b"div[data-kind=\"primary\"] { --brand: red; background-color: var(--brand); margin-top: 3px; visibility: hidden; pointer-events: none } main > div[data-kind=\"primary\"] { color: rgb(70, 80, 90) !important } div::before { content: \"stylo\"; display: inline-block }";
        let input = StyloStylesheetInput {
            sheet_id: 1,
            scope_id: 0,
            origin: StyloStylesheetOrigin::Author,
            enabled: 1,
            reserved: [0; 7],
            media: StyloSlice { ptr: std::ptr::null(), len: 0 },
            css: StyloSlice {
                ptr: css.as_ptr(),
                len: css.len(),
            },
        };
        assert_eq!(
            koko_stylo_engine_replace_stylesheets(&mut engine, &input, 1),
            StyloStatus::Ok
        );
        let nodes = [2u64];
        let mut result = StyloFlushResult::default();
        assert_eq!(
            koko_stylo_engine_flush_styles(&mut engine, nodes.as_ptr(), nodes.len(), &mut result),
            StyloStatus::Ok
        );
        assert_eq!(result.changed_node_count, 1);

        let property = b"margin-top";
        let mut output = [0u8; 64];
        let mut written = 0;
        assert_eq!(
            koko_stylo_engine_serialize_property(
                &mut engine,
                2,
                StyloSlice {
                    ptr: property.as_ptr(),
                    len: property.len(),
                },
                output.as_mut_ptr(),
                output.len(),
                &mut written,
            ),
            StyloStatus::Ok
        );
        assert_eq!(&output[..written], b"3px");

        let property = b"color";
        let mut output = [0u8; 64];
        let mut written = 0;
        assert_eq!(
            koko_stylo_engine_serialize_property(
                &mut engine,
                2,
                StyloSlice {
                    ptr: property.as_ptr(),
                    len: property.len(),
                },
                output.as_mut_ptr(),
                output.len(),
                &mut written,
            ),
            StyloStatus::Ok
        );
        assert_eq!(&output[..written], b"rgb(70, 80, 90)");

        let property = b"--brand";
        let mut output = [0u8; 64];
        let mut written = 0;
        assert_eq!(
            koko_stylo_engine_serialize_property(
                &mut engine,
                2,
                StyloSlice {
                    ptr: property.as_ptr(),
                    len: property.len(),
                },
                output.as_mut_ptr(),
                output.len(),
                &mut written,
            ),
            StyloStatus::Ok
        );
        assert_eq!(&output[..written], b"red");

        let pseudo = b"::before";
        let property = b"display";
        let mut output = [0u8; 64];
        let mut written = 0;
        assert_eq!(
            koko_stylo_engine_serialize_pseudo_property(
                &mut engine,
                2,
                StyloSlice {
                    ptr: pseudo.as_ptr(),
                    len: pseudo.len(),
                },
                StyloSlice {
                    ptr: property.as_ptr(),
                    len: property.len(),
                },
                output.as_mut_ptr(),
                output.len(),
                &mut written,
            ),
            StyloStatus::Ok
        );
        assert_eq!(&output[..written], b"inline-block");

        let mut hidden = 0u8;
        assert_eq!(
            koko_stylo_engine_query_visibility(&mut engine, 2, 1, &mut hidden),
            StyloStatus::Ok
        );
        assert_eq!(hidden, 1);

        let mut pointer_events_none = 0u8;
        assert_eq!(
            koko_stylo_engine_query_pointer_events(&mut engine, 2, 1, &mut pointer_events_none),
            StyloStatus::Ok
        );
        assert_eq!(pointer_events_none, 1);
    }
}

fn init_stylo_prefs() {
        static INIT_STYLO_PREFS: Once = Once::new();
        INIT_STYLO_PREFS.call_once(|| {
            // Expose the CSS Text values used by the computed-style bridge.
            stylo_static_prefs::set_pref!("layout.css.hyphens.enabled", true);
            stylo_static_prefs::set_pref!("layout.css.text-wrap-style.balance.enabled", true);
            // Expose actual cascaded writing-mode values, including inherited
            // vertical modes. This enables CSS parsing/CSSOM, not vertical
            // layout support in the downstream layout engine.
            stylo_static_prefs::set_pref!("layout.css.writing-mode.enabled", true);
            // Level 4 selectors are implemented by Stylo's selector parser and
            // matcher. Keep the feature gates enabled at the engine boundary so
            // callers do not need a second selector implementation in Zig.
            stylo_static_prefs::set_pref!("layout.css.has-selector.enabled", true);
            stylo_static_prefs::set_pref!("layout.css.nth-child-of.enabled", true);
        });
}

// Stateless CSSOM validation shares Stylo's property grammar and feature prefs.
// Separate value parsing prevents a second declaration from being injected.
#[no_mangle]
pub extern "C" fn koko_css_supports(property: StyloSlice, value: StyloSlice, has_value: u8) -> u8 {
    catch_unwind(AssertUnwindSafe(|| {
        use style::parser::ParserContext;
        use style::properties::{parse_one_declaration_into, SourcePropertyDeclaration};
        use style::stylesheets::{Origin, supports_rule::parse_condition_or_declaration};
        use style_traits::ParsingMode;
        init_stylo_prefs();
        let Ok(property) = property.as_str() else { return false; };
        let url_data = UrlExtraData::from(url::Url::parse("about:blank").unwrap());
        let mut context = ParserContext::new(
            Origin::Author, &url_data, Some(CssRuleType::Style), ParsingMode::DEFAULT,
            QuirksMode::NoQuirks, Default::default(), None, None, Default::default(),
        );
        match has_value {
            0 => {
                let mut parser = cssparser::Parser::new(property);
                match parser.parse_entirely(parse_condition_or_declaration) {
                    Ok(condition) => condition.eval(&mut context),
                    Err(_) => false,
                }
            }
            1 => {
                let Ok(value) = value.as_str() else { return false; };
                let Ok(id) = PropertyId::parse(property, &context) else { return false; };
                parse_one_declaration_into(
                    &mut SourcePropertyDeclaration::default(), id, value, Origin::Author,
                    &url_data, None, ParsingMode::DEFAULT, QuirksMode::NoQuirks, CssRuleType::Style,
                ).is_ok()
            }
            _ => false,
        }
    })).unwrap_or(false) as u8
}

#[repr(C)]
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct MediaDevice {
    width: f32, height: f32, screen_width: f32, screen_height: f32, dpr: f32, dark: u32,
}
impl Default for MediaDevice {
    fn default() -> Self {
        Self { width: 1280., height: 720., screen_width: 1280., screen_height: 720., dpr: 1., dark: 0 }
    }
}
#[unsafe(no_mangle)]
pub extern "C" fn koko_stylo_engine_set_media_device(engine: *mut StyloEngine, media: MediaDevice) -> StyloStatus {
    match with_engine(engine, |inner| {
        if [media.width, media.height, media.screen_width, media.screen_height, media.dpr]
            .iter().any(|v| !v.is_finite() || *v < 0.) || media.dpr <= 0. || media.dark > 1 {
            return StyloStatus::InvalidArgument;
        }
        // The caller immediately replaces the complete stylesheet snapshot.
        // Do not mutate a live stylist's device under its cascade cache.
        inner.media = media;
        StyloStatus::Ok
    }) { Ok(status) | Err(status) => status }
}
