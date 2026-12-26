// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: trusted-types.idl:19
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/TrustedScriptURL",
    .name = "TrustedScriptURL",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "trusted-types.idl",
    .source_line = 19,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "TrustedScriptURL/dictionary-member/stringifier/0a175323fab97b39034c19e1", .name = "stringifier", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"stringifier\",\"static\":false,\"special\":[\"stringifier\"],\"type\":\"\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "trusted-types.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "TrustedScriptURL/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":\"USVString\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "trusted-types.idl", .source_line = 21, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/trusted-types/trusted_types.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
