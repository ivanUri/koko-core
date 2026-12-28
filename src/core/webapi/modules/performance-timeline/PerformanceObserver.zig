// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU Affero General Public License for more details.
//
// You should have received a copy of the GNU Affero General Public License
// along with this program.  If not, see <https://www.gnu.org/licenses/>.

const std = @import("std");
const RC = @import("../../../../support/rc.zig").RC;

const js = @import("../../../js/js.zig");
const Page = @import("../../../browser/Page.zig");
const Frame = @import("../../../browser/Frame.zig");
const RealmLifecycleKernel = @import("../../../../runtime/RealmLifecycleKernel.zig");
const Performance = @import("Performance.zig");

const log = @import("../../../../support/log.zig");
const Execution = js.Execution;

pub fn registerTypes() []const type {
    return &.{ PerformanceObserver, EntryList };
}

/// https://developer.mozilla.org/en-US/docs/Web/API/PerformanceObserver
const PerformanceObserver = @This();

// The JS wrapper, the owning frame registry, and an in-flight delivery
// snapshot are independent owners. The old implementation kept only a raw
// pointer in Frame._performance_observers, so V8 could finalize the wrapper
// while the frame still dereferenced it from a later scheduler task.
_rc: RC(u8) = .init(0),
_arena: std.mem.Allocator,
_registered_frame: ?*Frame = null,
/// Emitted when there are events with same interests.
_callback: js.Function.Global,
/// The threshold to deliver `PerformanceEventTiming` entries.
_duration_threshold: f64,
/// Entry types we're looking for are encoded as bit flags.
_interests: u16,
/// Entries this observer hold.
/// Don't mutate these; other observers may hold pointers to them.
_entries: std.ArrayList(*Performance.Entry),

const DefaultDurationThreshold: f64 = 104;

/// Creates a new PerformanceObserver object with the given observer callback.
pub fn init(callback: js.Function.Global, frame: *Frame) !*PerformanceObserver {
    const arena = try frame.getArena(.small, "PerformanceObserver");
    errdefer frame.releaseArena(arena);

    const self = try arena.create(PerformanceObserver);
    self.* = .{
        ._arena = arena,
        ._callback = callback,
        ._duration_threshold = DefaultDurationThreshold,
        ._interests = 0,
        ._entries = .empty,
    };
    return self;
}

pub fn deinit(self: *PerformanceObserver, page: *Page) void {
    if (self._registered_frame) |frame| {
        frame.detachPerformanceObserver(self);
        self._registered_frame = null;
    }
    page.releaseArena(self._arena);
}

pub fn acquireRef(self: *PerformanceObserver) void {
    self._rc.acquire();
}

pub fn releaseRef(self: *PerformanceObserver, page: *Page) void {
    self._rc.release(self, page);
}

const ObserveOptions = struct {
    buffered: bool = false,
    durationThreshold: f64 = DefaultDurationThreshold,
    entryTypes: ?[]const []const u8 = null,
    type: ?[]const u8 = null,
};

/// TODO: Support `buffered` option.
pub fn observe(
    self: *PerformanceObserver,
    maybe_options: ?ObserveOptions,
    frame: *Frame,
) !void {
    const options: ObserveOptions = maybe_options orelse .{};
    // Update threshold.
    self._duration_threshold = @max(@floor(options.durationThreshold / 8) * 8, 16);

    const entry_types: []const []const u8 = blk: {
        // More likely.
        if (options.type) |entry_type| {
            // Can't have both.
            if (options.entryTypes != null) {
                return error.TypeError;
            }

            break :blk &.{entry_type};
        }

        if (options.entryTypes) |entry_types| {
            break :blk entry_types;
        }

        return error.TypeError;
    };

    // Update entries.
    var interests: u16 = 0;
    for (entry_types) |entry_type| {
        const info = @typeInfo(Performance.Entry.Type.Enum).@"enum";
        inline for (info.field_names, info.field_values) |name, value| {
            if (std.mem.eql(u8, name, entry_type)) {
                const flag = @as(u16, 1) << @as(u16, @intCast(value));
                interests |= flag;
            }
        }
    }

    // Nothing has updated; no need to go further.
    if (interests == 0) {
        return;
    }

    // If we had no interests before, it means Page is not aware of
    // this observer.
    if (self._interests == 0) {
        try frame.registerPerformanceObserver(self);
    }

    // Update interests.
    self._interests = interests;

    // Deliver existing entries if buffered option is set.
    // Per spec, buffered is only valid with the type option, not entryTypes.
    // Delivery is async via a queued task, not synchronous.
    if (options.buffered and options.type != null and !self.hasRecords()) {
        for (frame.window._performance._entries.items) |entry| {
            if (self.interested(entry)) {
                try self._entries.append(frame.arena, entry);
            }
        }
        if (self.hasRecords()) {
            try frame.schedulePerformanceObserverDelivery();
        }
    }
}

