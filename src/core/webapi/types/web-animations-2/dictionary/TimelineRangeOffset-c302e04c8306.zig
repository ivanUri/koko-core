// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-animations-2.idl:98
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/TimelineRangeOffset",
    .name = "TimelineRangeOffset",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-animations-2.idl",
    .source_line = 98,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/TimelineRangeOffset/dictionary-member/offset/e3fd460ee9f7ad99a96ce598", .name = "offset", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"offset\",\"static\":false,\"special\":[],\"type\":\"CSSNumericValue\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSNumericValue", .kind = .interface, .native_kind = .reference, .idl = "CSSNumericValue", .name = "CSSNumericValue", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-animations-2.idl", .source_line = 100, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TimelineRangeOffset/dictionary-member/rangeName/910511d0649e1e2ba032d2af", .name = "rangeName", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rangeName\",\"static\":false,\"special\":[],\"type\":\"CSSOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-animations-2.idl", .source_line = 99, .structural_status = .integrated }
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
