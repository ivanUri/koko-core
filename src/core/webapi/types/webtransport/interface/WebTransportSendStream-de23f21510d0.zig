// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webtransport.idl:128
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WebTransportSendStream",
    .name = "WebTransportSendStream",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webtransport.idl",
    .source_line = 128,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "WritableStream",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WebTransportSendStream/attribute/sendGroup/7e4fabce89d4fd20ba40d531", .name = "sendGroup", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sendGroup\",\"static\":false,\"special\":[],\"type\":\"WebTransportSendGroup?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/WebTransportSendGroup", .kind = .interface, .native_kind = .reference, .idl = "WebTransportSendGroup", .name = "WebTransportSendGroup", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 129, .structural_status = .integrated },
        structural.Member{ .id = "WebTransportSendStream/attribute/sendOrder/ac11b16df97e4c4addc58167", .name = "sendOrder", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sendOrder\",\"static\":false,\"special\":[],\"type\":\"long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long long", .kind = .builtin, .native_kind = .i64, .idl = "long long", .name = "long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 130, .structural_status = .integrated },
        structural.Member{ .id = "WebTransportSendStream/operation/getStats/5a7f550d767a3ece882c8ed2", .name = "getStats", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getStats\",\"static\":false,\"special\":[],\"type\":\"Promise<WebTransportSendStreamStats>\",\"returnType\":\"Promise<WebTransportSendStreamStats>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/WebTransportSendStreamStats", .kind = .dictionary, .native_kind = .dictionary, .idl = "WebTransportSendStreamStats", .name = "WebTransportSendStreamStats", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/WebTransportSendStreamStats", .kind = .dictionary, .native_kind = .dictionary, .idl = "WebTransportSendStreamStats", .name = "WebTransportSendStreamStats", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 131, .structural_status = .integrated },
        structural.Member{ .id = "WebTransportSendStream/operation/getWriter/1813a9b6d858aa6413b165b0", .name = "getWriter", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getWriter\",\"static\":false,\"special\":[],\"type\":\"WebTransportWriter\",\"returnType\":\"WebTransportWriter\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/WebTransportWriter", .kind = .interface, .native_kind = .reference, .idl = "WebTransportWriter", .name = "WebTransportWriter", .nullable = false }, .return_type = .{ .id = "webref/interface/WebTransportWriter", .kind = .interface, .native_kind = .reference, .idl = "WebTransportWriter", .name = "WebTransportWriter", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 132, .structural_status = .integrated }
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
