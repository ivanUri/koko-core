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
const bridge = @import("bridge.zig");

const v8 = js.v8;
const log = @import("../../support/log.zig");
const JsApis = bridge.JsApis;
const PageJsApis = bridge.PageJsApis;
const WorkerJsApis = bridge.WorkerJsApis;
const SharedWorkerJsApis = bridge.SharedWorkerJsApis;
const ServiceWorkerJsApis = bridge.ServiceWorkerJsApis;
const IS_DEBUG = @import("builtin").optimize == .debug;

const Snapshot = @This();

const InterceptorAbi = @import("InterceptorAbi.zig");
const HtmlElement = @import("../webapi/modules/element/Html.zig");

const embedded_snapshot_blob = if (@import("build_config").snapshot_path) |path| @embedFile(path) else "";

// When creating our Snapshot, we use local function templates for every Zig type.
// You cannot, from what I can tell, create persisted FunctionTemplates at
// snapshot creation time. But you can embed those templates (or any other v8
// Data) so that it's available to contexts created from the snapshot. This is
// the starting index of those function templates, which we can extract. At
// creation time, in debug, we assert that this is actually a consecutive integer
// sequence
data_start: usize,

// The snapshot data (v8.StartupData is a ptr to the data and len).
startup_data: v8.StartupData,

// V8 doesn't know how to serialize external references, and pretty much any hook
// into Zig is an external reference (e.g. every accessor and function callback).
// When we create the snapshot, we give it an array with the address of every
// external reference. When we load the snapshot, we need to give it the same
// array with the exact same number of entries in the same order (but, of course
// cross-process, the value (address) might be different).
external_references: [countExternalReferences()]isize,

// Track whether this snapshot owns its data (was created in-process)
// If false, the data points into embedded_snapshot_blob and will not be freed
owns_data: bool = false,

pub fn load() !Snapshot {
    try @import("v8").verifyAbi();
    if (loadEmbedded()) |snapshot| {
        return snapshot;
    }
    return create();
}

fn loadEmbedded() ?Snapshot {
    // Binary format: [data_start: usize][blob data]
    const min_size = @sizeOf(usize) + 1000;
    if (embedded_snapshot_blob.len < min_size) {
        // our blob should be in the MB, this is just a quick sanity check
        return null;
    }

    const data_start = std.mem.readInt(usize, embedded_snapshot_blob[0..@sizeOf(usize)], .little);
    const blob = embedded_snapshot_blob[@sizeOf(usize)..];

    const startup_data = v8.StartupData{ .data = blob.ptr, .raw_size = @intCast(blob.len) };
    if (!v8.v8__StartupData__IsValid(startup_data)) {
        return null;
    }

    return .{
        .owns_data = false,
        .data_start = data_start,
        .startup_data = startup_data,
        .external_references = collectExternalReferences(),
    };
}

pub fn deinit(self: Snapshot) void {
    // Only free if we own the data (was created in-process)
    if (self.owns_data) {
        // V8 allocated this with `new char[]`, so we need to use the C++ delete[] operator
        v8.v8__StartupData__DELETE(self.startup_data.data);
    }
}

pub fn write(self: Snapshot, writer: *std.Io.Writer) !void {
    if (!self.isValid()) {
        return error.InvalidSnapshot;
    }

    try writer.writeInt(usize, self.data_start, .little);
    try writer.writeAll(self.startup_data.data[0..@intCast(self.startup_data.raw_size)]);
}

pub fn fromEmbedded(self: Snapshot) bool {
    // if the snapshot comes from the embedFile, then it'll be flagged as not
    // owning (aka, not needing to free) the data.
    return self.owns_data == false;
}

fn isValid(self: Snapshot) bool {
    return v8.v8__StartupData__IsValid(self.startup_data);
}

