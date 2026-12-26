// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: edit-context.idl:51
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/TextUpdateEvent",
    .name = "TextUpdateEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "edit-context.idl",
    .source_line = 51,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "TextUpdateEvent/attribute/selectionEnd/f449adac20fdc677cca5a820", .name = "selectionEnd", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"selectionEnd\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "edit-context.idl", .source_line = 57, .structural_status = .integrated },
        structural.Member{ .id = "TextUpdateEvent/attribute/selectionStart/1ab77092ea34fc08267ea893", .name = "selectionStart", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"selectionStart\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "edit-context.idl", .source_line = 56, .structural_status = .integrated },
        structural.Member{ .id = "TextUpdateEvent/attribute/text/5defdcc468377da54408852f", .name = "text", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"text\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "edit-context.idl", .source_line = 55, .structural_status = .integrated },
        structural.Member{ .id = "TextUpdateEvent/attribute/updateRangeEnd/4effc32316e83c0460461dfe", .name = "updateRangeEnd", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"updateRangeEnd\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "edit-context.idl", .source_line = 54, .structural_status = .integrated },
        structural.Member{ .id = "TextUpdateEvent/attribute/updateRangeStart/d19905ccf11123d3f69c3ff5", .name = "updateRangeStart", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"updateRangeStart\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "edit-context.idl", .source_line = 53, .structural_status = .integrated },
        structural.Member{ .id = "TextUpdateEvent/constructor/constructor/fe6cf2f655a861399f3a4371", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"TextUpdateEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/TextUpdateEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "TextUpdateEventInit", .name = "TextUpdateEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "edit-context.idl", .source_line = 52, .structural_status = .integrated }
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
