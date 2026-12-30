const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const datetime = @import("../../../../support/datetime.zig");

const EventCounts = @import("../event/EventCounts.zig");

const Allocator = std.mem.Allocator;

pub fn registerTypes() []const type {
    return &.{ Performance, Entry, ResourceTimingEntry, NavigationTimingEntry, Mark, Measure, PerformanceTiming, PerformanceNavigation, PerformanceEventTiming };
}

const Performance = @This();
const EventTarget = @import("../event/EventTarget.zig");

_proto: *EventTarget = undefined,
/// Monotonic microsecond anchor for performance.now() (reset on each navigation).
_monotonic_origin_us: u64,
_entries: std.ArrayList(*Entry) = .empty,
_timing: PerformanceTiming = .{},
_navigation: PerformanceNavigation = .{},
_event_counts: EventCounts = .{},
_first_contentful_paint_recorded: bool = false,
_largest_contentful_paint_recorded: bool = false,
_first_input_recorded: bool = false,
_next_interaction_id: u32 = 1,
_resource_count: u32 = 0,
/// Resource Timing: entries beyond this are only seen by observers.
_resource_buffer_size: u32 = 250,

/// High-resolution monotonic clock with Chrome-like quantization (~100μs + jitter).
fn highResTimestamp() u64 {
    return coarsenTimestamp(datetime.microTimestamp(.monotonic));
}

/// The jitter depends only on the 100μs step and is smaller than it, so a later
/// reading is never smaller than an earlier one.
fn coarsenTimestamp(micros: u64) u64 {
    const base = @divTrunc(micros + 50, 100) * 100;
    const step = base / 100;
    const jitter = (step ^ (step >> 7) ^ (step >> 13)) % 23;
    return base + jitter;
}

pub fn init() Performance {
    return .{
        ._monotonic_origin_us = highResTimestamp(),
        ._entries = .empty,
        ._timing = .{},
        ._navigation = .{},
    };
}

pub fn asEventTarget(self: *Performance) *EventTarget {
    return self._proto;
}

pub fn getTiming(self: *Performance) *PerformanceTiming {
    return &self._timing;
}

pub fn recordNavigationStart(self: *Performance) void {
    self._timing.recordNavigationStart();
    self._monotonic_origin_us = highResTimestamp();
    self.clearEntriesByType("navigation");
    self.clearEntriesByType("paint");
    self.clearEntriesByType("largest-contentful-paint");
    self.clearEntriesByType("layout-shift");
    self.clearEntriesByType("event");
    self.clearEntriesByType("first-input");
    self.clearEntriesByType("resource");
    self._first_contentful_paint_recorded = false;
    self._largest_contentful_paint_recorded = false;
    self._first_input_recorded = false;
    self._next_interaction_id = 1;
}

pub fn clearEntriesByType(self: *Performance, entry_type: []const u8) void {
    if (std.mem.eql(u8, entry_type, "resource")) self._resource_count = 0;
    var i: usize = 0;
    while (i < self._entries.items.len) {
        const entry = self._entries.items[i];
        if (std.mem.eql(u8, entry.getEntryType(), entry_type)) {
            _ = self._entries.orderedRemove(i);
        } else {
            i += 1;
        }
    }
}

/// PerformanceNavigationTiming — minimal entry for getEntriesByType("navigation").
pub fn ensureNavigationTimingEntry(self: *Performance, url: []const u8, transfer_size: f64, frame: *Frame) !void {
    self.clearEntriesByType("navigation");
    _ = try NavigationTimingEntry.init(url, transfer_size, frame);
}

/// A monotonic microsecond timestamp on this document's timeline, on the same
/// quantized clock as `now()`: a raw reading could land after a later `now()`.
pub fn relativeTime(self: *const Performance, monotonic_us: u64) f64 {
    const at = coarsenTimestamp(monotonic_us);
    if (at <= self._monotonic_origin_us) return 0;
    return @as(f64, @floatFromInt(at - self._monotonic_origin_us)) / 1000.0;
}

pub fn addResourceEntry(self: *Performance, url: []const u8, info: ResourceInfo, frame: *Frame) !void {
    const resource = try ResourceTimingEntry.create(url, info, .generic, .{ .resource = undefined }, frame);
    const entry = resource._proto;
    entry._type = .{ .resource = resource };

    if (self._resource_count < self._resource_buffer_size) {
        // The timeline is ordered by startTime; loads finish out of order.
        var index = self._entries.items.len;
        while (index > 0 and self._entries.items[index - 1]._start_time > entry._start_time) index -= 1;
        try self._entries.insert(frame.arena, index, entry);
        self._resource_count += 1;
    }
    try frame.notifyPerformanceObservers(entry);
}

/// Fill the navigation entry with what the document transfer measured.
pub fn completeNavigationEntry(self: *Performance, info: ResourceInfo) void {
    const navigation = self.navigationEntry() orelse return;
    const resource = navigation._proto;
    resource._info = info.withoutStrings(resource._info);
    resource._info.start_time = 0;
    resource._info.initiator_type = "navigation";
    resource._info.timing_allowed = true;
}

/// Called when the load event has completed: the entry is now final.
pub fn queueNavigationEntry(self: *Performance, frame: *Frame) !void {
    const navigation = self.navigationEntry() orelse return;
    const entry = navigation._proto._proto;
    entry._duration = navigation.getLoadEventEnd();
    try frame.notifyPerformanceObservers(entry);
}

fn navigationEntry(self: *const Performance) ?*NavigationTimingEntry {
    for (self._entries.items) |entry| {
        switch (entry._type) {
            .navigation => |n| return n,
            else => {},
        }
    }
    return null;
}

pub fn clearResourceTimings(self: *Performance) void {
    self.clearEntriesByType("resource");
}

pub fn setResourceTimingBufferSize(self: *Performance, size: u32) void {
    self._resource_buffer_size = size;
}

pub fn recordResponseStart(self: *Performance) void {
    self._timing.recordResponseStart();
}

pub fn recordDomInteractive(self: *Performance) void {
    self._timing.recordDomInteractive();
}

pub fn recordDocumentComplete(self: *Performance) void {
    self._timing.recordDocumentComplete();
}

/// Record the first paint milestone exposed by the Performance Timeline.
/// Koko does not have a compositor thread, so the DOM-interactive boundary is
/// the earliest reliable point at which parsed content can be observed.
pub fn recordFirstContentfulPaint(self: *Performance, frame: *Frame) !void {
    if (self._first_contentful_paint_recorded) return;
    self._first_contentful_paint_recorded = true;
    try self.recordTimelineEntry("first-contentful-paint", .paint, self.now(), 0.0, frame);
}

/// Record the final content milestone after the document's load lifecycle has
/// completed. This is a lifecycle-backed approximation of LCP for Koko's
/// non-composited renderer; it is intentionally not emitted before completion.
pub fn recordLargestContentfulPaint(self: *Performance, frame: *Frame) !void {
    if (self._largest_contentful_paint_recorded) return;
    self._largest_contentful_paint_recorded = true;
    try self.recordTimelineEntry("largest-contentful-paint", .@"largest-contentful-paint", self.now(), 0.0, frame);
}

