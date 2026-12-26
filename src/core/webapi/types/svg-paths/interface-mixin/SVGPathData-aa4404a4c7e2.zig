// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: svg-paths.idl:16
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/SVGPathData",
    .name = "SVGPathData",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "svg-paths.idl",
    .source_line = 16,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "interface-mixin/SVGPathData/operation/getPathData/71b1121ff6fb51f0a0ee62ba", .name = "getPathData", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getPathData\",\"static\":false,\"special\":[],\"type\":\"sequence<SVGPathSegment>\",\"returnType\":\"sequence<SVGPathSegment>\",\"arguments\":[{\"type\":\"SVGPathDataSettings\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/SVGPathSegment", .kind = .interface, .native_kind = .reference, .idl = "SVGPathSegment", .name = "SVGPathSegment", .nullable = false } } }, .return_type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/SVGPathSegment", .kind = .interface, .native_kind = .reference, .idl = "SVGPathSegment", .name = "SVGPathSegment", .nullable = false } } }, .arguments = &.{ .{ .name = "settings", .type = .{ .id = "webref/dictionary/SVGPathDataSettings", .kind = .dictionary, .native_kind = .dictionary, .idl = "SVGPathDataSettings", .name = "SVGPathDataSettings", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "svg-paths.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/SVGPathData/operation/setPathData/e04211fbbb257a04d8177871", .name = "setPathData", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"setPathData\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"sequence<SVGPathSegment>\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "pathData", .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/SVGPathSegment", .kind = .interface, .native_kind = .reference, .idl = "SVGPathSegment", .name = "SVGPathSegment", .nullable = false } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "svg-paths.idl", .source_line = 18, .structural_status = .integrated }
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