pub fn create() !Snapshot {
    try @import("v8").verifyAbi();
    var external_references = collectExternalReferences();

    var params: v8.CreateParams = undefined;
    v8.v8__Isolate__CreateParams__CONSTRUCT(&params);
    params.array_buffer_allocator = v8.v8__ArrayBuffer__Allocator__NewDefaultAllocator();
    defer v8.v8__ArrayBuffer__Allocator__DELETE(params.array_buffer_allocator.?);
    params.external_references = @ptrCast(&external_references);

    const snapshot_creator = v8.v8__SnapshotCreator__CREATE(&params);
    defer v8.v8__SnapshotCreator__DESTRUCT(snapshot_creator);

    var data_start: usize = 0;
    const isolate = v8.v8__SnapshotCreator__getIsolate(snapshot_creator).?;
    defer v8.v8__Isolate__LowMemoryNotification(isolate);

    {
        // CreateBlob, which we'll call once everything is setup, MUST NOT
        // be called from an active HandleScope. Hence we have this scope to
        // clean it up before we call CreateBlob
        var handle_scope: v8.HandleScope = undefined;
        v8.v8__HandleScope__CONSTRUCT(&handle_scope, isolate);
        defer v8.v8__HandleScope__DESTRUCT(&handle_scope);

        // Create templates for ALL types (JsApis)
        var templates: [JsApis.len]*const v8.FunctionTemplate = undefined;
        inline for (JsApis, 0..) |JsApi, i| {
            @setEvalBranchQuota(10_000);
            templates[i] = generateConstructor(JsApi, isolate);
            attachClass(JsApi, isolate, templates[i]);
        }

        // Set up prototype chains BEFORE attaching properties
        inline for (JsApis, 0..) |JsApi, i| {
            if (comptime protoIndexLookup(JsApi)) |proto_index| {
                v8.v8__FunctionTemplate__Inherit(templates[i], templates[proto_index]);
            }
        }

        // Add ALL templates to snapshot (done once, in any context)
        // We need a context to call AddData, so create a temporary one
        {
            const temp_context = v8.v8__Context__New(isolate, null, null);
            v8.v8__Context__Enter(temp_context);
            defer v8.v8__Context__Exit(temp_context);

            var last_data_index: usize = 0;
            inline for (JsApis, 0..) |_, i| {
                @setEvalBranchQuota(10_000);
                const data_index = v8.v8__SnapshotCreator__AddData(snapshot_creator, @ptrCast(templates[i]));
                if (i == 0) {
                    data_start = data_index;
                    last_data_index = data_index;
                } else {
                    if (data_index != last_data_index + 1) {
                        return error.InvalidDataIndex;
                    }
                    last_data_index = data_index;
                }
            }

            // V8 requires a default context. We could probably make this our
            // Page context, but having both the Page and Worker context be
            // added via addContext makes things a little more consistent.
            v8.v8__SnapshotCreator__setDefaultContext(snapshot_creator, temp_context);
        }

        {
            const Window = @import("../webapi/modules/html/Window.zig");
            const index = try createSnapshotContext(&PageJsApis, Window.JsApi, isolate, snapshot_creator.?, &templates);
            std.debug.assert(index == 0);
        }

        {
            const DedicatedWorkerGlobalScope = @import("../webapi/modules/workers/DedicatedWorkerGlobalScope.zig");
            const index = try createSnapshotContext(&WorkerJsApis, DedicatedWorkerGlobalScope.JsApi, isolate, snapshot_creator.?, &templates);
            std.debug.assert(index == 1);
        }

        {
            const SharedWorkerGlobalScope = @import("../webapi/modules/workers/SharedWorkerGlobalScope.zig");
            const index = try createSnapshotContext(&SharedWorkerJsApis, SharedWorkerGlobalScope.JsApi, isolate, snapshot_creator.?, &templates);
            std.debug.assert(index == 2);
        }

        {
            const ServiceWorkerGlobalScope = @import("../webapi/modules/workers/ServiceWorkerGlobalScope.zig");
            const index = try createSnapshotContext(&ServiceWorkerJsApis, ServiceWorkerGlobalScope.JsApi, isolate, snapshot_creator.?, &templates);
            std.debug.assert(index == 3);
        }
    }

    const blob = v8.v8__SnapshotCreator__createBlob(snapshot_creator, v8.kKeep);

    return .{
        .owns_data = true,
        .data_start = data_start,
        .startup_data = blob,
        .external_references = external_references,
    };
}

fn isExposedToContext(comptime JsApi: type, comptime GlobalScopeApi: type) bool {
    if (!@hasDecl(JsApi.Meta, "exposure_contexts")) return true;
    const global_name = GlobalScopeApi.Meta.name;
    inline for (JsApi.Meta.exposure_contexts) |exposure| {
        if (std.mem.eql(u8, exposure, "*") or
            (std.mem.eql(u8, global_name, "Window") and std.mem.eql(u8, exposure, "Window")) or
            (std.mem.eql(u8, global_name, "DedicatedWorkerGlobalScope") and
                (std.mem.eql(u8, exposure, "DedicatedWorker") or std.mem.eql(u8, exposure, "Worker"))) or
            (std.mem.eql(u8, global_name, "SharedWorkerGlobalScope") and
                (std.mem.eql(u8, exposure, "SharedWorker") or std.mem.eql(u8, exposure, "Worker"))) or
            (std.mem.eql(u8, global_name, "ServiceWorkerGlobalScope") and
                (std.mem.eql(u8, exposure, "ServiceWorker") or std.mem.eql(u8, exposure, "Worker")))) return true;
    }
    return false;
}

fn hasRegisteredGlobalName(names: []const []const u8, name: []const u8) bool {
    for (names) |registered| {
        if (std.mem.eql(u8, registered, name)) return true;
    }
    return false;
}