/// Record an Event Timing entry for a trusted user interaction. The duration
/// covers the complete dispatch, including page listeners and default action.
pub fn recordEventTiming(
    self: *Performance,
    event_name: []const u8,
    start_time: f64,
    duration: f64,
    frame: *Frame,
) !void {
    if (!isUserInteractionEvent(event_name)) return;

    const interaction_id = self._next_interaction_id;
    self._next_interaction_id +%= 1;
    const details = EntryDetails{
        .interaction_id = interaction_id,
        .processing_start = start_time,
        .processing_end = start_time + duration,
    };
    try self.recordTimelineEntryWithDetails(event_name, .event, start_time, duration, details, frame);

    if (!self._first_input_recorded) {
        self._first_input_recorded = true;
        try self.recordTimelineEntryWithDetails(event_name, .@"first-input", start_time, duration, details, frame);
    }
}

fn isUserInteractionEvent(event_name: []const u8) bool {
    const names = std.StaticStringMap(void).initComptime(.{
        .{ "click", {} },
        .{ "dblclick", {} },
        .{ "keydown", {} },
        .{ "keyup", {} },
        .{ "pointerdown", {} },
        .{ "pointerup", {} },
        .{ "mousedown", {} },
        .{ "mouseup", {} },
        .{ "touchstart", {} },
        .{ "touchend", {} },
        .{ "input", {} },
        .{ "change", {} },
        .{ "wheel", {} },
    });
    return names.has(event_name);
}

const EntryDetails = struct {
    value: f64 = 0.0,
    had_recent_input: bool = false,
    interaction_id: u32 = 0,
    processing_start: f64 = 0.0,
    processing_end: f64 = 0.0,
    render_time: f64 = 0.0,
    load_time: f64 = 0.0,
    size: f64 = 0.0,
};

fn recordTimelineEntry(
    self: *Performance,
    name: []const u8,
    entry_type: Entry.Type,
    start_time: f64,
    duration: f64,
    frame: *Frame,
) !void {
    return self.recordTimelineEntryWithDetails(name, entry_type, start_time, duration, .{}, frame);
}

fn recordTimelineEntryWithDetails(
    self: *Performance,
    name: []const u8,
    entry_type: Entry.Type,
    start_time: f64,
    duration: f64,
    details: EntryDetails,
    frame: *Frame,
) !void {
    const entry = try frame._factory.create(Entry{
        ._duration = duration,
        ._type = entry_type,
        ._name = try frame.dupeString(name),
        ._start_time = start_time,
        ._value = details.value,
        ._had_recent_input = details.had_recent_input,
        ._interaction_id = details.interaction_id,
        ._processing_start = details.processing_start,
        ._processing_end = details.processing_end,
        ._render_time = details.render_time,
        ._load_time = details.load_time,
        ._size = details.size,
    });
    try self._entries.append(frame.arena, entry);
    try frame.notifyPerformanceObservers(entry);
}

pub fn now(self: *const Performance) f64 {
    const current = highResTimestamp();
    const origin = self._monotonic_origin_us;
    // Guard corrupted origins (UAF/slab reuse) — CreepJS logs use performance.now().
    if (origin == 0 or origin > current) {
        return 0.0;
    }
    const elapsed = current - origin;
    const ms = @as(f64, @floatFromInt(elapsed)) / 1000.0;
    return ms;
}

pub fn getTimeOrigin(self: *const Performance) f64 {
    // Blink: timeOrigin is the navigation start time in epoch milliseconds.
    if (self._timing.navigation_start > 0) {
        return self._timing.navigation_start;
    }
    return @as(f64, @floatFromInt(datetime.milliTimestamp(.clock)));
}

pub fn getNavigation(self: *Performance) *PerformanceNavigation {
    return &self._navigation;
}

pub fn getEventCounts(self: *Performance) *EventCounts {
    return &self._event_counts;
}

/// Entries are allocated with the owning document (a worker shares its page's
/// factory and arena); the timeline itself belongs to the calling realm.
fn owningFrame(exec: *const js.Execution) *Frame {
    return switch (exec.context.global) {
        .frame => |frame| frame,
        .worker => |wgs| wgs._worker._frame,
    };
}

/// PerformanceObserver is only wired up for documents. A worker's entries must
/// not be delivered to its page's observers.
fn notifyObservers(entry: *Entry, exec: *const js.Execution) !void {
    switch (exec.context.global) {
        .frame => |frame| try frame.notifyPerformanceObservers(entry),
        .worker => {},
    }
}

pub fn mark(
    self: *Performance,
    name: []const u8,
    _options: ?Mark.Options,
    exec: *const js.Execution,
) !*Mark {
    const frame = owningFrame(exec);
    const m = try Mark.init(name, _options, self.now(), frame);
    try self._entries.append(frame.arena, m._proto);
    // Notify about the change.
    try notifyObservers(m._proto, exec);
    return m;
}

const MeasureOptionsOrStartMark = union(enum) {
    measure_options: Measure.Options,
    start_mark: []const u8,
};

pub fn measure(
    self: *Performance,
    name: []const u8,
    maybe_options_or_start: ?MeasureOptionsOrStartMark,
    maybe_end_mark: ?[]const u8,
    exec: *const js.Execution,
) !*Measure {
    const frame = owningFrame(exec);
    if (maybe_options_or_start) |options_or_start| switch (options_or_start) {
        .measure_options => |options| {
            // Get start timestamp.
            const start_timestamp = blk: {
                if (options.start) |timestamp_or_mark| {
                    break :blk switch (timestamp_or_mark) {
                        .timestamp => |timestamp| timestamp,
                        .mark => |mark_name| try self.getMarkTime(mark_name),
                    };
                }

                break :blk 0.0;
            };

            // Get end timestamp.
            const end_timestamp = blk: {
                if (options.end) |timestamp_or_mark| {
                    break :blk switch (timestamp_or_mark) {
                        .timestamp => |timestamp| timestamp,
                        .mark => |mark_name| try self.getMarkTime(mark_name),
                    };
                }

                break :blk self.now();
            };

            const m = try Measure.init(
                name,
                options.detail,
                start_timestamp,
                end_timestamp,
                options.duration,
                frame,
            );
            try self._entries.append(frame.arena, m._proto);
            // Notify about the change.
            try notifyObservers(m._proto, exec);
            return m;
        },
        .start_mark => |start_mark| {
            // Get start timestamp.
            const start_timestamp = try self.getMarkTime(start_mark);
            // Get end timestamp.
            const end_timestamp = blk: {
                if (maybe_end_mark) |mark_name| {
                    break :blk try self.getMarkTime(mark_name);
                }

                break :blk self.now();
            };

            const m = try Measure.init(
                name,
                null,
                start_timestamp,
                end_timestamp,
                null,
                frame,
            );
            try self._entries.append(frame.arena, m._proto);
            // Notify about the change.
            try notifyObservers(m._proto, exec);
            return m;
        },
    };

    const m = try Measure.init(name, null, 0.0, self.now(), null, frame);
    try self._entries.append(frame.arena, m._proto);
    // Notify about the change.
    try notifyObservers(m._proto, exec);
    return m;
}

