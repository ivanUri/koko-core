const js = @import("../../../js/js.zig");

const Blob = @import("Blob.zig");
const FileReader = @import("FileReader.zig");

const Execution = js.Execution;

/// Synchronous Blob reads. The interface is exposed only to dedicated and
/// shared workers, where blocking the event loop cannot freeze a document.
/// Blob bytes are already in memory, so no I/O wait is involved.
/// https://w3c.github.io/FileAPI/#FileReaderSync
const FileReaderSync = @This();

_pad: bool = false,

pub fn init(exec: *const Execution) !*FileReaderSync {
    return exec._factory.create(FileReaderSync{});
}

pub fn readAsArrayBuffer(_: *const FileReaderSync, blob: *Blob) js.ArrayBuffer {
    return .{ .values = blob._slice };
}

pub fn readAsBinaryString(_: *const FileReaderSync, blob: *Blob) js.String.OneByte {
    return .{ .bytes = blob._slice };
}

pub fn readAsText(_: *const FileReaderSync, blob: *Blob, encoding: ?[]const u8, exec: *const Execution) ![]const u8 {
    return FileReader.decodeText(exec.call_arena, encoding, blob._slice);
}

pub fn readAsDataURL(_: *const FileReaderSync, blob: *Blob, exec: *const Execution) ![]const u8 {
    const mime = if (blob._mime.len > 0) blob._mime else "application/octet-stream";
    return FileReader.encodeDataURL(exec.call_arena, mime, blob._slice);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(FileReaderSync);

    pub const Meta = struct {
        pub const name = "FileReaderSync";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = bridge.constructor(FileReaderSync.init, .{});
    pub const readAsArrayBuffer = bridge.function(FileReaderSync.readAsArrayBuffer, .{});
    pub const readAsBinaryString = bridge.function(FileReaderSync.readAsBinaryString, .{});
    pub const readAsText = bridge.function(FileReaderSync.readAsText, .{});
    pub const readAsDataURL = bridge.function(FileReaderSync.readAsDataURL, .{});
};
