//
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

const js = @import("js.zig");
const Frame = @import("../browser/Frame.zig");
const build_config = @import("build_config");

const v8 = js.v8;

const Caller = @import("Caller.zig");
const Context = @import("Context.zig");
const TaggedOpaque = @import("TaggedOpaque.zig");

const IS_DEBUG = @import("builtin").optimize == .debug;

/// A worker global has no Frame of its own: an injected `*Frame` there would be
/// the parent document, another realm whose `js.local` is not set and whose
/// scheduler, window and origin are not the worker's. An interface installed in
/// a worker must take `*Execution` or `*Page` instead.
fn assertRealmSafe(comptime T: type, comptime func: anytype) void {
    comptime {
        if (@typeInfo(@TypeOf(func)) != .@"fn") return;
        const params = @typeInfo(@TypeOf(func)).@"fn".param_types;
        if (params.len == 0) return;
        const Last = params[params.len - 1] orelse return;
        if (Last != *Frame and Last != *const Frame) return;
        // A lone `*Frame` on Frame's own binding is the receiver.
        if (params.len == 1 and (T == Frame)) return;
        @setEvalBranchQuota(200_000);
        for (ApiRegistry.WorkerJsApis ++ ApiRegistry.SharedWorkerJsApis ++ ApiRegistry.ServiceWorkerJsApis) |Api| {
            if (Api.bridge.type == T) {
                @compileError(@typeName(T) ++ " is exposed to workers but injects *Frame into " ++ @typeName(@TypeOf(func)));
            }
        }
    }
}