fn createSnapshotContext(
    comptime ContextApis: []const type,
    comptime GlobalScopeApi: type,
    isolate: *v8.Isolate,
    snapshot_creator: *v8.SnapshotCreator,
    templates: []*const v8.FunctionTemplate,
) !usize {
    // Create a global template that inherits from the GlobalScopeApi (Window or WorkerGlobalScope)
    const global_scope_index = comptime bridge.JsApiLookup.getId(GlobalScopeApi);
    const js_global = v8.v8__FunctionTemplate__New__DEFAULT(isolate);
    const class_name = v8.v8__String__NewFromUtf8(isolate, GlobalScopeApi.Meta.name.ptr, v8.kNormal, @intCast(GlobalScopeApi.Meta.name.len));
    v8.v8__FunctionTemplate__SetClassName(js_global, class_name);
    v8.v8__FunctionTemplate__Inherit(js_global, templates[global_scope_index]);

    const global_template = v8.v8__FunctionTemplate__InstanceTemplate(js_global).?;
    v8.v8__ObjectTemplate__SetInternalFieldCount(global_template, comptime countInternalFields(GlobalScopeApi));

    // Set up named/indexed handlers for Window's global object (for named element access like window.myDiv)
    if (comptime std.mem.eql(u8, GlobalScopeApi.Meta.name, "Window")) {
        InterceptorAbi.setNamed(global_template, .{
            .getter = bridge.unknownWindowPropertyCallback,
            .setter = null,
            .query = null,
            .deleter = null,
            .enumerator = null,
            .definer = null,
            .descriptor = null,
            .data = null,
            .flags = v8.kOnlyInterceptStrings | v8.kNonMasking,
        });
        InterceptorAbi.setIndexed(global_template, .{
            .getter = @import("../webapi/modules/html/Window.zig").JsApi.index.getter,
            .setter = null,
            .query = null,
            .deleter = null,
            .enumerator = null,
            .definer = null,
            .descriptor = null,
            .data = null,
            .flags = 0,
        });
    }

    const context = v8.v8__Context__New(isolate, global_template, null);
    v8.v8__Context__Enter(context);
    defer v8.v8__Context__Exit(context);

    // Initialize embedder data to null so callbacks can detect snapshot creation
    v8.v8__Context__SetAlignedPointerInEmbedderData(context, 1, null);

    const global_obj = v8.v8__Context__Global(context);

    // Attach constructors for this context's APIs to the global
    //
    // Handwritten registrations are the semantic owner of a Web API name. The
    // generated projection is still kept in JsApis so class IDs and snapshot
    // template indices remain stable, but it must not replace an earlier
    // same-named constructor with a surface stub. Keep this ownership state
    // local to snapshot construction so inherited V8 properties do not count
    // as registrations and no comptime O(n^2) scan is needed.
    var registered_global_names: [ContextApis.len * 2][]const u8 = undefined;
    var registered_global_name_count: usize = 0;
    inline for (ContextApis) |JsApi| {
        if (comptime !isExposedToContext(JsApi, GlobalScopeApi)) continue;
        if (@hasDecl(JsApi.Meta, "skip_global") and JsApi.Meta.skip_global == true) continue;
        if (@hasDecl(JsApi.Meta, "name")) {
            const name = JsApi.Meta.name;
            if (!hasRegisteredGlobalName(registered_global_names[0..registered_global_name_count], name)) {
                const template_index = comptime bridge.JsApiLookup.getId(JsApi);
                const func = v8.v8__FunctionTemplate__GetFunction(templates[template_index], context);
                if (@hasDecl(JsApi.Meta, "constructor_alias")) {
                    const alias = JsApi.Meta.constructor_alias;
                    if (!hasRegisteredGlobalName(registered_global_names[0..registered_global_name_count], alias)) {
                        const v8_class_name = v8.v8__String__NewFromUtf8(isolate, alias.ptr, v8.kNormal, @intCast(alias.len));
                        var maybe_result: v8.MaybeBool = undefined;
                        v8.v8__Object__Set(global_obj, context, v8_class_name, func, &maybe_result);
                        registered_global_names[registered_global_name_count] = alias;
                        registered_global_name_count += 1;
                    }

                    if (!hasRegisteredGlobalName(registered_global_names[0..registered_global_name_count], name)) {
                        const illegal_class_name = v8.v8__String__NewFromUtf8(isolate, name.ptr, v8.kNormal, @intCast(name.len));
                        var maybe_result2: v8.MaybeBool = undefined;
                        v8.v8__Object__DefineOwnProperty(global_obj, context, illegal_class_name, func, 0, &maybe_result2);
                        registered_global_names[registered_global_name_count] = name;
                        registered_global_name_count += 1;
                    }
                } else {
                    const v8_class_name = v8.v8__String__NewFromUtf8(isolate, name.ptr, v8.kNormal, @intCast(name.len));
                    var maybe_result: v8.MaybeBool = undefined;
                    // Web IDL: interface objects on the global are non-enumerable
                    // by default. Opt back in via JsApi.Meta.enumerable = true.
                    var properties: v8.PropertyAttribute = v8.DontEnum;
                    if (@hasDecl(JsApi.Meta, "enumerable") and JsApi.Meta.enumerable == true) {
                        properties = v8.None;
                    }
                    v8.v8__Object__DefineOwnProperty(global_obj, context, v8_class_name, func, properties, &maybe_result);
                    registered_global_names[registered_global_name_count] = name;
                    registered_global_name_count += 1;
                }
            }
        }
    }

    {
        // Delete built-in console so we can inject our own
        const console_key = v8.v8__String__NewFromUtf8(isolate, "console", v8.kNormal, 7);
        var maybe_deleted: v8.MaybeBool = undefined;
        v8.v8__Object__Delete(global_obj, context, console_key, &maybe_deleted);
        if (maybe_deleted.value == false) {
            return error.ConsoleDeleteError;
        }
    }

    // Set prototype chains on function objects
    // https://groups.google.com/g/v8-users/c/qAQQBmbi--8
    inline for (JsApis, 0..) |JsApi, i| {
        if (comptime protoIndexLookup(JsApi)) |proto_index| {
            const proto_func = v8.v8__FunctionTemplate__GetFunction(templates[proto_index], context);
            const proto_obj: *const v8.Object = @ptrCast(proto_func);

            const self_func = v8.v8__FunctionTemplate__GetFunction(templates[i], context);
            const self_obj: *const v8.Object = @ptrCast(self_func);

            var maybe_result: v8.MaybeBool = undefined;
            v8.v8__Object__SetPrototype(self_obj, context, proto_obj, &maybe_result);
        }
    }

    {
        // DOMException is an Error subclass. Configure that relationship through
        // the V8 object API so snapshot creation does not depend on compiling a
        // JavaScript statement in an increasingly large global context.
        const prototype_key = v8.v8__String__NewFromUtf8(isolate, "prototype", v8.kNormal, 9);
        const dom_exception_key = v8.v8__String__NewFromUtf8(isolate, "DOMException", v8.kNormal, 12);
        const error_key = v8.v8__String__NewFromUtf8(isolate, "Error", v8.kNormal, 5);
        const dom_exception = v8.v8__Object__Get(global_obj, context, dom_exception_key) orelse
            return error.DomExceptionPrototypeSetupFailed;
        const error_constructor = v8.v8__Object__Get(global_obj, context, error_key) orelse
            return error.DomExceptionPrototypeSetupFailed;
        const dom_exception_prototype = v8.v8__Object__Get(@ptrCast(dom_exception), context, prototype_key) orelse
            return error.DomExceptionPrototypeSetupFailed;
        const error_prototype = v8.v8__Object__Get(@ptrCast(error_constructor), context, prototype_key) orelse
            return error.DomExceptionPrototypeSetupFailed;
        var maybe_result: v8.MaybeBool = undefined;
        v8.v8__Object__SetPrototype(@ptrCast(dom_exception_prototype), context, error_prototype, &maybe_result);
        if (!maybe_result.has_value or !maybe_result.value) return error.DomExceptionPrototypeSetupFailed;
    }

    return v8.v8__SnapshotCreator__AddContext(snapshot_creator, context);
}

