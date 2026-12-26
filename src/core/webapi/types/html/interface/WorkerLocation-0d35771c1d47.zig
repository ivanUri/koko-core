// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2855
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WorkerLocation",
    .name = "WorkerLocation",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2855,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WorkerLocation/attribute/hash/92c986b7cc14fbdb72fd876c", .name = "hash", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"hash\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2864, .structural_status = .integrated },
        structural.Member{ .id = "WorkerLocation/attribute/host/58f670a3f8a3bdfdb0f083c1", .name = "host", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"host\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2859, .structural_status = .integrated },
        structural.Member{ .id = "WorkerLocation/attribute/hostname/882a63812fa98e8da5abaab5", .name = "hostname", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"hostname\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2860, .structural_status = .integrated },
        structural.Member{ .id = "WorkerLocation/attribute/href/38dc83ecfd549b91583494f1", .name = "href", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"href\",\"static\":false,\"special\":[\"stringifier\"],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2856, .structural_status = .integrated },
        structural.Member{ .id = "WorkerLocation/attribute/origin/9d7a73d5f327225eca4b0022", .name = "origin", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"origin\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2857, .structural_status = .integrated },
        structural.Member{ .id = "WorkerLocation/attribute/pathname/3a0d95be7e7062359a978530", .name = "pathname", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"pathname\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2862, .structural_status = .integrated },
        structural.Member{ .id = "WorkerLocation/attribute/port/45fd9a075ffc5ff640708d0a", .name = "port", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"port\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2861, .structural_status = .integrated },
        structural.Member{ .id = "WorkerLocation/attribute/protocol/03a33012296c4403f5ffd756", .name = "protocol", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"protocol\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2858, .structural_status = .integrated },
        structural.Member{ .id = "WorkerLocation/attribute/search/92679cb73c0a2c3cbfa65aa8", .name = "search", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"search\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2863, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/workers/WorkerLocation.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
