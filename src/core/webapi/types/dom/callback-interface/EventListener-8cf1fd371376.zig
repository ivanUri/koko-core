// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:71
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/callback-interface/EventListener",
    .name = "EventListener",
    .kind = .callback_interface,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 71,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "callback-interface/EventListener/operation/handleEvent/e200ebb929dec7075531b8c0", .name = "handleEvent", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"handleEvent\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"Event\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "event", .type = .{ .id = "webref/interface/Event", .kind = .interface, .native_kind = .reference, .idl = "Event", .name = "Event", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "dom.idl", .source_line = 72, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .callback_interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
