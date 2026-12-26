// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-locks.idl:35
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/LockManagerSnapshot",
    .name = "LockManagerSnapshot",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-locks.idl",
    .source_line = 35,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/LockManagerSnapshot/dictionary-member/held/f34b7593e70ffa5d48c6c3df", .name = "held", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"held\",\"static\":false,\"special\":[],\"type\":\"sequence<LockInfo>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/LockInfo", .kind = .dictionary, .native_kind = .dictionary, .idl = "LockInfo", .name = "LockInfo", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-locks.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LockManagerSnapshot/dictionary-member/pending/7cfebf3f487d214cd44932f6", .name = "pending", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"pending\",\"static\":false,\"special\":[],\"type\":\"sequence<LockInfo>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/LockInfo", .kind = .dictionary, .native_kind = .dictionary, .idl = "LockInfo", .name = "LockInfo", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-locks.idl", .source_line = 37, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
