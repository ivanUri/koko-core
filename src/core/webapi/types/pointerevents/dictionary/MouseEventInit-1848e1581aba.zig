// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: pointerevents.idl:68
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MouseEventInit",
    .name = "MouseEventInit",
    .kind = .dictionary,
    .specification = "EVENTS",
    .source_file = "pointerevents.idl",
    .source_line = 68,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventModifierInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MouseEventInit/dictionary-member/button/66b8a2bad255bf76db6596f7", .name = "button", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"button\",\"static\":false,\"special\":[],\"type\":\"short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/short", .kind = .builtin, .native_kind = .i16, .idl = "short", .name = "short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "pointerevents.idl", .source_line = 74, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MouseEventInit/dictionary-member/buttons/1414d07b46589e5b84aa8aab", .name = "buttons", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"buttons\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "pointerevents.idl", .source_line = 75, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MouseEventInit/dictionary-member/clientX/5486c462781f38f1ec799e7a", .name = "clientX", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"clientX\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0.0", .source_file = "cssom-view.idl", .source_line = 182, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MouseEventInit/dictionary-member/clientY/42178dfdf9ab952603e00747", .name = "clientY", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"clientY\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0.0", .source_file = "cssom-view.idl", .source_line = 183, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MouseEventInit/dictionary-member/movementX/882fd227d1a27ecd6a7c1d6a", .name = "movementX", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"movementX\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "pointerlock.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MouseEventInit/dictionary-member/movementY/9e74d0a50f3db1eb09d15918", .name = "movementY", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"movementY\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "pointerlock.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MouseEventInit/dictionary-member/relatedTarget/8b0dcdd380c46747f1124830", .name = "relatedTarget", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"relatedTarget\",\"static\":false,\"special\":[],\"type\":\"EventTarget?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/EventTarget", .kind = .interface, .native_kind = .reference, .idl = "EventTarget", .name = "EventTarget", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "pointerevents.idl", .source_line = 76, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MouseEventInit/dictionary-member/screenX/f02fccc182554def21fa74f9", .name = "screenX", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"screenX\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0.0", .source_file = "cssom-view.idl", .source_line = 180, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MouseEventInit/dictionary-member/screenY/71986c3e3f6eaa589758e929", .name = "screenY", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"screenY\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0.0", .source_file = "cssom-view.idl", .source_line = 181, .structural_status = .integrated }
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