pub fn disconnect(self: *PerformanceObserver, frame: *Frame) void {
    frame.unregisterPerformanceObserver(self);
    // Reset observer.
    self._duration_threshold = DefaultDurationThreshold;
    self._interests = 0;
    self._entries.clearRetainingCapacity();
}

/// Returns the current list of PerformanceEntry objects
/// stored in the performance observer, emptying it out.
pub fn takeRecords(self: *PerformanceObserver, frame: *Frame) ![]*Performance.Entry {
    // Use frame.arena instead of call_arena because this slice is wrapped in EntryList
    // and may be accessed later.
    const records = try frame.arena.dupe(*Performance.Entry, self._entries.items);
    self._entries.clearRetainingCapacity();
    return records;
}

pub fn getSupportedEntryTypes() []const []const u8 {
    return &.{
        "mark",
        "measure",
        "paint",
        "largest-contentful-paint",
        "layout-shift",
        "event",
        "first-input",
        "navigation",
        "resource",
    };
}

/// Returns true if observer interested with given entry.
pub fn interested(
    self: *const PerformanceObserver,
    entry: *const Performance.Entry,
) bool {
    // Event Timing observers receive only entries at or above their requested
    // duration threshold. first-input is delivered independently of it.
    if (entry._type == .event and entry._duration < self._duration_threshold) {
        return false;
    }
    const flag = @as(u16, 1) << @intCast(@backingInt(entry._type));
    return self._interests & flag != 0;
}

pub inline fn hasRecords(self: *const PerformanceObserver) bool {
    return self._entries.items.len > 0;
}

/// Runs the PerformanceObserver's callback with records; emptying it out.
pub fn dispatch(self: *PerformanceObserver, frame: *Frame) !void {
    const records = try self.takeRecords(frame);

    var ls: js.Local.Scope = undefined;
    frame.js.localScope(&ls);
    defer ls.deinit();

    var caught: js.TryCatch.Caught = undefined;
    ls.toLocal(self._callback).tryCall(void, .{ EntryList{ ._entries = records }, self }, &caught) catch |err| {
        log.err(.frame, "PerfObserver.dispatch", .{ .err = err, .caught = caught });
        return err;
    };
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(PerformanceObserver);

    pub const Meta = struct {
        pub const name = "PerformanceObserver";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = bridge.constructor(PerformanceObserver.init, .{ .dom_exception = true });

    pub const observe = bridge.function(PerformanceObserver.observe, .{ .dom_exception = true });
    pub const disconnect = bridge.function(PerformanceObserver.disconnect, .{});
    pub const takeRecords = bridge.function(PerformanceObserver.takeRecords, .{ .dom_exception = true });
    pub const supportedEntryTypes = bridge.accessor(PerformanceObserver.getSupportedEntryTypes, null, .{ .static = true });
};

/// List of performance events that were explicitly
/// observed via the observe() method.
/// https://developer.mozilla.org/en-US/docs/Web/API/PerformanceObserverEntryList
pub const EntryList = struct {
    _entries: []*Performance.Entry,

    pub fn getEntries(self: *const EntryList) []const *Performance.Entry {
        return self._entries;
    }

    pub fn getEntriesByType(self: *const EntryList, entry_type: []const u8, exec: *Execution) ![]const *Performance.Entry {
        return Performance.filterEntriesByType(exec.call_arena, self._entries, entry_type);
    }

    pub fn getEntriesByName(self: *const EntryList, name: []const u8, entry_type: ?[]const u8, exec: *Execution) ![]const *Performance.Entry {
        return Performance.filterEntriesByName(exec.call_arena, self._entries, name, entry_type);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(EntryList);

        pub const Meta = struct {
            pub const name = "PerformanceObserverEntryList";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const getEntries = bridge.function(EntryList.getEntries, .{});
        pub const getEntriesByType = bridge.function(EntryList.getEntriesByType, .{});
        pub const getEntriesByName = bridge.function(EntryList.getEntriesByName, .{});
    };
};
