// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webextensions-browser-global.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Browser",
    .name = "Browser",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webextensions-browser-global.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "Browser/attribute/alarms/19a15e09de233a489077ecbf", .name = "alarms", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"alarms\",\"static\":false,\"special\":[],\"type\":\"Alarms\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Alarms", .kind = .interface, .native_kind = .reference, .idl = "Alarms", .name = "Alarms", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webextensions.idl", .source_line = 18, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
