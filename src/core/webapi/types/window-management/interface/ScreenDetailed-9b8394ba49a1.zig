// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: window-management.idl:41
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ScreenDetailed",
    .name = "ScreenDetailed",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "window-management.idl",
    .source_line = 41,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "Screen",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ScreenDetailed/attribute/availLeft/09198e3cc77092497a1e5249", .name = "availLeft", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"availLeft\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "window-management.idl", .source_line = 42, .structural_status = .integrated },
        structural.Member{ .id = "ScreenDetailed/attribute/availTop/285a2ab76b0b57c42d5253f0", .name = "availTop", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"availTop\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "window-management.idl", .source_line = 43, .structural_status = .integrated },
        structural.Member{ .id = "ScreenDetailed/attribute/devicePixelRatio/7192d2098690d9a8cf5077e0", .name = "devicePixelRatio", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"devicePixelRatio\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "window-management.idl", .source_line = 48, .structural_status = .integrated },
        structural.Member{ .id = "ScreenDetailed/attribute/isInternal/1d713c01cd9922061e899a96", .name = "isInternal", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"isInternal\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "window-management.idl", .source_line = 47, .structural_status = .integrated },
        structural.Member{ .id = "ScreenDetailed/attribute/isPrimary/e653df667d3386377071b103", .name = "isPrimary", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"isPrimary\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "window-management.idl", .source_line = 46, .structural_status = .integrated },
        structural.Member{ .id = "ScreenDetailed/attribute/label/62b25ff41e7d5e22befa3923", .name = "label", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"label\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "window-management.idl", .source_line = 49, .structural_status = .integrated },
        structural.Member{ .id = "ScreenDetailed/attribute/left/a14d1c5b181b7399c0e2b493", .name = "left", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"left\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "window-management.idl", .source_line = 44, .structural_status = .integrated },
        structural.Member{ .id = "ScreenDetailed/attribute/top/bbcd5dcc4e411a298e0672c2", .name = "top", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"top\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "window-management.idl", .source_line = 45, .structural_status = .integrated }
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
