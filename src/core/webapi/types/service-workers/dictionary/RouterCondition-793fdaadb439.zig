// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: service-workers.idl:179
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RouterCondition",
    .name = "RouterCondition",
    .kind = .dictionary,
    .specification = "WORKERS",
    .source_file = "service-workers.idl",
    .source_line = 179,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RouterCondition/dictionary-member/_or/285f646e008ae12ebd95b751", .name = "_or", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"_or\",\"static\":false,\"special\":[],\"type\":\"sequence<RouterCondition>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/RouterCondition", .kind = .dictionary, .native_kind = .dictionary, .idl = "RouterCondition", .name = "RouterCondition", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 186, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RouterCondition/dictionary-member/not/865ed46fd65bbffb0598632d", .name = "not", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"not\",\"static\":false,\"special\":[],\"type\":\"RouterCondition\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/RouterCondition", .kind = .dictionary, .native_kind = .dictionary, .idl = "RouterCondition", .name = "RouterCondition", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 187, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RouterCondition/dictionary-member/requestDestination/df5c50e7b7f9493001a949c6", .name = "requestDestination", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"requestDestination\",\"static\":false,\"special\":[],\"type\":\"RequestDestination\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/RequestDestination", .kind = .enum, .native_kind = .enum, .idl = "RequestDestination", .name = "RequestDestination", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 183, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RouterCondition/dictionary-member/requestMethod/3c5b8da8e57053527de305fb", .name = "requestMethod", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"requestMethod\",\"static\":false,\"special\":[],\"type\":\"ByteString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/ByteString", .kind = .builtin, .native_kind = .string, .idl = "ByteString", .name = "ByteString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 181, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RouterCondition/dictionary-member/requestMode/64d88e88cb63a88069555fd6", .name = "requestMode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"requestMode\",\"static\":false,\"special\":[],\"type\":\"RequestMode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/RequestMode", .kind = .enum, .native_kind = .enum, .idl = "RequestMode", .name = "RequestMode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 182, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RouterCondition/dictionary-member/runningStatus/1bf05e542a211ebcce746ecc", .name = "runningStatus", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"runningStatus\",\"static\":false,\"special\":[],\"type\":\"RunningStatus\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/RunningStatus", .kind = .enum, .native_kind = .enum, .idl = "RunningStatus", .name = "RunningStatus", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 184, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RouterCondition/dictionary-member/urlPattern/64ee2772b6a96a4026d962b3", .name = "urlPattern", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"urlPattern\",\"static\":false,\"special\":[],\"type\":\"URLPatternCompatible\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/URLPatternCompatible", .kind = .typedef, .native_kind = .typedef, .idl = "URLPatternCompatible", .name = "URLPatternCompatible", .nullable = false, .target = &.{ .id = "union/e99e29c7efd954d574451157", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 180, .structural_status = .integrated }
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
