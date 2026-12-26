// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: ua-client-hints.idl:25
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/UALowEntropyJSON",
    .name = "UALowEntropyJSON",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "ua-client-hints.idl",
    .source_line = 25,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/UALowEntropyJSON/dictionary-member/brands/c815f152d8aee1e17ce3fc92", .name = "brands", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"brands\",\"static\":false,\"special\":[],\"type\":\"sequence<NavigatorUABrandVersion>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/NavigatorUABrandVersion", .kind = .dictionary, .native_kind = .dictionary, .idl = "NavigatorUABrandVersion", .name = "NavigatorUABrandVersion", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "ua-client-hints.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/UALowEntropyJSON/dictionary-member/mobile/9ef6d8a3314ce523c64de8dd", .name = "mobile", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mobile\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "ua-client-hints.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/UALowEntropyJSON/dictionary-member/platform/e2ec2993315bf789acd5a43a", .name = "platform", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"platform\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "ua-client-hints.idl", .source_line = 28, .structural_status = .integrated }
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
