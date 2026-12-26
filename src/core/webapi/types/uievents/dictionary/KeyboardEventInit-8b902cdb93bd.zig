// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: uievents.idl:66
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/KeyboardEventInit",
    .name = "KeyboardEventInit",
    .kind = .dictionary,
    .specification = "EVENTS",
    .source_file = "uievents.idl",
    .source_line = 66,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventModifierInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/KeyboardEventInit/dictionary-member/charCode/618186700ecf7270b8f08bbc", .name = "charCode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"charCode\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "uievents.idl", .source_line = 151, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/KeyboardEventInit/dictionary-member/code/b059749765b6e83113ea1ec3", .name = "code", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"code\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "uievents.idl", .source_line = 68, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/KeyboardEventInit/dictionary-member/isComposing/acd7ead2c39d2e6c26933cdd", .name = "isComposing", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"isComposing\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "uievents.idl", .source_line = 71, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/KeyboardEventInit/dictionary-member/key/35dae75da807aa1a342857e0", .name = "key", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"key\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "uievents.idl", .source_line = 67, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/KeyboardEventInit/dictionary-member/keyCode/d8b18e82495b6de5e12aac13", .name = "keyCode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"keyCode\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "uievents.idl", .source_line = 152, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/KeyboardEventInit/dictionary-member/location/59c8c53a1ed572d47ee27e8f", .name = "location", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"location\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "uievents.idl", .source_line = 69, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/KeyboardEventInit/dictionary-member/repeat/49dad585ed04f1b43508998d", .name = "repeat", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"repeat\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "uievents.idl", .source_line = 70, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
