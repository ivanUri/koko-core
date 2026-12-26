// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: capture-handle-identity.idl:6
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CaptureHandleConfig",
    .name = "CaptureHandleConfig",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "capture-handle-identity.idl",
    .source_line = 6,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/CaptureHandleConfig/dictionary-member/exposeOrigin/912069e1fe97afbd4d834163", .name = "exposeOrigin", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"exposeOrigin\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "capture-handle-identity.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CaptureHandleConfig/dictionary-member/handle/9bb2ee778a68a122324bbced", .name = "handle", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"handle\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "capture-handle-identity.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CaptureHandleConfig/dictionary-member/permittedOrigins/93dd8447e8a40599b9a4cef4", .name = "permittedOrigins", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"permittedOrigins\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "capture-handle-identity.idl", .source_line = 9, .structural_status = .integrated }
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