pub fn clearMarks(self: *Performance, mark_name: ?[]const u8) void {
    var i: usize = 0;
    while (i < self._entries.items.len) {
        const entry = self._entries.items[i];
        if (entry._type == .mark and (mark_name == null or std.mem.eql(u8, entry._name, mark_name.?))) {
            _ = self._entries.orderedRemove(i);
        } else {
            i += 1;
        }
    }
}

pub fn clearMeasures(self: *Performance, measure_name: ?[]const u8) void {
    var i: usize = 0;
    while (i < self._entries.items.len) {
        const entry = self._entries.items[i];
        if (entry._type == .measure and (measure_name == null or std.mem.eql(u8, entry._name, measure_name.?))) {
            _ = self._entries.orderedRemove(i);
        } else {
            i += 1;
        }
    }
}

pub fn getEntries(self: *const Performance) []*Entry {
    return self._entries.items;
}

pub fn getEntriesByType(self: *const Performance, entry_type: []const u8, exec: *const js.Execution) ![]const *Entry {
    return filterEntriesByType(exec.call_arena, self._entries.items, entry_type);
}

pub fn getEntriesByName(self: *const Performance, name: []const u8, entry_type: ?[]const u8, exec: *const js.Execution) ![]const *Entry {
    return filterEntriesByName(exec.call_arena, self._entries.items, name, entry_type);
}

// Also used by PerformanceObserver
pub fn filterEntriesByType(arena: Allocator, list: []*Entry, entry_type: []const u8) ![]const *Entry {
    var result: std.ArrayList(*Entry) = .empty;
    for (list) |entry| {
        if (std.mem.eql(u8, entry.getEntryType(), entry_type)) {
            try result.append(arena, entry);
        }
    }
    return result.items;
}

// Also used by PerformanceObserver
pub fn filterEntriesByName(arena: Allocator, list: []*Entry, name: []const u8, entry_type: ?[]const u8) ![]const *Entry {
    var result: std.ArrayList(*Entry) = .empty;

    for (list) |entry| {
        if (!std.mem.eql(u8, entry._name, name)) {
            continue;
        }
        if (entry_type == null or std.mem.eql(u8, entry.getEntryType(), entry_type.?)) {
            try result.append(arena, entry);
        }
    }

    return result.items;
}

fn getMarkTime(self: *const Performance, mark_name: []const u8) !f64 {
    for (self._entries.items) |entry| {
        if (entry._type == .mark and std.mem.eql(u8, entry._name, mark_name)) {
            return entry._start_time;
        }
    }

    // PerformanceTiming attribute names are valid start/end marks per the
    // W3C User Timing Level 2 spec. All are relative to navigationStart (= 0).
    // https://www.w3.org/TR/user-timing/#dom-performance-measure
    //
    // `navigationStart` is an equivalent to 0.
    // Others are dependant to request arrival, end of request etc, but we
    // return a dummy 0 value for now.
    const navigation_timing_marks = std.StaticStringMap(void).initComptime(.{
        .{ "navigationStart", {} },
        .{ "unloadEventStart", {} },
        .{ "unloadEventEnd", {} },
        .{ "redirectStart", {} },
        .{ "redirectEnd", {} },
        .{ "fetchStart", {} },
        .{ "domainLookupStart", {} },
        .{ "domainLookupEnd", {} },
        .{ "connectStart", {} },
        .{ "connectEnd", {} },
        .{ "secureConnectionStart", {} },
        .{ "requestStart", {} },
        .{ "responseStart", {} },
        .{ "responseEnd", {} },
        .{ "domLoading", {} },
        .{ "domInteractive", {} },
        .{ "domContentLoadedEventStart", {} },
        .{ "domContentLoadedEventEnd", {} },
        .{ "domComplete", {} },
        .{ "loadEventStart", {} },
        .{ "loadEventEnd", {} },
    });
    if (navigation_timing_marks.has(mark_name)) {
        return 0;
    }

    return error.SyntaxError; // Mark not found
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Performance);

    pub const Meta = struct {
        pub const name = "Performance";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const now = bridge.function(Performance.now, .{});
    pub const mark = bridge.function(Performance.mark, .{});
    pub const measure = bridge.function(Performance.measure, .{ .dom_exception = true });
    pub const clearMarks = bridge.function(Performance.clearMarks, .{});
    pub const clearMeasures = bridge.function(Performance.clearMeasures, .{});
    pub const getEntries = bridge.function(Performance.getEntries, .{});
    pub const getEntriesByType = bridge.function(Performance.getEntriesByType, .{});
    pub const getEntriesByName = bridge.function(Performance.getEntriesByName, .{});
    pub const timeOrigin = bridge.accessor(Performance.getTimeOrigin, null, .{});
    pub const timing = bridge.accessor(Performance.getTiming, null, .{});
    pub const navigation = bridge.accessor(Performance.getNavigation, null, .{});
    pub const eventCounts = bridge.accessor(Performance.getEventCounts, null, .{});
    pub const clearResourceTimings = bridge.function(Performance.clearResourceTimings, .{});
    pub const setResourceTimingBufferSize = bridge.function(Performance.setResourceTimingBufferSize, .{});
};

