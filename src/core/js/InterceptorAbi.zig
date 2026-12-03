const std = @import("std");
const v8 = @import("js.zig").v8;

// V8 15.8.62.87, include/v8-template.h: Intercepted : uint32_t.
// Do not use the legacy callback typedefs in the v0.1.0 translated header.
pub const Result = enum(u32) {
    yes = 0,
    no = 1,
};

pub fn fromHandled(handled: u8) Result {
    return if (handled != 0) .yes else .no;
}

const Info = ?*const v8.PropertyCallbackInfo;
const Name = ?*const v8.Name;
const Value = ?*const v8.Value;
pub const IndexedGetter = *const fn (u32, Info) callconv(.c) Result;
pub const IndexedSetter = *const fn (u32, Value, Info) callconv(.c) Result;
pub const NamedGetter = *const fn (Name, Info) callconv(.c) Result;
pub const NamedSetter = *const fn (Name, Value, Info) callconv(.c) Result;
pub const Enumerator = *const fn (Info) callconv(.c) void;

pub const IndexedConfiguration = extern struct {
    getter: ?IndexedGetter,
    setter: ?IndexedSetter,
    query: ?IndexedGetter,
    deleter: ?IndexedGetter,
    enumerator: ?Enumerator,
    definer: ?*const fn (u32, ?*const v8.PropertyDescriptor, Info) callconv(.c) Result,
    descriptor: ?IndexedGetter,
    index_of: ?*const anyopaque = null,
    iterable_to_list: ?*const anyopaque = null,
    data: Value,
    flags: v8.PropertyHandlerFlags,
};

pub const NamedConfiguration = extern struct {
    getter: ?NamedGetter,
    setter: ?NamedSetter,
    query: ?NamedGetter,
    deleter: ?NamedGetter,
    enumerator: ?Enumerator,
    definer: ?*const fn (Name, ?*const v8.PropertyDescriptor, Info) callconv(.c) Result,
    descriptor: ?NamedGetter,
    data: Value,
    flags: v8.PropertyHandlerFlags,
};

// The pinned C++ wrapper passes a native C++ configuration by reference.
// Only cast at this boundary; the callback functions themselves use the
// native return ABI, not the outdated C header's u8/void declarations.
pub fn setIndexed(template: ?*const v8.ObjectTemplate, configuration: IndexedConfiguration) void {
    v8.v8__ObjectTemplate__SetIndexedHandler(template, @ptrCast(&configuration));
}

pub fn setNamed(template: ?*const v8.ObjectTemplate, configuration: NamedConfiguration) void {
    v8.v8__ObjectTemplate__SetNamedHandler(template, @ptrCast(&configuration));
}

test "V8 migration: interceptor return ABI" {
    try std.testing.expectEqual(@as(usize, 4), @sizeOf(Result));
    try std.testing.expectEqual(@as(u32, 0), @intFromEnum(fromHandled(1)));
    try std.testing.expectEqual(@as(u32, 1), @intFromEnum(fromHandled(0)));
    const ptr_size = @sizeOf(usize);
    try std.testing.expectEqual(9 * ptr_size, @offsetOf(IndexedConfiguration, "data"));
    try std.testing.expectEqual(10 * ptr_size, @offsetOf(IndexedConfiguration, "flags"));
    try std.testing.expectEqual(7 * ptr_size, @offsetOf(NamedConfiguration, "data"));
    try std.testing.expectEqual(8 * ptr_size, @offsetOf(NamedConfiguration, "flags"));
}