pub fn Builder(comptime T: type) type {
    return struct {
        pub const @"type" = T;
        pub const ClassId = u16;

        pub fn constructor(comptime func: anytype, comptime opts: Constructor.Opts) Constructor {
            return Constructor.init(T, func, opts);
        }

        pub fn accessor(comptime getter: anytype, comptime setter: anytype, comptime opts: Caller.Function.Opts) Accessor {
            return Accessor.init(T, getter, setter, opts);
        }

        pub fn function(comptime func: anytype, comptime opts: Caller.Function.Opts) Function {
            return Function.init(T, func, opts);
        }

        pub fn indexed(comptime getter_func: anytype, comptime enumerator_func: anytype, comptime opts: Indexed.Opts) Indexed {
            return Indexed.init(T, getter_func, enumerator_func, null, null, opts);
        }

        pub fn indexedWithSetterDeleter(comptime getter_func: anytype, comptime enumerator_func: anytype, setter_func: anytype, deleter_func: anytype, comptime opts: Indexed.Opts) Indexed {
            return Indexed.init(T, getter_func, enumerator_func, setter_func, deleter_func, opts);
        }

        pub fn namedIndexed(comptime getter_func: anytype, setter_func: anytype, deleter_func: anytype, comptime enumerator_func: anytype, comptime opts: NamedIndexed.Opts) NamedIndexed {
            return NamedIndexed.init(T, getter_func, setter_func, deleter_func, enumerator_func, opts);
        }

        pub fn iterator(comptime func: anytype, comptime opts: Iterator.Opts) Iterator {
            return Iterator.init(T, func, opts);
        }

        pub fn callable(comptime func: anytype, comptime opts: Callable.Opts) Callable {
            return Callable.init(T, func, opts);
        }

        pub fn property(value: anytype, opts: Property.Opts) Property {
            switch (@typeInfo(@TypeOf(value))) {
                .bool => return Property.init(.{ .bool = value }, opts),
                .null => return Property.init(.null, opts),
                .comptime_int, .int => return Property.init(.{ .int = value }, opts),
                .comptime_float, .float => return Property.init(.{ .float = value }, opts),
                .pointer => |ptr| switch (ptr.size) {
                    .one => {
                        const one_info = @typeInfo(ptr.child);
                        if (one_info == .array and one_info.array.child == u8) {
                            return Property.init(.{ .string = value }, opts);
                        }
                    },
                    else => {},
                },
                else => {},
            }
            @compileError("Property for " ++ @typeName(@TypeOf(value)) ++ " hasn't been defined yet");
        }

        // WebIDL attributes (e.g. Navigator.userAgent, Screen.width) MUST be
        // exposed as accessor properties on the interface prototype, not as
        // data properties. This means
        //   Object.getOwnPropertyDescriptor(Navigator.prototype, "userAgent")
        // returns {get: <native fn>, set: undefined, configurable: true,
        //          enumerable: true} — not {value: ..., writable: ...}.
        //
        // `attribute(value, ...)` is a shorthand for declaring a read-only
        // attribute whose value is a compile-time constant: it synthesizes a
        // tiny getter that returns `value` and routes through `accessor(...)`.
        // Use `accessor(getter, setter, ...)` directly when the value depends
        // on instance state.
        //
        // Use `property(...)` only for WebIDL constants (e.g. Node.ELEMENT_NODE)
        // which the spec defines as data properties.
        pub fn attribute(comptime value: anytype, comptime opts: Caller.Function.Opts) Accessor {
            const V = @TypeOf(value);
            const Closure = switch (@typeInfo(V)) {
                .bool => struct {
                    fn get(_: *const T) bool {
                        return value;
                    }
                },
                .comptime_int => struct {
                    fn get(_: *const T) i64 {
                        return value;
                    }
                },
                .int => struct {
                    fn get(_: *const T) V {
                        return value;
                    }
                },
                .comptime_float => struct {
                    fn get(_: *const T) f64 {
                        return value;
                    }
                },
                .float => struct {
                    fn get(_: *const T) V {
                        return value;
                    }
                },
                .null => struct {
                    fn get(_: *const T) ?bool {
                        return null;
                    }
                },
                .pointer => |ptr| switch (ptr.size) {
                    .one => blk: {
                        const child = @typeInfo(ptr.child);
                        if (child == .array and child.array.child == u8) {
                            break :blk struct {
                                fn get(_: *const T) []const u8 {
                                    return value;
                                }
                            };
                        }
                        @compileError("bridge.attribute: unsupported pointer type " ++ @typeName(V));
                    },
                    else => @compileError("bridge.attribute: unsupported pointer size for " ++ @typeName(V)),
                },
                else => @compileError("bridge.attribute: unsupported type " ++ @typeName(V)),
            };
            return Accessor.init(T, Closure.get, null, opts);
        }

        const PrototypeChainEntry = @import("TaggedOpaque.zig").PrototypeChainEntry;
        pub fn prototypeChain() [prototypeChainLength(T)]PrototypeChainEntry {
            var entries: [prototypeChainLength(T)]PrototypeChainEntry = undefined;

            entries[0] = .{ .offset = 0, .index = JsApiLookup.getId(T.JsApi) };

            if (entries.len == 1) {
                return entries;
            }

            var Prototype = T;
            inline for (entries[1..]) |*entry| {
                const Next = PrototypeType(Prototype).?;
                entry.* = .{
                    .index = JsApiLookup.getId(Next.JsApi),
                    .offset = @offsetOf(Prototype, "_proto"),
                };
                Prototype = Next;
            }
            return entries;
        }
    };
}

pub const Constructor = struct {
    arity: c_int,
    func: *const fn (?*const v8.FunctionCallbackInfo) callconv(.c) void,

    const Opts = struct {
        dom_exception: bool = false,
        // When true, the constructor function receives `new.target` (as a
        // js.Function) as its first parameter. Used by HTMLElement to support
        // direct instantiation of custom elements via `new MyElement()`.
        new_target: bool = false,
        /// Override WebIDL "length" when the Zig signature does not express it.
        length: ?usize = null,
    };

    fn init(comptime T: type, comptime func: anytype, comptime opts: Opts) Constructor {
        assertRealmSafe(T, func);
        return .{
            .arity = opts.length orelse comptime Function.getArity(@TypeOf(func), if (opts.new_target) 1 else 0),
            .func = struct {
                fn wrap(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
                    const v8_isolate = v8.v8__FunctionCallbackInfo__GetIsolate(handle).?;
                    var caller: Caller = undefined;
                    if (!caller.init(v8_isolate)) {
                        return;
                    }
                    defer caller.deinit();

                    caller.constructor(T, func, handle.?, .{
                        .dom_exception = opts.dom_exception,
                        .new_target = opts.new_target,
                    });
                }
            }.wrap,
        };
    }
};

