// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webvtt.idl:30
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/VTTRegion",
    .name = "VTTRegion",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webvtt.idl",
    .source_line = 30,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "VTTRegion/attribute/id/5e373901d658b7b57bee071e", .name = "id", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webvtt.idl", .source_line = 32, .structural_status = .integrated },
        structural.Member{ .id = "VTTRegion/attribute/lines/8ec797dbc47dfb25013b612e", .name = "lines", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"lines\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webvtt.idl", .source_line = 34, .structural_status = .integrated },
        structural.Member{ .id = "VTTRegion/attribute/regionAnchorX/ff3a2d34af45729a9e4e43ac", .name = "regionAnchorX", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"regionAnchorX\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webvtt.idl", .source_line = 35, .structural_status = .integrated },
        structural.Member{ .id = "VTTRegion/attribute/regionAnchorY/19a217d883ecd37d41a93b4b", .name = "regionAnchorY", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"regionAnchorY\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webvtt.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "VTTRegion/attribute/scroll/958b17277f255d8f1f7eba75", .name = "scroll", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"scroll\",\"static\":false,\"special\":[],\"type\":\"ScrollSetting\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ScrollSetting", .kind = .enum, .native_kind = .enum, .idl = "ScrollSetting", .name = "ScrollSetting", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webvtt.idl", .source_line = 39, .structural_status = .integrated },
        structural.Member{ .id = "VTTRegion/attribute/viewportAnchorX/65df486a368df3d81a530f61", .name = "viewportAnchorX", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"viewportAnchorX\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webvtt.idl", .source_line = 37, .structural_status = .integrated },
        structural.Member{ .id = "VTTRegion/attribute/viewportAnchorY/56ec438c096ae0d989fadfbf", .name = "viewportAnchorY", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"viewportAnchorY\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webvtt.idl", .source_line = 38, .structural_status = .integrated },
        structural.Member{ .id = "VTTRegion/attribute/width/983fbe38e91fa21974da60e7", .name = "width", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"width\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webvtt.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "VTTRegion/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webvtt.idl", .source_line = 31, .structural_status = .integrated }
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