fn countExternalReferences() comptime_int {
    @setEvalBranchQuota(1_000_000);

    var count: comptime_int = 0;

    // +1 for the illegal constructor callback shared by various types
    count += 1;

    // +1 for the noop function shared by various types
    count += 1;

    // +1 for unknownWindowPropertyCallback used on Window's global template
    count += 1;

    inline for (JsApis) |JsApi| {
        if (@hasDecl(JsApi, "constructor")) {
            count += 1;
        }

        if (@hasDecl(JsApi, "callable")) {
            count += 1;
        }

        const declarations = @typeInfo(JsApi).@"struct".decl_names;
        inline for (declarations) |name| {
            const value = @field(JsApi, name);
            const T = @TypeOf(value);
            if (T == bridge.Accessor) {
                if (value.wpt_only) continue;
                count += 1;
                if (value.setter != null) {
                    count += 1;
                }
            } else if (T == bridge.Function) {
                if (value.wpt_only) continue;
                count += 1;
            } else if (T == bridge.Iterator) {
                count += 1;
            } else if (T == bridge.Indexed) {
                count += 1;
                if (value.setter != null) count += 1;
                if (value.deleter != null) count += 1;
                if (value.enumerator != null) {
                    count += 1;
                }
                if (value.descriptor != null) {
                    count += 1;
                }
            } else if (T == bridge.NamedIndexed) {
                count += 1;
                if (value.setter != null) count += 1;
                if (value.deleter != null) count += 1;
                if (value.enumerator != null) count += 1;
                if (value.descriptor != null) count += 1;
            }
        }
    }

    if (comptime IS_DEBUG) {
        inline for (JsApis) |JsApi| {
            if (!hasNamedIndexedGetter(JsApi)) {
                count += 1;
            }
        }
    }

    return count + 1; // +1 for null terminator
}