pub const Entry = struct {
    _duration: f64 = 0.0,
    _type: Type,
    _name: []const u8,
    _start_time: f64 = 0.0,
    _value: f64 = 0.0,
    _had_recent_input: bool = false,
    _interaction_id: u32 = 0,
    _processing_start: f64 = 0.0,
    _processing_end: f64 = 0.0,
    _render_time: f64 = 0.0,
    _load_time: f64 = 0.0,
    _size: f64 = 0.0,

    pub const Type = union(Enum) {
        element,
        event,
        @"first-input",
        @"largest-contentful-paint",
        @"layout-shift",
        @"long-animation-frame",
        longtask,
        measure: *Measure,
        navigation: *NavigationTimingEntry,
        paint,
        resource: *ResourceTimingEntry,
        taskattribution,
        @"visibility-state",
        mark: *Mark,

        pub const Enum = enum(u8) {
            element = 1, // Changing this affect PerformanceObserver's behavior.
            event = 2,
            @"first-input" = 3,
            @"largest-contentful-paint" = 4,
            @"layout-shift" = 5,
            @"long-animation-frame" = 6,
            longtask = 7,
            measure = 8,
            navigation = 9,
            paint = 10,
            resource = 11,
            taskattribution = 12,
            @"visibility-state" = 13,
            mark = 14,
            // If we ever have types more than 16, we have to update entry
            // table of PerformanceObserver too.
        };
    };

    pub fn getDuration(self: *const Entry) f64 {
        return self._duration;
    }

    pub fn getEntryType(self: *const Entry) []const u8 {
        return @tagName(self._type);
    }

    pub fn getName(self: *const Entry) []const u8 {
        return self._name;
    }

    pub fn getStartTime(self: *const Entry) f64 {
        return self._start_time;
    }

    pub fn getValue(self: *const Entry) f64 {
        return self._value;
    }

    pub fn getHadRecentInput(self: *const Entry) bool {
        return self._had_recent_input;
    }

    pub fn getInteractionId(self: *const Entry) u32 {
        return self._interaction_id;
    }

    pub fn getProcessingStart(self: *const Entry) f64 {
        return self._processing_start;
    }

    pub fn getProcessingEnd(self: *const Entry) f64 {
        return self._processing_end;
    }

    pub fn getRenderTime(self: *const Entry) f64 {
        return self._render_time;
    }

    pub fn getLoadTime(self: *const Entry) f64 {
        return self._load_time;
    }

    pub fn getSize(self: *const Entry) f64 {
        return self._size;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Entry);

        pub const Meta = struct {
            pub const name = "PerformanceEntry";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const name = bridge.accessor(Entry.getName, null, .{});
        pub const duration = bridge.accessor(Entry.getDuration, null, .{});
        pub const entryType = bridge.accessor(Entry.getEntryType, null, .{});
        pub const startTime = bridge.accessor(Entry.getStartTime, null, .{});
        pub const value = bridge.accessor(Entry.getValue, null, .{});
        pub const hadRecentInput = bridge.accessor(Entry.getHadRecentInput, null, .{});
        pub const interactionId = bridge.accessor(Entry.getInteractionId, null, .{});
        pub const processingStart = bridge.accessor(Entry.getProcessingStart, null, .{});
        pub const processingEnd = bridge.accessor(Entry.getProcessingEnd, null, .{});
        pub const renderTime = bridge.accessor(Entry.getRenderTime, null, .{});
        pub const loadTime = bridge.accessor(Entry.getLoadTime, null, .{});
        pub const size = bridge.accessor(Entry.getSize, null, .{});
        pub const toJSON = bridge.function(Entry.toJSON, .{});
    };

    /// PerformanceEntry serialization is inherited by timing subclasses.
    pub fn toJSON(self: *const Entry) struct {
        name: []const u8,
        entryType: []const u8,
        startTime: f64,
        duration: f64,
    } {
        return .{
            .name = self.getName(),
            .entryType = self.getEntryType(),
            .startTime = self.getStartTime(),
            .duration = self.getDuration(),
        };
    }
};

/// Measurements for one fetched resource, on the document's timeline.
pub const ResourceInfo = struct {
    start_time: f64 = 0,
    response_start: f64 = 0,
    response_end: f64 = 0,
    response_status: u16 = 0,
    encoded_body_size: f64 = 0,
    decoded_body_size: f64 = 0,
    initiator_type: []const u8 = "",
    next_hop_protocol: []const u8 = "",
    content_type: []const u8 = "",
    content_encoding: []const u8 = "",
    /// False for a cross-origin resource that did not opt in with
    /// Timing-Allow-Origin: only start and end are exposed.
    timing_allowed: bool = true,

    /// Keep the strings `owned` already has: the new ones are borrowed.
    fn withoutStrings(self: ResourceInfo, owned: ResourceInfo) ResourceInfo {
        var result = self;
        result.initiator_type = owned.initiator_type;
        result.next_hop_protocol = owned.next_hop_protocol;
        result.content_type = owned.content_type;
        result.content_encoding = owned.content_encoding;
        return result;
    }
};

