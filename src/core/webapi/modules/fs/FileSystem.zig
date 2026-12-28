// https://fs.spec.whatwg.org/ : the origin private file system.
//
// Content is held in memory for the lifetime of the Session; nothing reaches
// disk. FileSystemSyncAccessHandle is not implemented.
//
// Ownership: handles and writables live in the Page frame arena. A writable's
// swap buffer belongs to the store allocator and is released exactly once, by
// close, abort, a failed write, or its realm being destroyed.

const std = @import("std");

const js = @import("../../../js/js.zig");
const Context = @import("../../../js/Context.zig");
const TaggedOpaque = @import("../../../js/TaggedOpaque.zig");
const DOMException = @import("../dom/DOMException.zig");
const Blob = @import("../fileapi/Blob.zig");
const File = @import("../fileapi/File.zig");
const WritableStream = @import("../streams/WritableStream.zig");
const milliTimestamp = @import("../../../../support/datetime.zig").milliTimestamp;

pub const Store = @import("Store.zig");

const Allocator = std.mem.Allocator;
const Execution = js.Execution;

pub fn registerTypes() []const type {
    return &.{ FileSystemHandle, FileSystemFileHandle, FileSystemDirectoryHandle, FileSystemWritableFileStream };
}

/// `navigator.storage.getDirectory()`.
pub fn getDirectory(exec: *const Execution) !js.Promise {
    const context = exec.context;
    const local = context.local.?;
    const origin = switch (context.global) {
        .frame => |frame| frame.origin,
        .worker => |worker| worker.origin,
    } orelse return rejectName(local, "SecurityError", "Storage is not available for an opaque origin");

    const session = context.page.session;
    const store = try session.opfs.get(session.browser.app.allocator, origin);
    return local.resolvePromise(try FileSystemDirectoryHandle.create(context.page.frame_arena, store, "", ""));
}

fn rejectName(local: *const js.Local, name: []const u8, message: []const u8) js.Promise {
    const resolver = local.createPromiseResolver();
    resolver.reject("file system", DOMException.init(message, name));
    return resolver.promise();
}

fn rejectStore(local: *const js.Local, err: Store.Error) !js.Promise {
    return switch (err) {
        error.OutOfMemory => error.OutOfMemory,
        error.InvalidName => local.rejectPromise(.{ .type_error = "Name is not allowed" }),
        error.NotFound => rejectName(local, "NotFoundError", "Entry was not found"),
        error.TypeMismatch => rejectName(local, "TypeMismatchError", "Entry is of the wrong kind"),
        error.InvalidModification => rejectName(local, "InvalidModificationError", "Directory is not empty"),
        error.NoModificationAllowed => rejectName(local, "NoModificationAllowedError", "Entry is being written"),
        error.QuotaExceeded => rejectName(local, "QuotaExceededError", "Storage quota exceeded"),
    };
}

/// Read a boolean member of an optional options dictionary.
fn flag(options: ?js.Value, name: []const u8) !bool {
    const value = options orelse return false;
    if (!value.isObject()) return false;
    const object = js.Object{ .local = value.local, .handle = @ptrCast(value.handle) };
    return (try object.get(name)).toBool();
}

pub const FileSystemHandle = struct {
    _store: *Store,
    _kind: Store.Kind,
    _path: []const u8,
    _name: []const u8,

    fn create(arena: Allocator, store: *Store, kind: Store.Kind, path: []const u8, name: []const u8) !*FileSystemHandle {
        const self = try arena.create(FileSystemHandle);
        self.* = .{
            ._store = store,
            ._kind = kind,
            ._path = try arena.dupe(u8, path),
            ._name = try arena.dupe(u8, name),
        };
        return self;
    }

    fn getKind(self: *const FileSystemHandle) []const u8 {
        return @tagName(self._kind);
    }

    fn getName(self: *const FileSystemHandle) []const u8 {
        return self._name;
    }

    fn isSameEntry(self: *const FileSystemHandle, other: *FileSystemHandle, exec: *const Execution) !js.Promise {
        const same = self._store == other._store and self._kind == other._kind and std.mem.eql(u8, self._path, other._path);
        return exec.context.local.?.resolvePromise(same);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FileSystemHandle);
        pub const Meta = struct {
            pub const name = "FileSystemHandle";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const kind = bridge.accessor(FileSystemHandle.getKind, null, .{});
        pub const name = bridge.accessor(FileSystemHandle.getName, null, .{});
        pub const isSameEntry = bridge.function(FileSystemHandle.isSameEntry, .{});
    };
};