fn collectExternalReferences() [countExternalReferences()]isize {
    var idx: usize = 0;
    var references = std.mem.zeroes([countExternalReferences()]isize);

    references[idx] = @bitCast(@intFromPtr(&illegalConstructorCallback));
    idx += 1;

    references[idx] = @bitCast(@intFromPtr(&bridge.Function.noopFunction));
    idx += 1;

    references[idx] = @bitCast(@intFromPtr(&bridge.unknownWindowPropertyCallback));
    idx += 1;

    inline for (JsApis) |JsApi| {
        if (@hasDecl(JsApi, "constructor")) {
            references[idx] = @bitCast(@intFromPtr(JsApi.constructor.func));
            idx += 1;
        }

        if (@hasDecl(JsApi, "callable")) {
            references[idx] = @bitCast(@intFromPtr(JsApi.callable.func));
            idx += 1;
        }

        const declarations = @typeInfo(JsApi).@"struct".decl_names;
        inline for (declarations) |name| {
            const value = @field(JsApi, name);
            const T = @TypeOf(value);
            if (T == bridge.Accessor) {
                if (value.wpt_only) continue;

                references[idx] = @bitCast(@intFromPtr(value.getter));
                idx += 1;
                if (value.setter) |setter| {
                    references[idx] = @bitCast(@intFromPtr(setter));
                    idx += 1;
                }
            } else if (T == bridge.Function) {
                if (value.wpt_only) continue;
                references[idx] = @bitCast(@intFromPtr(value.func));
                idx += 1;
            } else if (T == bridge.Iterator) {
                references[idx] = @bitCast(@intFromPtr(value.func));
                idx += 1;
            } else if (T == bridge.Indexed) {
                references[idx] = @bitCast(@intFromPtr(value.getter));
                idx += 1;
                if (value.setter) |setter| {
                    references[idx] = @bitCast(@intFromPtr(setter));
                    idx += 1;
                }
                if (value.deleter) |deleter| {
                    references[idx] = @bitCast(@intFromPtr(deleter));
                    idx += 1;
                }
                if (value.enumerator) |enumerator| {
                    references[idx] = @bitCast(@intFromPtr(enumerator));
                    idx += 1;
                }
                if (value.descriptor) |descriptor| {
                    references[idx] = @bitCast(@intFromPtr(descriptor));
                    idx += 1;
                }
            } else if (T == bridge.NamedIndexed) {
                references[idx] = @bitCast(@intFromPtr(value.getter));
                idx += 1;
                if (value.setter) |setter| {
                    references[idx] = @bitCast(@intFromPtr(setter));
                    idx += 1;
                }
                if (value.deleter) |deleter| {
                    references[idx] = @bitCast(@intFromPtr(deleter));
                    idx += 1;
                }
                if (value.enumerator) |enumerator| {
                    references[idx] = @bitCast(@intFromPtr(enumerator));
                    idx += 1;
                }
                if (value.descriptor) |descriptor| {
                    references[idx] = @bitCast(@intFromPtr(descriptor));
                    idx += 1;
                }
            }
        }
    }

    if (comptime IS_DEBUG) {
        inline for (JsApis) |JsApi| {
            if (!hasNamedIndexedGetter(JsApi)) {
                references[idx] = @bitCast(@intFromPtr(bridge.unknownObjectPropertyCallback(JsApi)));
                idx += 1;
            }
        }
    }

    std.debug.assert(idx + 1 == references.len);
    std.debug.assert(references[idx] == 0);
    return references;
}

fn countInternalFields(comptime JsApi: type) u8 {
    return comptime blk: {
        @setEvalBranchQuota(10_000);
        // Slot zero belongs to TaggedOpaque. Validate that cache slots
        // are unique and contiguous without depending on declaration order.
        var used: [256]bool = @splat(false);
        var cache_count: usize = 0;
        var highest: usize = 0;

        for (@typeInfo(JsApi).@"struct".decl_names) |name| {
            const value = @field(JsApi, name);
            switch (@TypeOf(value)) {
                inline bridge.Accessor, bridge.Function => {
                    const cache = value.cache orelse continue;
                    if (cache != .internal) continue;
                    const id: usize = cache.internal;
                    if (id == 0 or id >= used.len or used[id]) {
                        @compileError(@typeName(JsApi) ++ "." ++ name ++ " has an invalid or duplicate internal cache index");
                    }
                    used[id] = true;
                    cache_count += 1;
                    highest = @max(highest, id);
                },
                else => {},
            }
        }

        if (highest != cache_count) {
            @compileError(@typeName(JsApi) ++ " has non-contiguous internal cache indices");
        }
        const tagged_slots: usize = if (@hasDecl(JsApi.Meta, "empty_with_no_proto")) 0 else 1;
        break :blk @intCast(cache_count + tagged_slots);
    };
}

