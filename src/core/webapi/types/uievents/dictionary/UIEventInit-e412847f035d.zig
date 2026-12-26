// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: uievents.idl:13
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/UIEventInit",
    .name = "UIEventInit",
    .kind = .dictionary,
    .specification = "EVENTS",
    .source_file = "uievents.idl",
    .source_line = 13,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/UIEventInit/dictionary-member/detail/af5ba2e396183f4e5bf6c74a", .name = "detail", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"detail\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "uievents.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/UIEventInit/dictionary-member/sourceCapabilities/0f782fdd67917af29026aa89", .name = "sourceCapabilities", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sourceCapabilities\",\"static\":false,\"special\":[],\"type\":\"InputDeviceCapabilities?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/InputDeviceCapabilities", .kind = .interface, .native_kind = .reference, .idl = "InputDeviceCapabilities", .name = "InputDeviceCapabilities", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "input-device-capabilities.idl", .source_line = 23, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/UIEventInit/dictionary-member/view/18539796a6a30b7cb91ca553", .name = "view", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"view\",\"static\":false,\"special\":[],\"type\":\"Window?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Window", .kind = .interface, .native_kind = .reference, .idl = "Window", .name = "Window", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "uievents.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/UIEventInit/dictionary-member/which/6fcfa1ecce46e9456db1144f", .name = "which", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"which\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "uievents.idl", .source_line = 140, .structural_status = .integrated }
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
