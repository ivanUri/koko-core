// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:485
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/AbstractRange",
    .name = "AbstractRange",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 485,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "AbstractRange/attribute/collapsed/85dcddebe771a033e467ccc3", .name = "collapsed", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"collapsed\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 488, .structural_status = .integrated },
        structural.Member{ .id = "AbstractRange/attribute/endOffset/dd889fba21b4c791906755a0", .name = "endOffset", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"endOffset\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 487, .structural_status = .integrated },
        structural.Member{ .id = "AbstractRange/attribute/startOffset/e88e9b76f04705dd52875a17", .name = "startOffset", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"startOffset\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 486, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/dom/AbstractRange.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
