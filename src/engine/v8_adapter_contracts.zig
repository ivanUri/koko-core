//! V8-facing contract vocabulary for the Web Engine boundary.
//!
//! This file deliberately contains opaque IDs and callbacks only. The V8
//! implementation remains in core/js and can be replaced or adapted without
//! importing V8 into the engine contract layer.

pub const IsolateId = u64;
pub const ContextId = u64;
pub const RealmId = u64;
pub const HandleId = u64;
pub const FunctionId = u64;
pub const PromiseId = u64;

pub const ValueKind = enum { undefined, null, boolean, number, bigint, string, object, function, symbol };

pub const Exception = struct {
    name: []const u8,
    message: []const u8,
    stack: ?[]const u8 = null,
};

pub const Value = struct {
    isolate: IsolateId,
    handle: HandleId,
    kind: ValueKind,
};

pub const Adapter = struct {
    userdata: *anyopaque,
    create_isolate: *const fn (*anyopaque) anyerror!IsolateId,
    dispose_isolate: *const fn (*anyopaque, IsolateId) void,
    create_context: *const fn (*anyopaque, IsolateId, RealmId) anyerror!ContextId,
    dispose_context: *const fn (*anyopaque, ContextId) void,
    execute_script: *const fn (*anyopaque, ContextId, []const u8, []const u8) anyerror!Value,
    create_function: *const fn (*anyopaque, ContextId, []const u8) anyerror!FunctionId,
    create_promise: *const fn (*anyopaque, ContextId) anyerror!PromiseId,
    resolve_promise: *const fn (*anyopaque, PromiseId, Value) anyerror!void,
    reject_promise: *const fn (*anyopaque, PromiseId, Exception) anyerror!void,
    run_microtasks: *const fn (*anyopaque, IsolateId) anyerror!void,
    collect_garbage: *const fn (*anyopaque, IsolateId) void,
};

pub const HandleScope = struct {
    userdata: *anyopaque,
    open: *const fn (*anyopaque, ContextId) anyerror!void,
    close: *const fn (*anyopaque, ContextId) void,
};

pub const PersistentHandle = struct {
    userdata: *anyopaque,
    create: *const fn (*anyopaque, Value) anyerror!HandleId,
    reset: *const fn (*anyopaque, HandleId) void,
    make_weak: *const fn (*anyopaque, HandleId, *const fn (*anyopaque, HandleId) void, *anyopaque) anyerror!void,
};

pub const NativeBinding = struct {
    userdata: *anyopaque,
    install: *const fn (*anyopaque, ContextId, []const u8, FunctionId) anyerror!void,
    lookup: *const fn (*anyopaque, ContextId, []const u8) ?Value,
};