fn isHtmlElementInterface(comptime JsApi: type) bool {
    comptime {
        var T = JsApi.bridge.type;
        while (@hasField(T, "_proto")) {
            T = @typeInfo(std.meta.fieldInfo(T, ._proto).type).pointer.child;
            if (T == HtmlElement) return true;
        }
        return false;
    }
}

// Shared illegal constructor callback for types without explicit constructors
pub fn illegalConstructorCallback(raw_info: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
    const isolate = v8.v8__FunctionCallbackInfo__GetIsolate(raw_info);
    var name_buf: [64]u8 = undefined;
    var name_len: usize = 0;
    if (v8.v8__FunctionCallbackInfo__Data(raw_info)) |data| {
        if (v8.v8__Value__IsString(data)) {
            name_len = @intCast(v8.v8__String__WriteUtf8(@ptrCast(data), isolate, &name_buf, name_buf.len, v8.NO_NULL_TERMINATION | v8.REPLACE_INVALID_UTF8));
        }
    }
    log.warn(.js, "Illegal constructor call", .{ .interface = name_buf[0..name_len] });

    const message = v8.v8__String__NewFromUtf8(isolate, "Illegal Constructor", v8.kNormal, 19);
    const js_exception = v8.v8__Exception__TypeError(message);

    _ = v8.v8__Isolate__ThrowException(isolate, js_exception);
    var return_value: v8.ReturnValue = undefined;
    v8.v8__FunctionCallbackInfo__GetReturnValue(raw_info, &return_value);
    v8.v8__ReturnValue__Set(return_value, js_exception);
}

// Helper to check if a JsApi has a NamedIndexed handler (public for reuse)
fn hasNamedIndexedGetter(comptime JsApi: type) bool {
    const declarations = @typeInfo(JsApi).@"struct".decl_names;
    inline for (declarations) |name| {
        const value = @field(JsApi, name);
        const T = @TypeOf(value);
        if (T == bridge.NamedIndexed) {
            return true;
        }
    }
    return false;
}

// Generic prototype index lookup for a given API list
fn protoIndexLookup(comptime JsApi: type) ?u16 {
    @setEvalBranchQuota(1_000_000);
    comptime {
        const T = JsApi.bridge.type;
        if (!@hasField(T, "_proto")) {
            return null;
        }
        const Ptr = std.meta.fieldInfo(T, ._proto).type;
        const F = @typeInfo(Ptr).pointer.child;
        // Look up in the provided API list
        for (JsApis, 0..) |Api, i| {
            if (Api == F.JsApi) {
                return i;
            }
        }
        @compileError("Prototype " ++ @typeName(F.JsApi) ++ " not found in API list");
    }
}

// Generate a constructor template for a JsApi type (public for reuse)
pub fn generateConstructor(comptime JsApi: type, isolate: *v8.Isolate) *const v8.FunctionTemplate {
    const name_str = if (@hasDecl(JsApi.Meta, "name")) JsApi.Meta.name else @typeName(JsApi);
    const class_name = v8.v8__String__NewFromUtf8(isolate, name_str.ptr, v8.kNormal, @intCast(name_str.len));

    // Every HTML element interface is [HTMLConstructor]: a customized built-in
    // reaches it through super(), so they share HTMLElement's constructor, which
    // still rejects a direct call that names no registered definition.
    const constructible = @hasDecl(JsApi, "constructor") or comptime isHtmlElementInterface(JsApi);
    const callback = blk: {
        if (@hasDecl(JsApi, "constructor")) {
            break :blk JsApi.constructor.func;
        }
        if (comptime isHtmlElementInterface(JsApi)) {
            break :blk HtmlElement.JsApi.constructor.func;
        }
        break :blk illegalConstructorCallback;
    };

    const arity: c_int = if (@hasDecl(JsApi, "constructor")) JsApi.constructor.arity else 0;
    const template = v8.v8__FunctionTemplate__New__Config(isolate, &.{
        .length = arity,
        .callback = callback,
        .data = if (constructible) null else @ptrCast(class_name),
        .behavior = v8.kConstructorBehavior_Allow,
    }).?;
    {
        const internal_field_count = comptime countInternalFields(JsApi);
        if (internal_field_count > 0) {
            const instance_template = v8.v8__FunctionTemplate__InstanceTemplate(template);
            v8.v8__ObjectTemplate__SetInternalFieldCount(instance_template, internal_field_count);
        }
    }
    v8.v8__FunctionTemplate__SetClassName(template, class_name);
    // Web IDL: interface object's `prototype` property is non-writable/non-configurable.
    v8.v8__FunctionTemplate__ReadOnlyPrototype(template);
    return template;
}