pub const FileSystemFileHandle = struct {
    _proto: *FileSystemHandle,

    fn create(arena: Allocator, store: *Store, path: []const u8, name: []const u8) !*FileSystemFileHandle {
        const self = try arena.create(FileSystemFileHandle);
        self.* = .{ ._proto = try FileSystemHandle.create(arena, store, .file, path, name) };
        return self;
    }

    /// A snapshot: later writes do not change the returned File.
    fn getFile(self: *const FileSystemFileHandle, exec: *const Execution) !js.Promise {
        const local = exec.context.local.?;
        const handle = self._proto;
        const entry = handle._store.file(handle._path) catch |err| return rejectStore(local, err);

        const page = exec.context.page;
        const arena = try page.getArena(.large, "File");
        errdefer page.releaseArena(arena);

        const result = try page.factory.blob(arena, File{
            ._proto = undefined,
            ._name = try arena.dupe(u8, handle._name),
            ._last_modified = @intCast(entry.last_modified),
        });
        result.adoptBlobBytes(try arena.dupe(u8, entry.data), mimeType(handle._name));
        return local.resolvePromise(result);
    }

    fn createWritable(self: *const FileSystemFileHandle, options: ?js.Value, exec: *const Execution) !js.Promise {
        const context = exec.context;
        const local = context.local.?;
        const handle = self._proto;
        const store = handle._store;
        const keep = try flag(options, "keepExistingData");
        const entry = store.file(handle._path) catch |err| return rejectStore(local, err);

        const page = context.page;
        const writable = try page.frame_arena.create(FileSystemWritableFileStream);
        writable.* = .{
            ._proto = try WritableStream.init(null, exec),
            ._registry = &page.file_writables,
            ._context = context,
            ._store = store,
            ._path = handle._path,
        };
        const stream = writable._proto;
        stream._write_fn = try local.newCallback(FileSystemWritableFileStream.sinkWrite, writable).persist();
        stream._close_fn = try local.newCallback(FileSystemWritableFileStream.sinkClose, writable).persist();
        stream._abort_fn = try local.newCallback(FileSystemWritableFileStream.sinkAbort, writable).persist();

        try page.file_writables.open.ensureUnusedCapacity(page.frame_arena, 1);
        if (keep) try writable._buffer.appendSlice(store.allocator, entry.data);
        entry.writers += 1;
        writable._open = true;
        page.file_writables.open.appendAssumeCapacity(writable);

        return local.resolvePromise(writable);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FileSystemFileHandle);
        pub const Meta = struct {
            pub const name = "FileSystemFileHandle";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const getFile = bridge.function(FileSystemFileHandle.getFile, .{});
        pub const createWritable = bridge.function(FileSystemFileHandle.createWritable, .{});
    };
};