pub const Function = struct {
    static: bool,
    ignore_receiver: bool = false,
    arity: usize,
    noop: bool = false,
    wpt_only: bool = false,
    js_name: ?[:0]const u8 = null,
    cache: ?Caller.Function.Opts.Caching = null,
    func: *const fn (?*const v8.FunctionCallbackInfo) callconv(.c) void,

    fn init(comptime T: type, comptime func: anytype, comptime opts: Caller.Function.Opts) Function {
        assertRealmSafe(T, func);
        return .{
            .cache = opts.cache,
            .static = opts.static,
            .ignore_receiver = opts.ignore_receiver,
            .wpt_only = opts.wpt_only,
            .js_name = if (opts.js_name) |n| n else null,
            .arity = opts.length orelse getArity(@TypeOf(func), if (opts.static) 0 else 1),
            .func = if (opts.noop) noopFunction else struct {
                fn wrap(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
                    Caller.Function.call(T, handle.?, func, opts);
                }
            }.wrap,
        };
    }

    pub fn noopFunction(_: ?*const v8.FunctionCallbackInfo) callconv(.c) void {}

    fn getArity(comptime T: type, comptime start: usize) usize {
        const Execution = js.Execution;

        const Page = @import("../browser/Page.zig");
        const Session = @import("../browser/Session.zig");

        var count: usize = 0;
        const params = @typeInfo(T).@"fn".param_types;
        for (params[start..]) |p| { // start at 1, skip self
            const PT = p.?;
            if (PT == *Frame or PT == *const Frame) {
                break;
            }

            if (PT == *Page or PT == *const Page) {
                break;
            }

            if (PT == *Execution or PT == *const Execution) {
                break;
            }

            if (PT == *Session or PT == *const Session) {
                break;
            }

            if (@typeInfo(PT) == .optional) {
                break;
            }
            count += 1;
        }
        return count;
    }
};

pub const Accessor = struct {
    static: bool = false,
    deletable: bool = true,
    wpt_only: bool = false,
    js_name: ?[:0]const u8 = null,
    cache: ?Caller.Function.Opts.Caching = null,
    getter: ?*const fn (?*const v8.FunctionCallbackInfo) callconv(.c) void = null,
    setter: ?*const fn (?*const v8.FunctionCallbackInfo) callconv(.c) void = null,

    fn init(comptime T: type, comptime getter: anytype, comptime setter: anytype, comptime opts: Caller.Function.Opts) Accessor {
        assertRealmSafe(T, getter);
        assertRealmSafe(T, setter);
        var accessor = Accessor{
            .cache = opts.cache,
            .static = opts.static,
            .wpt_only = opts.wpt_only,
            .deletable = opts.deletable,
            .js_name = opts.js_name,
        };

        if (@typeInfo(@TypeOf(getter)) != .null) {
            accessor.getter = struct {
                fn wrap(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
                    Caller.Function.call(T, handle.?, getter, opts);
                }
            }.wrap;
        }

        if (@typeInfo(@TypeOf(setter)) != .null) {
            accessor.setter = struct {
                fn wrap(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
                    Caller.Function.call(T, handle.?, setter, opts);
                }
            }.wrap;
        }

        return accessor;
    }
};

const InterceptorAbi = @import("InterceptorAbi.zig");

