// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: geometry.idl:112
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/DOMQuadInit",
    .name = "DOMQuadInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "geometry.idl",
    .source_line = 112,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/DOMQuadInit/dictionary-member/p1/cd97307684d9cf690173f807", .name = "p1", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"p1\",\"static\":false,\"special\":[],\"type\":\"DOMPointInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/DOMPointInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DOMPointInit", .name = "DOMPointInit", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geometry.idl", .source_line = 113, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DOMQuadInit/dictionary-member/p2/e635fd53c94b03358b9bf13b", .name = "p2", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"p2\",\"static\":false,\"special\":[],\"type\":\"DOMPointInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/DOMPointInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DOMPointInit", .name = "DOMPointInit", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geometry.idl", .source_line = 114, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DOMQuadInit/dictionary-member/p3/353c31d876ef1644fd75611c", .name = "p3", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"p3\",\"static\":false,\"special\":[],\"type\":\"DOMPointInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/DOMPointInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DOMPointInit", .name = "DOMPointInit", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geometry.idl", .source_line = 115, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DOMQuadInit/dictionary-member/p4/7b8ed586de27d224457210b1", .name = "p4", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"p4\",\"static\":false,\"special\":[],\"type\":\"DOMPointInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/DOMPointInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DOMPointInit", .name = "DOMPointInit", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geometry.idl", .source_line = 116, .structural_status = .integrated }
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
