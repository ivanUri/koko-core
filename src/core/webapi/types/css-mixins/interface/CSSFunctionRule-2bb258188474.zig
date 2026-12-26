// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-mixins.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSFunctionRule",
    .name = "CSSFunctionRule",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-mixins.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "CSSGroupingRule",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSFunctionRule/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-mixins.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "CSSFunctionRule/attribute/returnType/28fcf1f13f7adfa8ed181487", .name = "returnType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"returnType\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-mixins.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "CSSFunctionRule/operation/getParameters/b631aeb750b924e6174dcf1b", .name = "getParameters", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getParameters\",\"static\":false,\"special\":[],\"type\":\"sequence<FunctionParameter>\",\"returnType\":\"sequence<FunctionParameter>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/FunctionParameter", .kind = .dictionary, .native_kind = .dictionary, .idl = "FunctionParameter", .name = "FunctionParameter", .nullable = false } } }, .return_type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/FunctionParameter", .kind = .dictionary, .native_kind = .dictionary, .idl = "FunctionParameter", .name = "FunctionParameter", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "css-mixins.idl", .source_line = 9, .structural_status = .integrated }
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