pub const FileSystemDirectoryHandle = struct {
    _proto: *FileSystemHandle,

    fn create(arena: Allocator, store: *Store, path: []const u8, name: []const u8) !*FileSystemDirectoryHandle {
        const self = try arena.create(FileSystemDirectoryHandle);
        self.* = .{ ._proto = try FileSystemHandle.create(arena, store, .directory, path, name) };
        return self;
    }

    fn getFileHandle(self: *const FileSystemDirectoryHandle, name: []const u8, options: ?js.Value, exec: *const Execution) !js.Promise {
        const local = exec.context.local.?;
        const arena = exec.context.page.frame_arena;
        const handle = self._proto;
        const create_missing = try flag(options, "create");
        const path = handle._store.child(arena, handle._path, name, .file, create_missing) catch |err| return rejectStore(local, err);
        const entry = handle._store.file(path) catch |err| return rejectStore(local, err);
        // A file that was just created has no modification time yet.
        if (entry.last_modified == 0) entry.last_modified = milliTimestamp(.clock);
        return local.resolvePromise(try FileSystemFileHandle.create(arena, handle._store, path, name));
    }

    fn getDirectoryHandle(self: *const FileSystemDirectoryHandle, name: []const u8, options: ?js.Value, exec: *const Execution) !js.Promise {
        const local = exec.context.local.?;
        const arena = exec.context.page.frame_arena;
        const handle = self._proto;
        const create_missing = try flag(options, "create");
        const path = handle._store.child(arena, handle._path, name, .directory, create_missing) catch |err| return rejectStore(local, err);
        return local.resolvePromise(try FileSystemDirectoryHandle.create(arena, handle._store, path, name));
    }

    fn removeEntry(self: *const FileSystemDirectoryHandle, name: []const u8, options: ?js.Value, exec: *const Execution) !js.Promise {
        const local = exec.context.local.?;
        const handle = self._proto;
        const recursive = try flag(options, "recursive");
        handle._store.remove(exec.context.call_arena, handle._path, name, recursive) catch |err| return rejectStore(local, err);
        return local.resolvePromise(.{});
    }

    fn resolve(self: *const FileSystemDirectoryHandle, descendant: *FileSystemHandle, exec: *const Execution) !js.Promise {
        const local = exec.context.local.?;
        const handle = self._proto;
        if (descendant._store != handle._store) return local.resolvePromise(@as(?[]const []const u8, null));
        return local.resolvePromise(try Store.relative(exec.context.call_arena, handle._path, descendant._path));
    }

    fn entries(self: *const FileSystemDirectoryHandle, exec: *const Execution) !js.Value {
        return self.iterate(.entries, exec);
    }

    fn keys(self: *const FileSystemDirectoryHandle, exec: *const Execution) !js.Value {
        return self.iterate(.keys, exec);
    }

    fn values(self: *const FileSystemDirectoryHandle, exec: *const Execution) !js.Value {
        return self.iterate(.values, exec);
    }

    /// An async iterator over the children present at this call. A missing
    /// directory is reported by the first `next()`.
    fn iterate(self: *const FileSystemDirectoryHandle, what: enum { entries, keys, values }, exec: *const Execution) !js.Value {
        const local = exec.context.local.?;
        const arena = exec.context.page.frame_arena;
        const handle = self._proto;

        var failure: ?DOMException = null;
        const list = handle._store.children(exec.context.call_arena, handle._path) catch |err| switch (err) {
            error.OutOfMemory => return error.OutOfMemory,
            else => blk: {
                failure = DOMException.init("Directory was not found", "NotFoundError");
                break :blk &[_]Store.Child{};
            },
        };

        const items = local.newArray(@intCast(list.len));
        for (list, 0..) |item, index| {
            const position: u32 = @intCast(index);
            if (what == .keys) {
                _ = try items.set(position, item.name, .{});
                continue;
            }

            const path = if (handle._path.len == 0)
                item.name
            else
                try std.fmt.allocPrint(exec.context.call_arena, "{s}/{s}", .{ handle._path, item.name });
            const value = switch (item.kind) {
                .file => try local.zigValueToJs(try FileSystemFileHandle.create(arena, handle._store, path, item.name), .{}),
                .directory => try local.zigValueToJs(try FileSystemDirectoryHandle.create(arena, handle._store, path, item.name), .{}),
            };

            if (what == .values) {
                _ = try items.set(position, value, .{});
                continue;
            }
            const pair = local.newArray(2);
            _ = try pair.set(0, item.name, .{});
            _ = try pair.set(1, value, .{});
            _ = try items.set(position, pair.toValue(), .{});
        }

        const run = try local.compileFunction(
            "return (async function* () { if (failure) throw failure; yield* items; })();",
            &.{ "items", "failure" },
            &.{},
        );
        return run.call(js.Value, .{ items.toValue(), failure });
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FileSystemDirectoryHandle);
        pub const Meta = struct {
            pub const name = "FileSystemDirectoryHandle";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const getFileHandle = bridge.function(FileSystemDirectoryHandle.getFileHandle, .{ .length = 1 });
        pub const getDirectoryHandle = bridge.function(FileSystemDirectoryHandle.getDirectoryHandle, .{ .length = 1 });
        pub const removeEntry = bridge.function(FileSystemDirectoryHandle.removeEntry, .{ .length = 1 });
        pub const resolve = bridge.function(FileSystemDirectoryHandle.resolve, .{});
        pub const entries = bridge.function(FileSystemDirectoryHandle.entries, .{});
        pub const keys = bridge.function(FileSystemDirectoryHandle.keys, .{});
        pub const values = bridge.function(FileSystemDirectoryHandle.values, .{});
        pub const symbol_async_iterator = bridge.iterator(FileSystemDirectoryHandle.entries, .{ .async = true });
    };
};

