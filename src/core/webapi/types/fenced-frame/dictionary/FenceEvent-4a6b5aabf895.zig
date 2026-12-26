// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fenced-frame.idl:43
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/FenceEvent",
    .name = "FenceEvent",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "fenced-frame.idl",
    .source_line = 43,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/FenceEvent/dictionary-member/crossOriginExposed/1ed3f7e6cca5899fe04559c1", .name = "crossOriginExposed", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"crossOriginExposed\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "fenced-frame.idl", .source_line = 59, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FenceEvent/dictionary-member/destination/1f1acb84791c66d4572ffbe5", .name = "destination", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"destination\",\"static\":false,\"special\":[],\"type\":\"sequence<FenceReportingDestination>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/enum/FenceReportingDestination", .kind = .enum, .native_kind = .enum, .idl = "FenceReportingDestination", .name = "FenceReportingDestination", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fenced-frame.idl", .source_line = 51, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FenceEvent/dictionary-member/destinationURL/ec65eed9305270c00194ae85", .name = "destinationURL", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"destinationURL\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fenced-frame.idl", .source_line = 67, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FenceEvent/dictionary-member/eventData/947eaf20d794f660eff2a071", .name = "eventData", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"eventData\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fenced-frame.idl", .source_line = 50, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FenceEvent/dictionary-member/eventType/d641eb1a4abcdcf967ea620a", .name = "eventType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"eventType\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fenced-frame.idl", .source_line = 49, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FenceEvent/dictionary-member/once/a0606d111d4b0307c0b9fd26", .name = "once", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"once\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "fenced-frame.idl", .source_line = 63, .structural_status = .integrated }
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