// Attach JsApi members to a template (public for reuse)
fn attachClass(comptime JsApi: type, isolate: *v8.Isolate, template: *const v8.FunctionTemplate) void {
    const instance = v8.v8__FunctionTemplate__InstanceTemplate(template);
    const prototype = v8.v8__FunctionTemplate__PrototypeTemplate(template);
    const signature = v8.v8__Signature__New(isolate, template);

    // Namespace objects (e.g. console) expose their members as own properties
    // of each instance rather than via the prototype, so Object.entries(...)
    // returns them. See https://console.spec.whatwg.org/#console-namespace.
    const own_properties = @hasDecl(JsApi.Meta, "own_properties") and JsApi.Meta.own_properties;
    const member_template = if (own_properties) instance else prototype;

    const declarations = @typeInfo(JsApi).@"struct".decl_names;
    var has_named_index_getter = false;

    inline for (declarations) |name| {
        const value = @field(JsApi, name);
        const definition = @TypeOf(value);

        switch (definition) {
            bridge.Accessor => {
                if (value.wpt_only) continue;

                const js_name_str: []const u8 = if (value.js_name) |n| n else name;
                const js_name = v8.v8__String__NewFromUtf8(isolate, js_name_str.ptr, v8.kNormal, @intCast(js_name_str.len));
                const getter_signature = if (value.static) null else signature;
                const getter_callback = v8.v8__FunctionTemplate__New__Config(isolate, &.{
                    .callback = value.getter,
                    .signature = getter_signature,
                }).?;
                // WebIDL: getter function's .name should be "get X"
                const getter_name_str = "get " ++ js_name_str;
                const getter_name_v8 = v8.v8__String__NewFromUtf8(isolate, getter_name_str.ptr, v8.kNormal, @intCast(getter_name_str.len));
                v8.v8__FunctionTemplate__SetClassName(getter_callback, getter_name_v8);

                const setter_callback = if (value.setter) |setter| blk: {
                    const cb = v8.v8__FunctionTemplate__New__Config(isolate, &.{
                        .callback = setter,
                        .length = 1,
                        .signature = getter_signature,
                    }).?;
                    const setter_name_str = "set " ++ js_name_str;
                    const setter_name_v8 = v8.v8__String__NewFromUtf8(isolate, setter_name_str.ptr, v8.kNormal, @intCast(setter_name_str.len));
                    v8.v8__FunctionTemplate__SetClassName(cb, setter_name_v8);
                    break :blk cb;
                } else null;

                var attribute: v8.PropertyAttribute = 0;
                if (value.setter == null) {
                    attribute |= v8.ReadOnly;
                }
                if (value.deletable == false) {
                    attribute |= v8.DontDelete;
                }

                if (value.static) {
                    v8.v8__Template__SetAccessorProperty(@ptrCast(template), js_name, getter_callback, setter_callback, attribute);
                } else {
                    // Namespace objects (own_properties) expose accessors as own props too.
                    v8.v8__ObjectTemplate__SetAccessorProperty__Config(member_template, &.{
                        .key = js_name,
                        .getter = getter_callback,
                        .setter = setter_callback,
                        .attribute = attribute,
                    });
                }
            },
            bridge.Function => {
                if (value.wpt_only) continue;

                // Static and receiver-independent functions do not have a
                // WebIDL brand signature. The latter remain instance members,
                // but must accept calls whose JavaScript `this` is arbitrary.
                const func_signature = if (value.static or value.ignore_receiver) null else signature;
                const function_template = v8.v8__FunctionTemplate__New__Config(isolate, &.{
                    .callback = value.func,
                    .length = value.arity,
                    .signature = func_signature,
                }).?;
                const js_name_str: []const u8 = if (value.js_name) |n| n else name;
                const js_name = v8.v8__String__NewFromUtf8(isolate, js_name_str.ptr, v8.kNormal, @intCast(js_name_str.len));
                v8.v8__FunctionTemplate__SetClassName(function_template, js_name);
                if (value.static) {
                    v8.v8__Template__Set(@ptrCast(template), js_name, @ptrCast(function_template), v8.None);
                } else {
                    v8.v8__Template__Set(@ptrCast(member_template), js_name, @ptrCast(function_template), v8.None);
                }
            },
            bridge.Indexed => {
                const configuration: InterceptorAbi.IndexedConfiguration = .{
                    .getter = value.getter,
                    .enumerator = value.enumerator,
                    .setter = value.setter,
                    .query = null,
                    .deleter = value.deleter,
                    .definer = null,
                    .descriptor = value.descriptor,
                    .data = null,
                    .flags = 0,
                };
                InterceptorAbi.setIndexed(instance, configuration);
            },
            bridge.NamedIndexed => {
                const configuration: InterceptorAbi.NamedConfiguration = .{
                    .getter = value.getter,
                    .setter = value.setter,
                    .query = null,
                    .deleter = value.deleter,
                    .enumerator = value.enumerator,
                    .definer = null,
                    .descriptor = value.descriptor,
                    .data = null,
                    .flags = v8.kOnlyInterceptStrings | v8.kNonMasking,
                };
                InterceptorAbi.setNamed(instance, configuration);
                has_named_index_getter = true;
            },
            bridge.Iterator => {
                const function_template = v8.v8__FunctionTemplate__New__Config(isolate, &.{ .callback = value.func }).?;
                const js_name = if (value.async)
                    v8.v8__Symbol__GetAsyncIterator(isolate)
                else
                    v8.v8__Symbol__GetIterator(isolate);
                // Web IDL: @@iterator is non-enumerable on interface prototypes.
                v8.v8__Template__Set(@ptrCast(prototype), js_name, @ptrCast(function_template), v8.DontEnum);
            },
            bridge.Property => {
                const js_value = switch (value.value) {
                    .null => js.simpleZigValueToJs(.{ .handle = isolate }, null, true, false),
                    .bool => |v| js.simpleZigValueToJs(.{ .handle = isolate }, v, true, false),
                    .float => |v| js.simpleZigValueToJs(.{ .handle = isolate }, v, true, false),
                    .string => |v| js.simpleZigValueToJs(.{ .handle = isolate }, v, true, false),
                    // WebIDL integer constants are JavaScript Numbers. The
                    // bridge stores them as i64 so values are not truncated,
                    // but passing that type to the generic conversion makes
                    // negative values become BigInt while positive small
                    // values become Number. Normalize the constant explicitly.
                    .int => |v| js.simpleZigValueToJs(.{ .handle = isolate }, @as(f64, @floatFromInt(v)), true, false),
                };
                const js_name = v8.v8__String__NewFromUtf8(isolate, name.ptr, v8.kNormal, @intCast(name.len));

                {
                    const flags = if (value.readonly) v8.ReadOnly + v8.DontDelete else 0;
                    v8.v8__Template__Set(@ptrCast(prototype), js_name, js_value, flags);
                }

                if (value.template) {
                    v8.v8__Template__Set(@ptrCast(template), js_name, js_value, v8.ReadOnly + v8.DontDelete);
                }
            },
            bridge.Constructor => {},
            else => {},
        }
    }

    if (@hasDecl(JsApi.Meta, "htmldda")) {
        v8.v8__ObjectTemplate__MarkAsUndetectable(instance);
        v8.v8__ObjectTemplate__SetCallAsFunctionHandler(instance, JsApi.Meta.callable.func);
    }

    if (@hasDecl(JsApi.Meta, "name")) {
        const js_name = v8.v8__Symbol__GetToStringTag(isolate);
        const tag = if (@hasDecl(JsApi.Meta, "to_string_tag")) JsApi.Meta.to_string_tag else JsApi.Meta.name;
        const js_value = v8.v8__String__NewFromUtf8(isolate, tag.ptr, v8.kNormal, @intCast(tag.len));
        // `Symbol.toStringTag` is a Web IDL brand property.  It is
        // non-enumerable and read-only, but it remains configurable on web
        // platform prototypes.  Marking it DontDelete makes it permanently
        // non-configurable, so ordinary feature detection/polyfill code that
        // defines the brand again throws "Cannot redefine property".
        v8.v8__Template__Set(@ptrCast(prototype), js_name, js_value, v8.ReadOnly + v8.DontEnum);
        v8.v8__Template__Set(@ptrCast(instance), js_name, js_value, v8.ReadOnly + v8.DontEnum);
    }

    if (comptime IS_DEBUG) {
        if (!has_named_index_getter) {
            const configuration: InterceptorAbi.NamedConfiguration = .{
                .getter = bridge.unknownObjectPropertyCallback(JsApi),
                .setter = null,
                .query = null,
                .deleter = null,
                .enumerator = null,
                .definer = null,
                .descriptor = null,
                .data = null,
                .flags = v8.kOnlyInterceptStrings | v8.kNonMasking,
            };
            InterceptorAbi.setNamed(instance, configuration);
        }
    }
}

// Guard against accidentally iterating instance fields instead of declarations.
test "V8 migration: WebAPI declaration registration" {
    const Window = @import("../webapi/modules/html/Window.zig");
    const HTMLCollection = @import("../webapi/modules/collections/HTMLCollection.zig");
    try std.testing.expect(countInternalFields(Window.JsApi) >= 3);
    try std.testing.expect(hasNamedIndexedGetter(HTMLCollection.JsApi));
    try std.testing.expect(countExternalReferences() > JsApis.len);
}