/// Open writables of a Page, so that realm teardown can release them.
pub const Writables = struct {
    open: std.ArrayList(*FileSystemWritableFileStream) = .empty,

    /// Called while `context` is being destroyed. Must not enter its JS realm.
    pub fn releaseContext(self: *Writables, context: *const Context) void {
        var index: usize = 0;
        while (index < self.open.items.len) {
            const writable = self.open.items[index];
            if (writable._context != context) {
                index += 1;
                continue;
            }
            // Removes itself from the list.
            writable.release();
        }
    }
};

pub const FileSystemWritableFileStream = struct {
    _proto: *WritableStream,
    _registry: *Writables,
    _context: *const Context,
    _store: *Store,
    _path: []const u8,
    _buffer: std.ArrayList(u8) = .empty,
    _position: usize = 0,
    _open: bool = false,

    /// Drop the swap buffer and the file lock. Idempotent.
    fn release(self: *FileSystemWritableFileStream) void {
        if (!self._open) return;
        self._open = false;
        self._buffer.clearAndFree(self._store.allocator);
        if (self._store.file(self._path)) |entry| {
            entry.writers -|= 1;
        } else |_| {}
        for (self._registry.open.items, 0..) |other, index| {
            if (other != self) continue;
            _ = self._registry.open.swapRemove(index);
            break;
        }
    }

    fn write(self: *FileSystemWritableFileStream, data: js.Value, exec: *const Execution) !js.Promise {
        if (self._proto.getLocked()) return exec.context.local.?.rejectPromise(.{ .type_error = "Stream is locked" });
        return self._proto.writeForWriter(data, exec);
    }

    fn seek(self: *FileSystemWritableFileStream, position: js.Value, exec: *const Execution) !js.Promise {
        return self.writeCommand("seek", "position", position, exec);
    }

    fn truncate(self: *FileSystemWritableFileStream, size: js.Value, exec: *const Execution) !js.Promise {
        return self.writeCommand("truncate", "size", size, exec);
    }

    /// `seek` and `truncate` are ordered with writes by queueing them as chunks.
    fn writeCommand(self: *FileSystemWritableFileStream, kind: []const u8, key: []const u8, value: js.Value, exec: *const Execution) !js.Promise {
        const command = exec.context.local.?.newObject();
        _ = try command.set("type", kind, .{});
        _ = try command.set(key, value, .{});
        return self.write(command.toValue(), exec);
    }

    fn sinkWrite(self: *FileSystemWritableFileStream, chunk: js.Value) !js.Promise {
        const local = chunk.local;
        if (!self._open) return local.rejectPromise(.{ .type_error = "Stream is closed" });

        self.apply(chunk) catch |err| {
            // A failed write errors the stream, which never calls the sink again.
            self.release();
            return switch (err) {
                error.QuotaExceeded => rejectName(local, "QuotaExceededError", "Storage quota exceeded"),
                error.InvalidChunk => local.rejectPromise(.{ .type_error = "Invalid write parameters" }),
                error.MissingMember => rejectName(local, "SyntaxError", "Write command is missing a member"),
                else => err,
            };
        };
        return local.resolvePromise(.{});
    }

    fn sinkClose(self: *FileSystemWritableFileStream) !js.Promise {
        const local = self._context.local.?;
        if (!self._open) return local.rejectPromise(.{ .type_error = "Stream is closed" });
        defer self.release();
        self._store.commit(self._path, self._buffer.items, milliTimestamp(.clock)) catch |err| return rejectStore(local, err);
        return local.resolvePromise(.{});
    }

    fn sinkAbort(self: *FileSystemWritableFileStream) !js.Promise {
        self.release();
        return self._context.local.?.resolvePromise(.{});
    }

    fn apply(self: *FileSystemWritableFileStream, chunk: js.Value) !void {
        if (try bytesOf(chunk)) |bytes| return self.writeAt(self._position, bytes);
        if (!chunk.isObject()) return error.InvalidChunk;

        const command = js.Object{ .local = chunk.local, .handle = @ptrCast(chunk.handle) };
        const type_value = try command.get("type");
        if (type_value.isUndefined()) return error.InvalidChunk;
        const kind = try type_value.toStringSlice();

        if (std.mem.eql(u8, kind, "write")) {
            const position = try offset(command, "position") orelse self._position;
            const data = try command.get("data");
            if (data.isNullOrUndefined()) return error.MissingMember;
            const bytes = try bytesOf(data) orelse return error.InvalidChunk;
            return self.writeAt(position, bytes);
        }
        if (std.mem.eql(u8, kind, "seek")) {
            self._position = try offset(command, "position") orelse return error.MissingMember;
            return;
        }
        if (std.mem.eql(u8, kind, "truncate")) {
            const size = try offset(command, "size") orelse return error.MissingMember;
            try self.resize(size);
            self._position = @min(self._position, size);
            return;
        }
        return error.InvalidChunk;
    }

    /// Grow or shrink the swap buffer, zero filling any new bytes.
    fn resize(self: *FileSystemWritableFileStream, size: usize) !void {
        if (size > Store.quota) return error.QuotaExceeded;
        const old = self._buffer.items.len;
        try self._buffer.resize(self._store.allocator, size);
        if (size > old) @memset(self._buffer.items[old..], 0);
    }

    fn writeAt(self: *FileSystemWritableFileStream, position: usize, bytes: []const u8) !void {
        if (position > Store.quota or bytes.len > Store.quota - position) return error.QuotaExceeded;
        const end = position + bytes.len;
        if (end > self._buffer.items.len) try self.resize(end);
        @memcpy(self._buffer.items[position..end], bytes);
        self._position = end;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FileSystemWritableFileStream);
        pub const Meta = struct {
            pub const name = "FileSystemWritableFileStream";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const write = bridge.function(FileSystemWritableFileStream.write, .{});
        pub const seek = bridge.function(FileSystemWritableFileStream.seek, .{});
        pub const truncate = bridge.function(FileSystemWritableFileStream.truncate, .{});
    };
};

