// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: touch-events.idl:50
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/TouchList",
    .name = "TouchList",
    .kind = .interface,
    .specification = "EVENTS",
    .source_file = "touch-events.idl",
    .source_line = 50,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "TouchList/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "touch-events.idl", .source_line = 51, .structural_status = .integrated },
        structural.Member{ .id = "TouchList/operation/item/44ab7807c8815a39f0f5285a", .name = "item", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"item\",\"static\":false,\"special\":[\"getter\"],\"type\":\"Touch?\",\"returnType\":\"Touch?\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Touch", .kind = .interface, .native_kind = .reference, .idl = "Touch", .name = "Touch", .nullable = true }, .return_type = .{ .id = "webref/interface/Touch", .kind = .interface, .native_kind = .reference, .idl = "Touch", .name = "Touch", .nullable = true }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "touch-events.idl", .source_line = 52, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/event/TouchList.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