/// PerformanceResourceTiming, also the base of PerformanceNavigationTiming.
pub const ResourceTimingEntry = struct {
    _proto: *Entry,
    _type: Type,
    _info: ResourceInfo,

    pub const Type = union(enum) {
        generic,
        navigation: *NavigationTimingEntry,
    };

    /// Approximate size of the response header block, as browsers report it.
    const header_overhead: f64 = 300;

    fn create(url: []const u8, info: ResourceInfo, typ: Type, entry_type: Entry.Type, frame: *Frame) !*ResourceTimingEntry {
        var owned = info;
        owned.initiator_type = try frame.dupeString(info.initiator_type);
        owned.next_hop_protocol = try frame.dupeString(info.next_hop_protocol);
        owned.content_type = try frame.dupeString(info.content_type);
        owned.content_encoding = try frame.dupeString(info.content_encoding);

        const resource = try frame._factory.create(ResourceTimingEntry{
            ._proto = undefined,
            ._type = typ,
            ._info = owned,
        });
        resource._proto = try frame._factory.create(Entry{
            ._start_time = info.start_time,
            ._duration = @max(info.response_end - info.start_time, 0),
            ._name = try frame.dupeString(url),
            ._type = entry_type,
        });
        return resource;
    }

    fn detail(self: *const ResourceTimingEntry, value: f64) f64 {
        return if (self._info.timing_allowed) value else 0;
    }

    pub fn getInitiatorType(self: *const ResourceTimingEntry) []const u8 {
        return self._info.initiator_type;
    }
    pub fn getNextHopProtocol(self: *const ResourceTimingEntry) []const u8 {
        return if (self._info.timing_allowed) self._info.next_hop_protocol else "";
    }
    pub fn getFetchStart(self: *const ResourceTimingEntry) f64 {
        return self._info.start_time;
    }
    /// Connection phases are not observable from the transport: like a reused
    /// connection, they collapse onto fetchStart.
    pub fn getConnectionTime(self: *const ResourceTimingEntry) f64 {
        return self.detail(self._info.start_time);
    }
    pub fn getResponseStart(self: *const ResourceTimingEntry) f64 {
        return self.detail(self._info.response_start);
    }
    pub fn getResponseEnd(self: *const ResourceTimingEntry) f64 {
        return self._info.response_end;
    }
    /// Redirects and service workers are not reported.
    pub fn getZero(_: *const ResourceTimingEntry) f64 {
        return 0;
    }
    pub fn getTransferSize(self: *const ResourceTimingEntry) f64 {
        if (self._info.encoded_body_size == 0) return 0;
        return self.detail(self._info.encoded_body_size + header_overhead);
    }
    pub fn getEncodedBodySize(self: *const ResourceTimingEntry) f64 {
        return self.detail(self._info.encoded_body_size);
    }
    pub fn getDecodedBodySize(self: *const ResourceTimingEntry) f64 {
        return self.detail(self._info.decoded_body_size);
    }
    pub fn getResponseStatus(self: *const ResourceTimingEntry) u16 {
        return if (self._info.timing_allowed) self._info.response_status else 0;
    }
    pub fn getContentType(self: *const ResourceTimingEntry) []const u8 {
        return if (self._info.timing_allowed) self._info.content_type else "";
    }
    pub fn getContentEncoding(self: *const ResourceTimingEntry) []const u8 {
        return if (self._info.timing_allowed) self._info.content_encoding else "";
    }
    pub fn getDeliveryType(_: *const ResourceTimingEntry) []const u8 {
        return "";
    }
    pub fn getEmptyString(_: *const ResourceTimingEntry) []const u8 {
        return "";
    }
    pub fn getRenderBlockingStatus(_: *const ResourceTimingEntry) []const u8 {
        return "non-blocking";
    }
    pub fn getServerTiming(_: *const ResourceTimingEntry) []const []const u8 {
        return &.{};
    }

    pub const Json = struct {
        name: []const u8,
        entryType: []const u8,
        startTime: f64,
        duration: f64,
        initiatorType: []const u8,
        nextHopProtocol: []const u8,
        workerStart: f64,
        redirectStart: f64,
        redirectEnd: f64,
        fetchStart: f64,
        domainLookupStart: f64,
        domainLookupEnd: f64,
        connectStart: f64,
        connectEnd: f64,
        secureConnectionStart: f64,
        requestStart: f64,
        responseStart: f64,
        responseEnd: f64,
        transferSize: f64,
        encodedBodySize: f64,
        decodedBodySize: f64,
        responseStatus: u16,
        contentType: []const u8,
        deliveryType: []const u8,
        renderBlockingStatus: []const u8,
    };

    pub fn toJSON(self: *const ResourceTimingEntry) Json {
        const entry = self._proto;
        const connection = self.getConnectionTime();
        return .{
            .name = entry.getName(),
            .entryType = entry.getEntryType(),
            .startTime = entry.getStartTime(),
            .duration = entry.getDuration(),
            .initiatorType = self.getInitiatorType(),
            .nextHopProtocol = self.getNextHopProtocol(),
            .workerStart = 0,
            .redirectStart = 0,
            .redirectEnd = 0,
            .fetchStart = self.getFetchStart(),
            .domainLookupStart = connection,
            .domainLookupEnd = connection,
            .connectStart = connection,
            .connectEnd = connection,
            .secureConnectionStart = 0,
            .requestStart = connection,
            .responseStart = self.getResponseStart(),
            .responseEnd = self.getResponseEnd(),
            .transferSize = self.getTransferSize(),
            .encodedBodySize = self.getEncodedBodySize(),
            .decodedBodySize = self.getDecodedBodySize(),
            .responseStatus = self.getResponseStatus(),
            .contentType = self.getContentType(),
            .deliveryType = self.getDeliveryType(),
            .renderBlockingStatus = self.getRenderBlockingStatus(),
        };
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(ResourceTimingEntry);

        pub const Meta = struct {
            pub const name = "PerformanceResourceTiming";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const initiatorType = bridge.accessor(ResourceTimingEntry.getInitiatorType, null, .{});
        pub const nextHopProtocol = bridge.accessor(ResourceTimingEntry.getNextHopProtocol, null, .{});
        pub const workerStart = bridge.accessor(ResourceTimingEntry.getZero, null, .{});
        pub const redirectStart = bridge.accessor(ResourceTimingEntry.getZero, null, .{});
        pub const redirectEnd = bridge.accessor(ResourceTimingEntry.getZero, null, .{});
        pub const fetchStart = bridge.accessor(ResourceTimingEntry.getFetchStart, null, .{});
        pub const domainLookupStart = bridge.accessor(ResourceTimingEntry.getConnectionTime, null, .{});
        pub const domainLookupEnd = bridge.accessor(ResourceTimingEntry.getConnectionTime, null, .{});
        pub const connectStart = bridge.accessor(ResourceTimingEntry.getConnectionTime, null, .{});
        pub const connectEnd = bridge.accessor(ResourceTimingEntry.getConnectionTime, null, .{});
        pub const secureConnectionStart = bridge.accessor(ResourceTimingEntry.getZero, null, .{});
        pub const requestStart = bridge.accessor(ResourceTimingEntry.getConnectionTime, null, .{});
        pub const responseStart = bridge.accessor(ResourceTimingEntry.getResponseStart, null, .{});
        pub const responseEnd = bridge.accessor(ResourceTimingEntry.getResponseEnd, null, .{});
        pub const transferSize = bridge.accessor(ResourceTimingEntry.getTransferSize, null, .{});
        pub const encodedBodySize = bridge.accessor(ResourceTimingEntry.getEncodedBodySize, null, .{});
        pub const decodedBodySize = bridge.accessor(ResourceTimingEntry.getDecodedBodySize, null, .{});
        pub const responseStatus = bridge.accessor(ResourceTimingEntry.getResponseStatus, null, .{});
        pub const contentType = bridge.accessor(ResourceTimingEntry.getContentType, null, .{});
        pub const contentEncoding = bridge.accessor(ResourceTimingEntry.getContentEncoding, null, .{});
        pub const deliveryType = bridge.accessor(ResourceTimingEntry.getDeliveryType, null, .{});
        pub const renderBlockingStatus = bridge.accessor(ResourceTimingEntry.getRenderBlockingStatus, null, .{});
        pub const serverTiming = bridge.accessor(ResourceTimingEntry.getServerTiming, null, .{});
        // Interim responses and service workers are never involved.
        pub const firstInterimResponseStart = bridge.accessor(ResourceTimingEntry.getZero, null, .{});
        pub const finalResponseHeadersStart = bridge.accessor(ResourceTimingEntry.getResponseStart, null, .{});
        pub const workerCacheLookupStart = bridge.accessor(ResourceTimingEntry.getZero, null, .{});
        pub const workerRouterEvaluationStart = bridge.accessor(ResourceTimingEntry.getZero, null, .{});
        pub const workerFinalSourceType = bridge.accessor(ResourceTimingEntry.getEmptyString, null, .{});
        pub const workerMatchedSourceType = bridge.accessor(ResourceTimingEntry.getEmptyString, null, .{});
        pub const toJSON = bridge.function(ResourceTimingEntry.toJSON, .{});
    };
};

/// PerformanceNavigationTiming. Document milestones are read live from the
/// frame's PerformanceTiming.
pub const NavigationTimingEntry = struct {
    _proto: *ResourceTimingEntry,
    _timing: *const PerformanceTiming,

    pub fn init(url: []const u8, transfer_size: f64, frame: *Frame) !*NavigationTimingEntry {
        const perf = frame.window._performance;
        const n = try frame._factory.create(NavigationTimingEntry{
            ._proto = undefined,
            ._timing = &perf._timing,
        });
        const resource = try ResourceTimingEntry.create(url, .{
            .response_end = perf.now(),
            .encoded_body_size = transfer_size,
            .decoded_body_size = transfer_size,
            .initiator_type = "navigation",
        }, .{ .navigation = n }, .{ .navigation = n }, frame);
        n._proto = resource;
        try perf._entries.insert(frame.arena, 0, resource._proto);
        return n;
    }

    /// An epoch-millisecond milestone relative to the navigation start.
    fn since(self: *const NavigationTimingEntry, epoch_ms: f64) f64 {
        if (epoch_ms <= 0) return 0;
        return @max(epoch_ms - self._timing.navigation_start, 0);
    }

    pub fn getDomInteractive(self: *const NavigationTimingEntry) f64 {
        return self.since(self._timing.dom_interactive);
    }
    pub fn getDomContentLoadedEventStart(self: *const NavigationTimingEntry) f64 {
        return self.since(self._timing.dom_content_loaded_event_start);
    }
    pub fn getDomContentLoadedEventEnd(self: *const NavigationTimingEntry) f64 {
        return self.since(self._timing.dom_content_loaded_event_end);
    }
    pub fn getDomComplete(self: *const NavigationTimingEntry) f64 {
        return self.since(self._timing.dom_complete);
    }
    pub fn getLoadEventStart(self: *const NavigationTimingEntry) f64 {
        return self.since(self._timing.load_event_start);
    }
    pub fn getLoadEventEnd(self: *const NavigationTimingEntry) f64 {
        return self.since(self._timing.load_event_end);
    }
    /// Unload timing and redirects of the previous document are not tracked.
    pub fn getZero(_: *const NavigationTimingEntry) f64 {
        return 0;
    }
    pub fn getRedirectCount(_: *const NavigationTimingEntry) u32 {
        return 0;
    }
    pub fn getType(_: *const NavigationTimingEntry) []const u8 {
        return "navigate";
    }

    /// The resource members followed by the document milestones.
    pub fn toJSON(self: *const NavigationTimingEntry, exec: *const js.Execution) !js.Object {
        const object = exec.context.local.?.newObject();
        const resource = self._proto.toJSON();
        inline for (@typeInfo(ResourceTimingEntry.Json).@"struct".field_names) |field| {
            _ = try object.set(field, @field(resource, field), .{});
        }
        _ = try object.set("unloadEventStart", @as(u32, 0), .{});
        _ = try object.set("unloadEventEnd", @as(u32, 0), .{});
        _ = try object.set("domInteractive", self.getDomInteractive(), .{});
        _ = try object.set("domContentLoadedEventStart", self.getDomContentLoadedEventStart(), .{});
        _ = try object.set("domContentLoadedEventEnd", self.getDomContentLoadedEventEnd(), .{});
        _ = try object.set("domComplete", self.getDomComplete(), .{});
        _ = try object.set("loadEventStart", self.getLoadEventStart(), .{});
        _ = try object.set("loadEventEnd", self.getLoadEventEnd(), .{});
        _ = try object.set("type", self.getType(), .{});
        _ = try object.set("redirectCount", self.getRedirectCount(), .{});
        return object;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(NavigationTimingEntry);

        pub const Meta = struct {
            pub const name = "PerformanceNavigationTiming";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const unloadEventStart = bridge.accessor(NavigationTimingEntry.getZero, null, .{});
        pub const unloadEventEnd = bridge.accessor(NavigationTimingEntry.getZero, null, .{});
        pub const activationStart = bridge.accessor(NavigationTimingEntry.getZero, null, .{});
        pub const domInteractive = bridge.accessor(NavigationTimingEntry.getDomInteractive, null, .{});
        pub const domContentLoadedEventStart = bridge.accessor(NavigationTimingEntry.getDomContentLoadedEventStart, null, .{});
        pub const domContentLoadedEventEnd = bridge.accessor(NavigationTimingEntry.getDomContentLoadedEventEnd, null, .{});
        pub const domComplete = bridge.accessor(NavigationTimingEntry.getDomComplete, null, .{});
        pub const loadEventStart = bridge.accessor(NavigationTimingEntry.getLoadEventStart, null, .{});
        pub const loadEventEnd = bridge.accessor(NavigationTimingEntry.getLoadEventEnd, null, .{});
        pub const @"type" = bridge.accessor(NavigationTimingEntry.getType, null, .{});
        pub const redirectCount = bridge.accessor(NavigationTimingEntry.getRedirectCount, null, .{});
        pub const toJSON = bridge.function(NavigationTimingEntry.toJSON, .{});
    };
};

pub const Mark = struct {
    _proto: *Entry,
    _detail: ?js.Value.Global,

    const Options = struct {
        detail: ?js.Value = null,
        startTime: ?f64 = null,
    };

    pub fn init(name: []const u8, _opts: ?Options, now_ms: f64, frame: *Frame) !*Mark {
        const opts = _opts orelse Options{};
        const start_time = opts.startTime orelse now_ms;

        const detail = if (opts.detail) |d| try d.persist() else null;
        const m = try frame._factory.create(Mark{
            ._proto = undefined,
            ._detail = detail,
        });

        const entry = try frame._factory.create(Entry{
            ._start_time = start_time,
            ._name = try frame.dupeString(name),
            ._type = .{ .mark = m },
        });
        m._proto = entry;
        return m;
    }

    pub fn getDetail(self: *const Mark) ?js.Value.Global {
        return self._detail;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Mark);

        pub const Meta = struct {
            pub const name = "PerformanceMark";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const detail = bridge.accessor(Mark.getDetail, null, .{});
    };
};

pub const Measure = struct {
    _proto: *Entry,
    _detail: ?js.Value.Global,

    const Options = struct {
        detail: ?js.Value = null,
        start: ?TimestampOrMark,
        end: ?TimestampOrMark,
        duration: ?f64 = null,

        const TimestampOrMark = union(enum) {
            timestamp: f64,
            mark: []const u8,
        };
    };

    pub fn init(
        name: []const u8,
        maybe_detail: ?js.Value,
        start_timestamp: f64,
        end_timestamp: f64,
        maybe_duration: ?f64,
        frame: *Frame,
    ) !*Measure {
        const duration = maybe_duration orelse (end_timestamp - start_timestamp);
        if (duration < 0.0) {
            return error.TypeError;
        }

        const detail = if (maybe_detail) |d| try d.persist() else null;
        const m = try frame._factory.create(Measure{
            ._proto = undefined,
            ._detail = detail,
        });

        const entry = try frame._factory.create(Entry{
            ._start_time = start_timestamp,
            ._duration = duration,
            ._name = try frame.dupeString(name),
            ._type = .{ .measure = m },
        });
        m._proto = entry;
        return m;
    }

    pub fn getDetail(self: *const Measure) ?js.Value.Global {
        return self._detail;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Measure);

        pub const Meta = struct {
            pub const name = "PerformanceMeasure";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const detail = bridge.accessor(Measure.getDetail, null, .{});
    };
};

/// PerformanceTiming — Navigation Timing Level 1 (legacy, but widely used).
/// https://developer.mozilla.org/en-US/docs/Web/API/PerformanceTiming
pub const PerformanceTiming = struct {
    navigation_start: f64 = 0,
    unload_event_start: f64 = 0,
    unload_event_end: f64 = 0,
    redirect_start: f64 = 0,
    redirect_end: f64 = 0,
    fetch_start: f64 = 0,
    domain_lookup_start: f64 = 0,
    domain_lookup_end: f64 = 0,
    connect_start: f64 = 0,
    connect_end: f64 = 0,
    secure_connection_start: f64 = 0,
    request_start: f64 = 0,
    response_start: f64 = 0,
    response_end: f64 = 0,
    dom_loading: f64 = 0,
    dom_interactive: f64 = 0,
    dom_content_loaded_event_start: f64 = 0,
    dom_content_loaded_event_end: f64 = 0,
    dom_complete: f64 = 0,
    load_event_start: f64 = 0,
    load_event_end: f64 = 0,

    fn epochMs() f64 {
        return @as(f64, @floatFromInt(datetime.milliTimestamp(.clock)));
    }

    fn timingMs(value: f64) f64 {
        if (value <= 0) return 0;
        return @floatFromInt(@as(i64, @intFromFloat(value)));
    }

    pub fn recordNavigationStart(self: *PerformanceTiming) void {
        const t = epochMs();
        const base = @as(i64, @intFromFloat(t));
        self.navigation_start = @floatFromInt(base);
        self.unload_event_start = 0;
        self.unload_event_end = 0;
        self.redirect_start = 0;
        self.redirect_end = 0;
        self.fetch_start = @floatFromInt(base);
        self.domain_lookup_start = @floatFromInt(base);
        self.domain_lookup_end = @floatFromInt(base + 1);
        self.connect_start = @floatFromInt(base);
        self.connect_end = @floatFromInt(base + 2);
        self.secure_connection_start = @floatFromInt(base + 1);
        self.request_start = @floatFromInt(base + 3);
        self.response_start = 0;
        self.response_end = 0;
        self.dom_loading = 0;
        self.dom_interactive = 0;
        self.dom_content_loaded_event_start = 0;
        self.dom_content_loaded_event_end = 0;
        self.dom_complete = 0;
        self.load_event_start = 0;
        self.load_event_end = 0;
    }

    fn stampTiming(start: f64, span_ms: f64, numer: i64, denom: i64) f64 {
        const base = @as(i64, @intFromFloat(start));
        const span = @as(i64, @intFromFloat(@max(span_ms, 1)));
        return @floatFromInt(base + @divTrunc(span * numer, denom));
    }

    pub fn recordResponseStart(self: *PerformanceTiming) void {
        const t = epochMs();
        if (self.response_start == 0) self.response_start = t;
        if (self.response_end == 0) self.response_end = t;
        if (self.dom_loading == 0) self.dom_loading = t;
    }

    pub fn recordDomInteractive(self: *PerformanceTiming) void {
        const t = epochMs();
        const start = if (self.navigation_start > 0) self.navigation_start else t - 120;
        const span = @max(t - start, 25);
        if (self.dom_interactive == 0) {
            self.dom_interactive = stampTiming(start, span, 78, 100);
        }
        if (self.dom_content_loaded_event_start == 0) {
            self.dom_content_loaded_event_start = stampTiming(start, span, 82, 100);
            self.dom_content_loaded_event_end = stampTiming(start, span, 84, 100);
        }
    }

    pub fn recordDocumentComplete(self: *PerformanceTiming) void {
        const t = epochMs();
        const start = if (self.navigation_start > 0) self.navigation_start else t - 300;
        if (self.response_start > 0 and self.dom_content_loaded_event_end > 0) {
            const dce = @as(i64, @intFromFloat(self.dom_content_loaded_event_end));
            const load_end = @max(@as(i64, @intFromFloat(t)), dce);
            if (self.dom_complete == 0) self.dom_complete = @floatFromInt(load_end);
            if (self.load_event_start == 0) self.load_event_start = @floatFromInt(load_end);
            self.load_event_end = @floatFromInt(load_end);
            return;
        }
        const span = @max(t - start, 40);
        if (self.response_start == 0) self.response_start = stampTiming(start, span, 12, 100);
        if (self.response_end == 0) self.response_end = stampTiming(start, span, 22, 100);
        if (self.dom_loading == 0) self.dom_loading = stampTiming(start, span, 28, 100);
        if (self.dom_interactive == 0) self.dom_interactive = stampTiming(start, span, 52, 100);
        if (self.dom_content_loaded_event_start == 0) self.dom_content_loaded_event_start = stampTiming(start, span, 55, 100);
        if (self.dom_content_loaded_event_end == 0) self.dom_content_loaded_event_end = stampTiming(start, span, 57, 100);
        self.dom_complete = stampTiming(start, span, 86, 100);
        self.load_event_start = stampTiming(start, span, 88, 100);
        self.load_event_end = t;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(PerformanceTiming);

        pub const Meta = struct {
            pub const name = "PerformanceTiming";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const navigationStart = bridge.accessor(PerformanceTiming.getNavigationStart, null, .{ .deletable = false });
        pub const unloadEventStart = bridge.accessor(PerformanceTiming.getUnloadEventStart, null, .{ .deletable = false });
        pub const unloadEventEnd = bridge.accessor(PerformanceTiming.getUnloadEventEnd, null, .{ .deletable = false });
        pub const redirectStart = bridge.accessor(PerformanceTiming.getRedirectStart, null, .{ .deletable = false });
        pub const redirectEnd = bridge.accessor(PerformanceTiming.getRedirectEnd, null, .{ .deletable = false });
        pub const fetchStart = bridge.accessor(PerformanceTiming.getFetchStart, null, .{ .deletable = false });
        pub const domainLookupStart = bridge.accessor(PerformanceTiming.getDomainLookupStart, null, .{ .deletable = false });
        pub const domainLookupEnd = bridge.accessor(PerformanceTiming.getDomainLookupEnd, null, .{ .deletable = false });
        pub const connectStart = bridge.accessor(PerformanceTiming.getConnectStart, null, .{ .deletable = false });
        pub const connectEnd = bridge.accessor(PerformanceTiming.getConnectEnd, null, .{ .deletable = false });
        pub const secureConnectionStart = bridge.accessor(PerformanceTiming.getSecureConnectionStart, null, .{ .deletable = false });
        pub const requestStart = bridge.accessor(PerformanceTiming.getRequestStart, null, .{ .deletable = false });
        pub const responseStart = bridge.accessor(PerformanceTiming.getResponseStart, null, .{ .deletable = false });
        pub const responseEnd = bridge.accessor(PerformanceTiming.getResponseEnd, null, .{ .deletable = false });
        pub const domLoading = bridge.accessor(PerformanceTiming.getDomLoading, null, .{ .deletable = false });
        pub const domInteractive = bridge.accessor(PerformanceTiming.getDomInteractive, null, .{ .deletable = false });
        pub const domContentLoadedEventStart = bridge.accessor(PerformanceTiming.getDomContentLoadedEventStart, null, .{ .deletable = false });
        pub const domContentLoadedEventEnd = bridge.accessor(PerformanceTiming.getDomContentLoadedEventEnd, null, .{ .deletable = false });
        pub const domComplete = bridge.accessor(PerformanceTiming.getDomComplete, null, .{ .deletable = false });
        pub const loadEventStart = bridge.accessor(PerformanceTiming.getLoadEventStart, null, .{ .deletable = false });
        pub const loadEventEnd = bridge.accessor(PerformanceTiming.getLoadEventEnd, null, .{ .deletable = false });
        pub const toJSON = bridge.function(PerformanceTiming.toJSON, .{});
    };

    pub fn getNavigationStart(self: *const PerformanceTiming) f64 {
        return timingMs(self.navigation_start);
    }
    pub fn getUnloadEventStart(self: *const PerformanceTiming) f64 {
        return self.unload_event_start;
    }
    pub fn getUnloadEventEnd(self: *const PerformanceTiming) f64 {
        return self.unload_event_end;
    }
    pub fn getRedirectStart(self: *const PerformanceTiming) f64 {
        return self.redirect_start;
    }
    pub fn getRedirectEnd(self: *const PerformanceTiming) f64 {
        return self.redirect_end;
    }
    pub fn getFetchStart(self: *const PerformanceTiming) f64 {
        return self.fetch_start;
    }
    pub fn getDomainLookupStart(self: *const PerformanceTiming) f64 {
        return self.domain_lookup_start;
    }
    pub fn getDomainLookupEnd(self: *const PerformanceTiming) f64 {
        return self.domain_lookup_end;
    }
    pub fn getConnectStart(self: *const PerformanceTiming) f64 {
        return self.connect_start;
    }
    pub fn getConnectEnd(self: *const PerformanceTiming) f64 {
        return self.connect_end;
    }
    pub fn getSecureConnectionStart(self: *const PerformanceTiming) f64 {
        return self.secure_connection_start;
    }
    pub fn getRequestStart(self: *const PerformanceTiming) f64 {
        return self.request_start;
    }
    pub fn getResponseStart(self: *const PerformanceTiming) f64 {
        return timingMs(self.response_start);
    }
    pub fn getResponseEnd(self: *const PerformanceTiming) f64 {
        return timingMs(self.response_end);
    }
    pub fn getDomLoading(self: *const PerformanceTiming) f64 {
        return timingMs(self.dom_loading);
    }
    pub fn getDomInteractive(self: *const PerformanceTiming) f64 {
        return timingMs(self.dom_interactive);
    }
    pub fn getDomContentLoadedEventStart(self: *const PerformanceTiming) f64 {
        return self.dom_content_loaded_event_start;
    }
    pub fn getDomContentLoadedEventEnd(self: *const PerformanceTiming) f64 {
        return self.dom_content_loaded_event_end;
    }
    pub fn getDomComplete(self: *const PerformanceTiming) f64 {
        return self.dom_complete;
    }
    pub fn getLoadEventStart(self: *const PerformanceTiming) f64 {
        return self.load_event_start;
    }
    pub fn getLoadEventEnd(self: *const PerformanceTiming) f64 {
        return self.load_event_end;
    }

    /// Navigation Timing Level 1 exposes a serializable snapshot of the
    /// legacy `performance.timing` object. Keep this derived from public
    /// getters so its values match direct property reads.
    pub fn toJSON(self: *const PerformanceTiming) struct {
        navigationStart: f64,
        unloadEventStart: f64,
        unloadEventEnd: f64,
        redirectStart: f64,
        redirectEnd: f64,
        fetchStart: f64,
        domainLookupStart: f64,
        domainLookupEnd: f64,
        connectStart: f64,
        connectEnd: f64,
        secureConnectionStart: f64,
        requestStart: f64,
        responseStart: f64,
        responseEnd: f64,
        domLoading: f64,
        domInteractive: f64,
        domContentLoadedEventStart: f64,
        domContentLoadedEventEnd: f64,
        domComplete: f64,
        loadEventStart: f64,
        loadEventEnd: f64,
    } {
        return .{
            .navigationStart = self.getNavigationStart(),
            .unloadEventStart = self.getUnloadEventStart(),
            .unloadEventEnd = self.getUnloadEventEnd(),
            .redirectStart = self.getRedirectStart(),
            .redirectEnd = self.getRedirectEnd(),
            .fetchStart = self.getFetchStart(),
            .domainLookupStart = self.getDomainLookupStart(),
            .domainLookupEnd = self.getDomainLookupEnd(),
            .connectStart = self.getConnectStart(),
            .connectEnd = self.getConnectEnd(),
            .secureConnectionStart = self.getSecureConnectionStart(),
            .requestStart = self.getRequestStart(),
            .responseStart = self.getResponseStart(),
            .responseEnd = self.getResponseEnd(),
            .domLoading = self.getDomLoading(),
            .domInteractive = self.getDomInteractive(),
            .domContentLoadedEventStart = self.getDomContentLoadedEventStart(),
            .domContentLoadedEventEnd = self.getDomContentLoadedEventEnd(),
            .domComplete = self.getDomComplete(),
            .loadEventStart = self.getLoadEventStart(),
            .loadEventEnd = self.getLoadEventEnd(),
        };
    }
};

// PerformanceNavigation implements the Navigation Timing Level 1 API.
// https://www.w3.org/TR/navigation-timing/#sec-navigation-navigation-timing-interface
// Stub implementation — returns 0 for type (TYPE_NAVIGATE) and 0 for redirectCount.
pub const PerformanceNavigation = struct {
    // Padding to avoid zero-size struct, which causes identity_map pointer collisions.
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(PerformanceNavigation);

        pub const Meta = struct {
            pub const name = "PerformanceNavigation";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
            pub const empty_with_no_proto = true;
        };

        pub const @"type" = bridge.attribute(0, .{});
        pub const redirectCount = bridge.attribute(0, .{});

        // Generated by compatibility/bindings/fill.mjs from the pinned WebIDL.
        pub const TYPE_BACK_FORWARD = bridge.property(2, .{ .template = true });
        pub const TYPE_NAVIGATE = bridge.property(0, .{ .template = true });
        pub const TYPE_RELOAD = bridge.property(1, .{ .template = true });
        pub const TYPE_RESERVED = bridge.property(255, .{ .template = true });
    };
};

/// Feature-detection surface required by the Event Timing API and web-vitals.
/// Event entries themselves use PerformanceEntry's shared backing object; this
/// interface exists so `PerformanceEventTiming.prototype.interactionId` is
/// observable by libraries before they register an INP observer.
pub const PerformanceEventTiming = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(PerformanceEventTiming);

        pub const Meta = struct {
            pub const name = "PerformanceEventTiming";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
            pub const empty_with_no_proto = true;
        };

        pub const interactionId = bridge.attribute(0, .{});
    };
};

const testing = @import("../../../../testing/testing.zig");
test "Performance: the coarsened clock never runs backwards" {
    var previous = coarsenTimestamp(0);
    var micros: u64 = 1;
    while (micros < 200_000) : (micros += 1) {
        const current = coarsenTimestamp(micros);
        try std.testing.expect(current >= previous);
        previous = current;
    }
}

test "Performance: recorded timestamps share the clock of now()" {
    var performance = Performance.init();
    performance._monotonic_origin_us = 0;
    // 1_000_049 rounds down, so the raw reading is ahead of the clock.
    for ([_]u64{ 1_000_000, 1_000_049, 1_000_050, 1_234_567 }) |raw| {
        const expected = @as(f64, @floatFromInt(coarsenTimestamp(raw))) / 1000.0;
        try std.testing.expectEqual(expected, performance.relativeTime(raw));
    }
}

test "WebApi: Resource Timing" {
    try testing.htmlRunner("performance/resource_timing.html", .{});
}