pub const Indexed = struct {
    getter: *const fn (idx: u32, handle: ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result,
    setter: ?*const fn (idx: u32, c_value: ?*const v8.Value, handle: ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result = null,
    deleter: ?*const fn (idx: u32, handle: ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result = null,
    enumerator: ?*const fn (handle: ?*const v8.PropertyCallbackInfo) callconv(.c) void,
    descriptor: ?*const fn (idx: u32, handle: ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result = null,

    const Opts = struct {
        as_typed_array: bool = false,
        null_as_undefined: bool = false,
        enumerable: bool = false,
        legacy_platform_receiver: bool = false,
    };

    fn init(comptime T: type, comptime getter: anytype, comptime enumerator: anytype, comptime setter: anytype, comptime deleter: anytype, comptime opts: Opts) Indexed {
        assertRealmSafe(T, getter);
        assertRealmSafe(T, enumerator);
        assertRealmSafe(T, setter);
        assertRealmSafe(T, deleter);
        const call_opts = comptime Caller.CallOpts{
            .as_typed_array = opts.as_typed_array,
            .null_as_undefined = opts.null_as_undefined,
            .legacy_platform_receiver = opts.legacy_platform_receiver,
        };

        var indexed = Indexed{
            .enumerator = null,
            .descriptor = null,
            .setter = null,
            .deleter = null,
            .getter = struct {
                fn wrap(idx: u32, handle: ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result {
                    const v8_isolate = v8.v8__PropertyCallbackInfo__GetIsolate(handle).?;
                    var caller: Caller = undefined;
                    if (!caller.init(v8_isolate)) {
                        return .yes;
                    }
                    defer caller.deinit();

                    return InterceptorAbi.fromHandled(caller.getIndex(T, getter, idx, handle.?, call_opts));
                }
            }.wrap,
        };

        if (@typeInfo(@TypeOf(enumerator)) != .null) {
            indexed.enumerator = struct {
                fn wrap(handle: ?*const v8.PropertyCallbackInfo) callconv(.c) void {
                    const v8_isolate = v8.v8__PropertyCallbackInfo__GetIsolate(handle).?;
                    var caller: Caller = undefined;
                    if (!caller.init(v8_isolate)) {
                        return;
                    }
                    defer caller.deinit();
                    _ = caller.getEnumerator(T, enumerator, handle.?, call_opts);
                }
            }.wrap;
        }

        if (@typeInfo(@TypeOf(setter)) != .null) {
            indexed.setter = struct {
                fn wrap(idx: u32, c_value: ?*const v8.Value, handle: ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result {
                    const v8_isolate = v8.v8__PropertyCallbackInfo__GetIsolate(handle).?;
                    var caller: Caller = undefined;
                    if (!caller.init(v8_isolate)) {
                        return .yes;
                    }
                    defer caller.deinit();
                    return InterceptorAbi.fromHandled(caller.setIndex(T, setter, idx, c_value.?, handle.?, call_opts));
                }
            }.wrap;
        }

        if (@typeInfo(@TypeOf(deleter)) != .null) {
            indexed.deleter = struct {
                fn wrap(idx: u32, handle: ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result {
                    const v8_isolate = v8.v8__PropertyCallbackInfo__GetIsolate(handle).?;
                    var caller: Caller = undefined;
                    if (!caller.init(v8_isolate)) {
                        return .yes;
                    }
                    defer caller.deinit();
                    return InterceptorAbi.fromHandled(caller.deleteIndex(T, deleter, idx, handle.?, call_opts));
                }
            }.wrap;
        }

        if (opts.enumerable) {
            indexed.descriptor = struct {
                fn wrap(idx: u32, handle: ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result {
                    const v8_isolate = v8.v8__PropertyCallbackInfo__GetIsolate(handle).?;
                    var caller: Caller = undefined;
                    if (!caller.init(v8_isolate)) {
                        return .yes;
                    }
                    defer caller.deinit();
                    return InterceptorAbi.fromHandled(caller.getIndexedDescriptor(T, getter, idx, handle.?, call_opts));
                }
            }.wrap;
        }

        return indexed;
    }
};

pub const NamedIndexed = struct {
    getter: *const fn (c_name: ?*const v8.Name, handle: ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result,
    setter: ?*const fn (c_name: ?*const v8.Name, c_value: ?*const v8.Value, handle: ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result = null,
    deleter: ?*const fn (c_name: ?*const v8.Name, handle: ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result = null,
    enumerator: ?*const fn (handle: ?*const v8.PropertyCallbackInfo) callconv(.c) void = null,
    descriptor: ?*const fn (c_name: ?*const v8.Name, handle: ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result = null,

    const Opts = struct {
        dom_exception: bool = false,
        as_typed_array: bool = false,
        null_as_undefined: bool = false,
        enumerable: bool = false,
        legacy_platform_receiver: bool = false,
    };

    fn init(comptime T: type, comptime getter: anytype, setter: anytype, deleter: anytype, comptime enumerator: anytype, comptime opts: Opts) NamedIndexed {
        assertRealmSafe(T, getter);
        assertRealmSafe(T, setter);
        assertRealmSafe(T, deleter);
        assertRealmSafe(T, enumerator);
        const call_opts = comptime Caller.CallOpts{
            .dom_exception = opts.dom_exception,
            .as_typed_array = opts.as_typed_array,
            .null_as_undefined = opts.null_as_undefined,
            .legacy_platform_receiver = opts.legacy_platform_receiver,
        };

        const getter_fn = struct {
            fn wrap(c_name: ?*const v8.Name, handle: ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result {
                const v8_isolate = v8.v8__PropertyCallbackInfo__GetIsolate(handle).?;
                var caller: Caller = undefined;
                if (!caller.init(v8_isolate)) {
                    return .yes;
                }
                defer caller.deinit();

                return InterceptorAbi.fromHandled(caller.getNamedIndex(T, getter, c_name.?, handle.?, call_opts));
            }
        }.wrap;

        const setter_fn = if (@typeInfo(@TypeOf(setter)) == .null) null else struct {
            fn wrap(c_name: ?*const v8.Name, c_value: ?*const v8.Value, handle: ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result {
                const v8_isolate = v8.v8__PropertyCallbackInfo__GetIsolate(handle).?;
                var caller: Caller = undefined;
                if (!caller.init(v8_isolate)) {
                    return .yes;
                }
                defer caller.deinit();

                return InterceptorAbi.fromHandled(caller.setNamedIndex(T, setter, c_name.?, c_value.?, handle.?, call_opts));
            }
        }.wrap;

        const deleter_fn = if (@typeInfo(@TypeOf(deleter)) == .null) null else struct {
            fn wrap(c_name: ?*const v8.Name, handle: ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result {
                const v8_isolate = v8.v8__PropertyCallbackInfo__GetIsolate(handle).?;
                var caller: Caller = undefined;
                if (!caller.init(v8_isolate)) {
                    return .yes;
                }
                defer caller.deinit();

                return InterceptorAbi.fromHandled(caller.deleteNamedIndex(T, deleter, c_name.?, handle.?, call_opts));
            }
        }.wrap;

        const enumerator_fn = if (@typeInfo(@TypeOf(enumerator)) == .null) null else struct {
            fn wrap(handle: ?*const v8.PropertyCallbackInfo) callconv(.c) void {
                const v8_isolate = v8.v8__PropertyCallbackInfo__GetIsolate(handle).?;
                var caller: Caller = undefined;
                if (!caller.init(v8_isolate)) {
                    return;
                }
                defer caller.deinit();
                _ = caller.getEnumerator(T, enumerator, handle.?, call_opts);
            }
        }.wrap;

        const descriptor_fn = if (opts.enumerable) struct {
            fn wrap(c_name: ?*const v8.Name, handle: ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result {
                const v8_isolate = v8.v8__PropertyCallbackInfo__GetIsolate(handle).?;
                var caller: Caller = undefined;
                if (!caller.init(v8_isolate)) {
                    return .yes;
                }
                defer caller.deinit();
                return InterceptorAbi.fromHandled(caller.getNamedDescriptor(T, getter, c_name.?, handle.?, call_opts));
            }
        }.wrap else null;

        return .{
            .getter = getter_fn,
            .setter = setter_fn,
            .deleter = deleter_fn,
            .enumerator = enumerator_fn,
            .descriptor = descriptor_fn,
        };
    }
};

pub const Iterator = struct {
    func: *const fn (?*const v8.FunctionCallbackInfo) callconv(.c) void,
    async: bool,

    const Opts = struct {
        async: bool = false,
        null_as_undefined: bool = false,
    };

    fn init(comptime T: type, comptime struct_or_func: anytype, comptime opts: Opts) Iterator {
        assertRealmSafe(T, struct_or_func);
        if (@typeInfo(@TypeOf(struct_or_func)) == .type) {
            return .{
                .async = opts.async,
                .func = struct {
                    fn wrap(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
                        const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
                        info.getReturnValue().set(info.getThis());
                    }
                }.wrap,
            };
        }

        return .{
            .async = opts.async,
            .func = struct {
                fn wrap(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
                    return Caller.Function.call(T, handle.?, struct_or_func, .{
                        .null_as_undefined = opts.null_as_undefined,
                    });
                }
            }.wrap,
        };
    }
};

pub const Callable = struct {
    func: *const fn (?*const v8.FunctionCallbackInfo) callconv(.c) void,

    const Opts = struct {
        null_as_undefined: bool = false,
    };

    fn init(comptime T: type, comptime func: anytype, comptime opts: Opts) Callable {
        assertRealmSafe(T, func);
        return .{ .func = struct {
            fn wrap(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
                Caller.Function.call(T, handle.?, func, .{
                    .null_as_undefined = opts.null_as_undefined,
                });
            }
        }.wrap };
    }
};

pub const Property = struct {
    value: Value,
    template: bool,
    readonly: bool,

    const Value = union(enum) {
        null,
        int: i64,
        float: f64,
        bool: bool,
        string: []const u8,
    };

    const Opts = struct {
        template: bool,
        readonly: bool = true,
    };

    fn init(value: Value, opts: Opts) Property {
        return .{
            .value = value,
            .template = opts.template,
            .readonly = opts.readonly,
        };
    }
};

pub fn unknownWindowPropertyCallback(c_name: ?*const v8.Name, handle: ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result {
    const v8_isolate = v8.v8__PropertyCallbackInfo__GetIsolate(handle).?;

    // During snapshot creation, there's no Context in embedder data yet.
    // I hate this check, but there doesn't seem to be a way to add this method
    // to the global, without triggering it during snapshot creation.
    const v8_context = v8.v8__Isolate__GetCurrentContext(v8_isolate) orelse return .no;
    const ctx: *Context = @ptrCast(@alignCast(v8.v8__Context__GetAlignedPointerFromEmbedderData(v8_context, 1) orelse return .no));

    var caller: Caller = undefined;
    caller.initWithContext(ctx, v8_context);
    defer caller.deinit();

    const local = &caller.local;

    var hs: js.HandleScope = undefined;
    hs.init(local.isolate);
    defer hs.deinit();

    const property: []const u8 = js.String.toSlice(.{ .local = local, .handle = @ptrCast(c_name.?) }) catch {
        return .no;
    };

    // The named interceptor belongs to its holder's Window. Never fall
    // back to the caller's document when a foreign/detached holder has no
    // live creation context: that can look up names in the wrong realm.
    const pc = Caller.PropertyCallbackInfo{ .handle = handle.? };
    const lookup_frame: ?*Frame = blk: {
        const holder = pc.getHolder();
        const creation = v8.v8__Object__GetCreationContext(holder) orelse break :blk null;
        const ptr = v8.v8__Context__GetAlignedPointerFromEmbedderData(creation, 1) orelse break :blk null;
        const rctx: *Context = @ptrCast(@alignCast(ptr));
        break :blk switch (rctx.global) {
            .frame => |f| f,
            .worker => null,
        };
    };

    if (lookup_frame) |frame| {
        // HTML named access: direct child browsing contexts by name.
        if (frame.findNamedChildWindow(property)) |child_win| {
            const js_val = local.zigValueToJs(child_win, .{}) catch return .no;
            pc.getReturnValue().set(js_val);
            return .yes;
        }
        if (frame.document.getElementById(property, frame)) |el| {
            const js_val = local.zigValueToJs(el, .{}) catch return .no;
            pc.getReturnValue().set(js_val);
            return .yes;
        }
    }

    if (comptime IS_DEBUG) {
        if (std.mem.startsWith(u8, property, "__")) {
            // some frameworks will extend built-in types using a __ prefix
            // these should always be safe to ignore.
            return .no;
        }

        const ignored = std.StaticStringMap(void).initComptime(.{
            .{ "Deno", {} },
            .{ "process", {} },
            .{ "ShadyDOM", {} },
            .{ "ShadyCSS", {} },

            // a lot of sites seem to like having their own window.config.
            .{ "config", {} },

            .{ "litNonce", {} },
            .{ "litHtmlVersions", {} },
            .{ "litElementVersions", {} },
            .{ "litHtmlPolyfillSupport", {} },
            .{ "litElementHydrateSupport", {} },
            .{ "litElementPolyfillSupport", {} },
            .{ "reactiveElementVersions", {} },

            .{ "CLOSURE_FLAGS", {} },
            .{ "__REACT_DEVTOOLS_GLOBAL_HOOK__", {} },
            .{ "ApplePaySession", {} },
        });
        if (!ignored.has(property)) {
            var buf: [2048]u8 = undefined;
            const key = std.fmt.bufPrint(&buf, "Window:{s}", .{property}) catch return .no;
            logUnknownProperty(local, key) catch return .no;
        }
    }

    // not intercepted
    return .no;
}

// Only used for debugging
pub fn unknownObjectPropertyCallback(comptime JsApi: type) *const fn (?*const v8.Name, ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result {
    if (comptime !IS_DEBUG) {
        @compileError("unknownObjectPropertyCallback should only be used in debug builds");
    }

    return struct {
        fn wrap(c_name: ?*const v8.Name, handle: ?*const v8.PropertyCallbackInfo) callconv(.c) InterceptorAbi.Result {
            const v8_isolate = v8.v8__PropertyCallbackInfo__GetIsolate(handle).?;

            var caller: Caller = undefined;
            if (!caller.init(v8_isolate)) {
                return .yes;
            }
            defer caller.deinit();

            const local = &caller.local;

            var hs: js.HandleScope = undefined;
            hs.init(local.isolate);
            defer hs.deinit();

            const property: []const u8 = js.String.toSlice(.{ .local = local, .handle = @ptrCast(c_name.?) }) catch {
                return .no;
            };

            if (std.mem.startsWith(u8, property, "__")) {
                // some frameworks will extend built-in types using a __ prefix
                // these should always be safe to ignore.
                return .no;
            }

            if (std.mem.startsWith(u8, property, "jQuery")) {
                return .no;
            }

            if (JsApi == @import("../webapi/modules/cdata/Text.zig").JsApi or JsApi == @import("../webapi/modules/cdata/Comment.zig").JsApi) {
                if (std.mem.eql(u8, property, "tagName")) {
                    // knockout does this, a lot.
                    return .no;
                }
            }

            if (JsApi == @import("../webapi/modules/element/Html.zig").JsApi or JsApi == @import("../webapi/modules/dom/Element.zig").JsApi or JsApi == @import("../webapi/modules/element/html/Custom.zig").JsApi) {
                // react ?
                if (std.mem.eql(u8, property, "props")) return .no;
                if (std.mem.eql(u8, property, "hydrated")) return .no;
                if (std.mem.eql(u8, property, "isHydrated")) return .no;
            }

            if (JsApi == @import("../webapi/modules/console/Console.zig").JsApi) {
                if (std.mem.eql(u8, property, "firebug")) return .no;
            }

            const ignored = std.StaticStringMap(void).initComptime(.{});
            if (!ignored.has(property)) {
                var buf: [2048]u8 = undefined;
                const key = std.fmt.bufPrint(&buf, "{s}:{s}", .{ if (@hasDecl(JsApi.Meta, "name")) JsApi.Meta.name else @typeName(JsApi), property }) catch return .no;
                logUnknownProperty(local, key) catch return .no;
            }
            // not intercepted
            return .no;
        }
    }.wrap;
}

fn logUnknownProperty(local: *const js.Local, key: []const u8) !void {
    const ctx = local.ctx;
    const gop = try ctx.unknown_properties.getOrPut(ctx.arena, key);
    if (gop.found_existing) {
        gop.value_ptr.count += 1;
    } else {
        gop.key_ptr.* = try ctx.arena.dupe(u8, key);
        gop.value_ptr.* = .{
            .count = 1,
            .first_stack = try ctx.arena.dupe(u8, (try local.stackTrace()) orelse "???"),
        };
    }
}

// Given a Type, returns the length of the prototype chain, including self
fn prototypeChainLength(comptime T: type) usize {
    var l: usize = 1;
    var Next = T;
    while (PrototypeType(Next)) |N| {
        Next = N;
        l += 1;
    }
    return l;
}

// Given a Type, gets its prototype Type (if any)
fn PrototypeType(comptime T: type) ?type {
    if (!@hasField(T, "_proto")) {
        return null;
    }
    return Struct(std.meta.fieldInfo(T, ._proto).type);
}

//  T => T
// *T => T
pub fn Struct(comptime T: type) type {
    return switch (@typeInfo(T)) {
        .@"struct" => T,
        .pointer => |ptr| ptr.child,
        else => @compileError("Expecting Struct or *Struct, got: " ++ @typeName(T)),
    };
}

pub const JsApiLookup = struct {
    /// Integer type we use for `JsApiLookup` enum. Can be u8 at min.
    pub const BackingInt = std.math.IntFittingRange(0, @max(std.math.maxInt(u8), JsApis.len));

    /// Imagine we have a type `Cat` which has a getter:
    ///
    ///    fn get_owner(self: *Cat) *Owner {
    ///        return self.owner;
    ///    }
    ///
    /// When we execute `caller.getter`, we'll end up doing something like:
    ///
    ///    const res = @call(.auto, Cat.get_owner, .{cat_instance});
    ///
    /// How do we turn `res`, which is an *Owner, into something we can return
    /// to v8? We need the ObjectTemplate associated with Owner. How do we
    /// get that? Well, we store all the ObjectTemplates in an array that's
    /// tied to env. So we do something like:
    ///
    ///    env.templates[index_of_owner].initInstance(...);
    ///
    /// But how do we get that `index_of_owner`? `Index` is an enum
    /// that looks like:
    ///
    ///    pub const Enum = enum(BackingInt) {
    ///        cat = 0,
    ///        owner = 1,
    ///        ...
    ///    }
    ///
    /// (`BackingInt` is calculated at comptime regarding to interfaces we have)
    /// So to get the template index of `owner`, simply do:
    ///
    ///    const index_id = types.getId(@TypeOf(res));
    ///
    pub const Enum = blk: {
        @setEvalBranchQuota(100_000);
        var field_names: [JsApis.len][]const u8 = undefined;
        var field_values: [JsApis.len]BackingInt = undefined;
        for (JsApis, 0..) |JsApi, i| {
            field_names[i] = @typeName(JsApi);
            field_values[i] = @intCast(i);
        }

        break :blk @Enum(BackingInt, .exhaustive, &field_names, &field_values);
    };

    /// Returns a boolean indicating if a type exist in the lookup.
    pub inline fn has(t: type) bool {
        @setEvalBranchQuota(100_000);
        return @hasField(Enum, @typeName(t));
    }

    /// Returns the `Enum` for the given type.
    pub inline fn getIndex(t: type) Enum {
        @setEvalBranchQuota(100_000);
        return @field(Enum, @typeName(t));
    }

    /// Returns the ID for the given type.
    pub inline fn getId(t: type) BackingInt {
        @setEvalBranchQuota(100_000);
        return @backingInt(getIndex(t));
    }
};

pub const SubType = enum {
    @"error",
    array,
    arraybuffer,
    dataview,
    date,
    generator,
    iterator,
    map,
    node,
    promise,
    proxy,
    regexp,
    set,
    typedarray,
    wasmvalue,
    weakmap,
    weakset,
    webassemblymemory,
};

const ApiRegistry = @import("ApiRegistry.zig");

pub const PageJsApis = ApiRegistry.PageJsApis;
pub const WorkerJsApis = ApiRegistry.WorkerJsApis;
pub const SharedWorkerJsApis = ApiRegistry.SharedWorkerJsApis;
pub const ServiceWorkerJsApis = ApiRegistry.ServiceWorkerJsApis;
pub const WorkletJsApis = ApiRegistry.WorkletJsApis;
pub const JsApis = ApiRegistry.JsApis;

test "production page API list excludes the WPT WebDriver helper" {
    @setEvalBranchQuota(100_000);
    inline for (PageJsApis) |JsApi| {
        if (@hasDecl(JsApi.Meta, "name")) {
            try std.testing.expect(!std.mem.eql(u8, JsApi.Meta.name, "WebDriver"));
        }
    }
}
