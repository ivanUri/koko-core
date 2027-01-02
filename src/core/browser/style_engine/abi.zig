// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as published
// by the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.

/// Stable, pointer/length-only ABI shared by Koko and the Stylo bridge.
///
/// This module deliberately contains no extern declarations for named
/// symbols.  The bridge is supplied as an optional function table, so a
/// Koko build and its unit tests do not need a Rust archive at link time.
// Version 4 extends `needs_restyle` with the computed-style revision that the
// caller must compare with its independently tracked layout projection
// revision. The field is placed before the existing boolean queries, so an
// older function table must not be interpreted with the new layout even
// though the entry itself is optional.
pub const abi_version: u32 = 4;

pub const FrameId = u64;
pub const NodeId = u64;
pub const Generation = u64;

pub const StatusCode = i32;
pub const status_ok: StatusCode = 0;
pub const status_unavailable: StatusCode = 1;
pub const status_invalid_argument: StatusCode = 2;
pub const status_unsupported: StatusCode = 3;
pub const status_not_ready: StatusCode = 4;
pub const status_stale_generation: StatusCode = 5;
pub const status_internal_error: StatusCode = 6;
pub const status_out_of_memory: StatusCode = 7;
pub const status_buffer_too_small: StatusCode = 8;

/// A C-compatible borrowed UTF-8 byte string.  The bridge must not retain it.
pub const StringSlice = extern struct {
    ptr: [*c]const u8,
    len: usize,
};

/// A caller-owned writable byte buffer.  The bridge must not retain it.
pub const Buffer = extern struct {
    ptr: [*c]u8,
    len: usize,
};

pub const StylesheetOrigin = enum(u32) {
    user_agent = 0,
    user = 1,
    author = 2,
};

/// Borrowed stylesheet input. The bridge must consume the batch synchronously
/// and must not retain the CSS pointer.
pub const StylesheetInput = extern struct {
    sheet_id: u64,
    /// Stable ShadowRoot node id; zero is the document scope.
    scope_id: u64,
    origin: StylesheetOrigin,
    enabled: u8,
    reserved: [7]u8 = .{ 0, 0, 0, 0, 0, 0, 0 },
    css: StringSlice,
    /// Media query list gating the whole sheet; empty applies to every medium.
    media: StringSlice = .{ .ptr = null, .len = 0 },
};

pub const FlushResult = extern struct {
    generation: Generation = 0,
    changed_node_count: usize = 0,
};

pub const Metrics = extern struct {
    stylesheet_rebuilds: u64 = 0,
    stylesheet_parses: u64 = 0,
    stylesheet_bytes: u64 = 0,
    dom_invalidations: u64 = 0,
    restyled_nodes: u64 = 0,
    computed_cache_hits: u64 = 0,
    computed_cache_misses: u64 = 0,
    ffi_calls: u64 = 0,
    copied_bytes: u64 = 0,
    dom_reads: u64 = 0,
    stylesheet_clears: u64 = 0,
    document_clears: u64 = 0,
    relational_clears: u64 = 0,
    evicted_styles: u64 = 0,
};

pub const CreateFn = *const fn (
    user_data: ?*anyopaque,
    frame_id: FrameId,
    out_engine: *?*anyopaque,
) callconv(.c) StatusCode;

pub const DestroyFn = *const fn (
    user_data: ?*anyopaque,
    engine: ?*anyopaque,
) callconv(.c) void;

pub const InvalidateStylesheetsFn = *const fn (
    user_data: ?*anyopaque,
    engine: ?*anyopaque,
    generation: Generation,
) callconv(.c) StatusCode;

pub const InvalidateDomFn = *const fn (
    user_data: ?*anyopaque,
    engine: ?*anyopaque,
    node_id: NodeId,
    kind: u32,
    generation: Generation,
) callconv(.c) StatusCode;

pub const ReplaceStylesheetsFn = *const fn (
    user_data: ?*anyopaque,
    engine: ?*anyopaque,
    inputs: [*c]const StylesheetInput,
    count: usize,
) callconv(.c) StatusCode;

