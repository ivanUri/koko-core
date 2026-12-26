// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: edit-context.idl:71
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/TextFormat",
    .name = "TextFormat",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "edit-context.idl",
    .source_line = 71,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "TextFormat/attribute/rangeEnd/8d69872e8bfc8e236f8e1d22", .name = "rangeEnd", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"rangeEnd\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "edit-context.idl", .source_line = 74, .structural_status = .integrated },
        structural.Member{ .id = "TextFormat/attribute/rangeStart/448eac97ceba0d843316a575", .name = "rangeStart", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"rangeStart\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "edit-context.idl", .source_line = 73, .structural_status = .integrated },
        structural.Member{ .id = "TextFormat/attribute/underlineStyle/e94243ea69f03aa933269d48", .name = "underlineStyle", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"underlineStyle\",\"static\":false,\"special\":[],\"type\":\"UnderlineStyle\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/UnderlineStyle", .kind = .enum, .native_kind = .enum, .idl = "UnderlineStyle", .name = "UnderlineStyle", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "edit-context.idl", .source_line = 75, .structural_status = .integrated },
        structural.Member{ .id = "TextFormat/attribute/underlineThickness/5692557473d49a410df45cbf", .name = "underlineThickness", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"underlineThickness\",\"static\":false,\"special\":[],\"type\":\"UnderlineThickness\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/UnderlineThickness", .kind = .enum, .native_kind = .enum, .idl = "UnderlineThickness", .name = "UnderlineThickness", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "edit-context.idl", .source_line = 76, .structural_status = .integrated },
        structural.Member{ .id = "TextFormat/constructor/constructor/5c436d56f91702b7e239a7a7", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"TextFormatInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/TextFormatInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "TextFormatInit", .name = "TextFormatInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "edit-context.idl", .source_line = 72, .structural_status = .integrated }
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
