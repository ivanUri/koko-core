// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webtransport.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WebTransportDatagramsWritable",
    .name = "WebTransportDatagramsWritable",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webtransport.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "WritableStream",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WebTransportDatagramsWritable/attribute/sendGroup/7e4fabce89d4fd20ba40d531", .name = "sendGroup", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sendGroup\",\"static\":false,\"special\":[],\"type\":\"WebTransportSendGroup?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/WebTransportSendGroup", .kind = .interface, .native_kind = .reference, .idl = "WebTransportSendGroup", .name = "WebTransportSendGroup", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "WebTransportDatagramsWritable/attribute/sendOrder/ac11b16df97e4c4addc58167", .name = "sendOrder", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sendOrder\",\"static\":false,\"special\":[],\"type\":\"long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long long", .kind = .builtin, .native_kind = .i64, .idl = "long long", .name = "long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 9, .structural_status = .integrated }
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
