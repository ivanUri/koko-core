// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: hid.idl:55
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/HIDConnectionEvent",
    .name = "HIDConnectionEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "hid.idl",
    .source_line = 55,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "ServiceWorker", "Window" },
    .secure_context = true,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "HIDConnectionEvent/attribute/device/ed970cac4a98ceb3a89672d6", .name = "device", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"device\",\"static\":false,\"special\":[],\"type\":\"HIDDevice\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/HIDDevice", .kind = .interface, .native_kind = .reference, .idl = "HIDDevice", .name = "HIDDevice", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 57, .structural_status = .integrated },
        structural.Member{ .id = "HIDConnectionEvent/constructor/constructor/06f9a7843cee555dd3984b13", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"HIDConnectionEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/HIDConnectionEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "HIDConnectionEventInit", .name = "HIDConnectionEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "hid.idl", .source_line = 56, .structural_status = .integrated }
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
