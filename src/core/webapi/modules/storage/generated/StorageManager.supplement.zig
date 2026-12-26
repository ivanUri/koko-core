// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/storage/StorageManager.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "StorageManager";
pub const definition_id = "webref/interface/StorageManager";
pub const missing_members = &.{
    structural.Member{ .id = "StorageManager/operation/estimate/4a928abd930b32f5fe1a3e45", .name = "estimate", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"estimate\",\"static\":false,\"special\":[],\"type\":\"Promise<StorageEstimate>\",\"returnType\":\"Promise<StorageEstimate>\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "Promise<StorageEstimate>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<StorageEstimate>" }, .source_file = "storage.idl", .source_line = 19, .structural_status = .integrated },
    structural.Member{ .id = "StorageManager/operation/getDirectory/54d31e83938b51401aa85800", .name = "getDirectory", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"getDirectory\",\"static\":false,\"special\":[],\"type\":\"Promise<FileSystemDirectoryHandle>\",\"returnType\":\"Promise<FileSystemDirectoryHandle>\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "Promise<FileSystemDirectoryHandle>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<FileSystemDirectoryHandle>" }, .source_file = "fs.idl", .source_line = 96, .structural_status = .integrated },
    structural.Member{ .id = "StorageManager/operation/persist/0843d6a8ee36f03f82e93295", .name = "persist", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"persist\",\"static\":false,\"special\":[],\"type\":\"Promise<boolean>\",\"returnType\":\"Promise<boolean>\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "Promise<boolean>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<boolean>" }, .source_file = "storage.idl", .source_line = 17, .structural_status = .integrated },
    structural.Member{ .id = "StorageManager/operation/persisted/5158c245163d81fc0bd2328c", .name = "persisted", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"persisted\",\"static\":false,\"special\":[],\"type\":\"Promise<boolean>\",\"returnType\":\"Promise<boolean>\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "Promise<boolean>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<boolean>" }, .source_file = "storage.idl", .source_line = 16, .structural_status = .integrated },
};
