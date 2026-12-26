// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: autofill-event.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/AutofillEvent",
    .name = "AutofillEvent",
    .kind = .interface,
    .specification = "EVENTS",
    .source_file = "autofill-event.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "AutofillEvent/attribute/autofillValues/0c1aea3ebbb1bdfcb141237d", .name = "autofillValues", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"autofillValues\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<AutofillValueEntry>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/AutofillValueEntry", .kind = .dictionary, .native_kind = .dictionary, .idl = "AutofillValueEntry", .name = "AutofillValueEntry", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "autofill-event.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "AutofillEvent/attribute/refill/66b5eae3195103aa45d68177", .name = "refill", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"refill\",\"static\":false,\"special\":[],\"type\":\"RefillCallback?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/callback/RefillCallback", .kind = .callback, .native_kind = .callback, .idl = "RefillCallback", .name = "RefillCallback", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "autofill-event.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "AutofillEvent/constructor/constructor/7f290e753beec00536fe9af3", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"AutofillEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/AutofillEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "AutofillEventInit", .name = "AutofillEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "autofill-event.idl", .source_line = 8, .structural_status = .integrated }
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
