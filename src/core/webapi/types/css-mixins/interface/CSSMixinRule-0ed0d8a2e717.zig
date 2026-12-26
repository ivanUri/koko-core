// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-mixins.idl:30
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSMixinRule",
    .name = "CSSMixinRule",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-mixins.idl",
    .source_line = 30,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "CSSGroupingRule",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSMixinRule/attribute/contents/52fa766bd43dcb18774e5d63", .name = "contents", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"contents\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-mixins.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "CSSMixinRule/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-mixins.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "CSSMixinRule/operation/getParameters/b631aeb750b924e6174dcf1b", .name = "getParameters", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getParameters\",\"static\":false,\"special\":[],\"type\":\"sequence<FunctionParameter>\",\"returnType\":\"sequence<FunctionParameter>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/FunctionParameter", .kind = .dictionary, .native_kind = .dictionary, .idl = "FunctionParameter", .name = "FunctionParameter", .nullable = false } } }, .return_type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/FunctionParameter", .kind = .dictionary, .native_kind = .dictionary, .idl = "FunctionParameter", .name = "FunctionParameter", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "css-mixins.idl", .source_line = 32, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