pub const StylesheetCountFn = *const fn (
    user_data: ?*anyopaque,
    engine: ?*anyopaque,
    out_count: *usize,
) callconv(.c) StatusCode;

pub const SyncNodeFn = *const fn (
    user_data: ?*anyopaque,
    engine: ?*anyopaque,
    node_id: NodeId,
) callconv(.c) StatusCode;

pub const ResetDocumentFn = *const fn (
    user_data: ?*anyopaque,
    engine: ?*anyopaque,
) callconv(.c) StatusCode;

pub const FlushStylesFn = *const fn (
    user_data: ?*anyopaque,
    engine: ?*anyopaque,
    nodes: [*c]const NodeId,
    node_count: usize,
    out_result: *FlushResult,
) callconv(.c) StatusCode;

pub const MetricsFn = *const fn (
    user_data: ?*anyopaque,
    engine: ?*anyopaque,
    out_metrics: *Metrics,
) callconv(.c) StatusCode;

pub const PrepareForLayoutFn = *const fn (
    user_data: ?*anyopaque,
    engine: ?*anyopaque,
    generation: Generation,
) callconv(.c) StatusCode;

pub const QueryFn = *const fn (
    user_data: ?*anyopaque,
    engine: ?*anyopaque,
    node_id: NodeId,
    name: StringSlice,
    output: Buffer,
    out_len: *usize,
) callconv(.c) StatusCode;

pub const PseudoQueryFn = *const fn (
    user_data: ?*anyopaque,
    engine: ?*anyopaque,
    node_id: NodeId,
    pseudo: StringSlice,
    name: StringSlice,
    output: Buffer,
    out_len: *usize,
) callconv(.c) StatusCode;

pub const LastErrorFn = *const fn (
    user_data: ?*anyopaque,
    engine: ?*anyopaque,
    output: Buffer,
    out_len: *usize,
) callconv(.c) StatusCode;

pub const BoolQueryFn = *const fn (
    user_data: ?*anyopaque,
    engine: ?*anyopaque,
    node_id: NodeId,
    generation: Generation,
    out_value: *u8,
) callconv(.c) StatusCode;

pub const RestyleQueryFn = *const fn (
    user_data: ?*anyopaque,
    engine: ?*anyopaque,
    node_id: NodeId,
    generation: Generation,
    out_needs_restyle: *u8,
    out_computed_style_revision: *u64,
) callconv(.c) StatusCode;

pub const ReadBatchFn = *const fn (
    user_data: ?*anyopaque,
    engine: ?*anyopaque,
    open: bool,
) callconv(.c) void;

/// The bridge entry points are passed by the embedding/build integration.
/// Every field is optional so partial rollout can report `unsupported` rather
/// than fail at link time or invent a CSS value.
pub const Api = extern struct {
    abi_version: u32,
    user_data: ?*anyopaque,
    create: ?CreateFn,
    destroy: ?DestroyFn,
    invalidate_stylesheets: ?InvalidateStylesheetsFn,
    invalidate_dom: ?InvalidateDomFn,
    replace_stylesheets: ?ReplaceStylesheetsFn = null,
    stylesheet_count: ?StylesheetCountFn = null,
    sync_node: ?SyncNodeFn = null,
    reset_document: ?ResetDocumentFn = null,
    flush_styles: ?FlushStylesFn = null,
    metrics: ?MetricsFn = null,
    prepare_for_layout: ?PrepareForLayoutFn,
    computed_value: ?QueryFn,
    computed_pseudo_value: ?PseudoQueryFn = null,
    last_error: ?LastErrorFn = null,
    custom_property: ?QueryFn,
    layout_property: ?QueryFn,
    needs_restyle: ?RestyleQueryFn = null,
    visibility: ?BoolQueryFn,
    pointer_events: ?BoolQueryFn,
    /// Optional. Brackets queries made while the DOM cannot change.
    read_batch: ?ReadBatchFn = null,
};
