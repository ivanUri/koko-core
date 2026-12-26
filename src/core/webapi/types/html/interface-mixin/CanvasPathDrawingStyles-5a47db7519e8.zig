// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1498
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/CanvasPathDrawingStyles",
    .name = "CanvasPathDrawingStyles",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1498,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "interface-mixin/CanvasPathDrawingStyles/attribute/lineCap/633d5e79d44d889abaeee6f7", .name = "lineCap", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"lineCap\",\"static\":false,\"special\":[],\"type\":\"CanvasLineCap\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/CanvasLineCap", .kind = .enum, .native_kind = .enum, .idl = "CanvasLineCap", .name = "CanvasLineCap", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1501, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/CanvasPathDrawingStyles/attribute/lineDashOffset/44413a4bada5c257597fdd86", .name = "lineDashOffset", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"lineDashOffset\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1508, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/CanvasPathDrawingStyles/attribute/lineJoin/3c87fa7ab28e2e65a985826a", .name = "lineJoin", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"lineJoin\",\"static\":false,\"special\":[],\"type\":\"CanvasLineJoin\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/CanvasLineJoin", .kind = .enum, .native_kind = .enum, .idl = "CanvasLineJoin", .name = "CanvasLineJoin", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1502, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/CanvasPathDrawingStyles/attribute/lineWidth/f2edc28ff9c8c8b926bf8414", .name = "lineWidth", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"lineWidth\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1500, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/CanvasPathDrawingStyles/attribute/miterLimit/26b962ef7f3f78e332c8d679", .name = "miterLimit", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"miterLimit\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1503, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/CanvasPathDrawingStyles/operation/getLineDash/c38e0eab9515f19ec64b2875", .name = "getLineDash", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getLineDash\",\"static\":false,\"special\":[],\"type\":\"sequence<unrestricted double>\",\"returnType\":\"sequence<unrestricted double>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false } } }, .return_type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1507, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/CanvasPathDrawingStyles/operation/setLineDash/42b5631c19b57c8f47601e66", .name = "setLineDash", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"setLineDash\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"sequence<unrestricted double>\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "segments", .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 1506, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface_mixin,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
