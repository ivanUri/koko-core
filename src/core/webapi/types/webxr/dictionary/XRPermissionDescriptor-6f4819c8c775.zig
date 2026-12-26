// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr.idl:315
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRPermissionDescriptor",
    .name = "XRPermissionDescriptor",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxr.idl",
    .source_line = 315,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "PermissionDescriptor",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/XRPermissionDescriptor/dictionary-member/mode/be59e47846a4e4bc74a24cb9", .name = "mode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mode\",\"static\":false,\"special\":[],\"type\":\"XRSessionMode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/XRSessionMode", .kind = .enum, .native_kind = .enum, .idl = "XRSessionMode", .name = "XRSessionMode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 316, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRPermissionDescriptor/dictionary-member/optionalFeatures/f2f289f6713314c902582308", .name = "optionalFeatures", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"optionalFeatures\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 318, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRPermissionDescriptor/dictionary-member/requiredFeatures/c1fb204120c5753f16c0ad57", .name = "requiredFeatures", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"requiredFeatures\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 317, .structural_status = .integrated }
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
