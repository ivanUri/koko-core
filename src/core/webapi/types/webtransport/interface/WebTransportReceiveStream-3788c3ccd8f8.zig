// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webtransport.idl:147
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WebTransportReceiveStream",
    .name = "WebTransportReceiveStream",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webtransport.idl",
    .source_line = 147,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "ReadableStream",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WebTransportReceiveStream/operation/getStats/5a7f550d767a3ece882c8ed2", .name = "getStats", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getStats\",\"static\":false,\"special\":[],\"type\":\"Promise<WebTransportReceiveStreamStats>\",\"returnType\":\"Promise<WebTransportReceiveStreamStats>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/WebTransportReceiveStreamStats", .kind = .dictionary, .native_kind = .dictionary, .idl = "WebTransportReceiveStreamStats", .name = "WebTransportReceiveStreamStats", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/WebTransportReceiveStreamStats", .kind = .dictionary, .native_kind = .dictionary, .idl = "WebTransportReceiveStreamStats", .name = "WebTransportReceiveStreamStats", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 148, .structural_status = .integrated }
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