/// Content of a string, BufferSource or Blob; null for anything else.
fn bytesOf(value: js.Value) !?[]const u8 {
    if (value.isString() != null) return try value.toStringSlice();
    if (value.isTypedArray() or value.isArrayBufferView() or value.isArrayBuffer()) return try value.toStringSmart();
    if (!value.isObject()) return null;
    if (value.isBranded(File)) {
        const file = try TaggedOpaque.fromJS(*File, @ptrCast(value.toObject().handle));
        return file.getDataSlice();
    }
    const blob = value.local.jsValueToZig(*Blob, value) catch return null;
    return blob.getSlice();
}

fn offset(command: js.Object, name: []const u8) !?usize {
    const value = try command.get(name);
    if (value.isNullOrUndefined()) return null;
    const number = try value.toF64();
    if (!std.math.isFinite(number) or number < 0) return error.InvalidChunk;
    if (number > @as(f64, @floatFromInt(Store.quota))) return error.QuotaExceeded;
    return @intFromFloat(number);
}

fn mimeType(name: []const u8) []const u8 {
    const types = std.StaticStringMap([]const u8).initComptime(.{
        .{ ".css", "text/css" },          .{ ".csv", "text/csv" },
        .{ ".gif", "image/gif" },         .{ ".html", "text/html" },
        .{ ".jpeg", "image/jpeg" },       .{ ".jpg", "image/jpeg" },
        .{ ".js", "text/javascript" },    .{ ".json", "application/json" },
        .{ ".pdf", "application/pdf" },   .{ ".png", "image/png" },
        .{ ".svg", "image/svg+xml" },     .{ ".txt", "text/plain" },
        .{ ".wasm", "application/wasm" },
    });
    return types.get(std.fs.path.extension(name)) orelse "";
}

const testing = @import("../../../../testing/testing.zig");
test "WebApi: File System" {
    try testing.htmlRunner("fs/opfs.html", .{});
}
