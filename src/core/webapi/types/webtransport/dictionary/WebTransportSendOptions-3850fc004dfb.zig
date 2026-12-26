// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webtransport.idl:94
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/WebTransportSendOptions",
    .name = "WebTransportSendOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webtransport.idl",
    .source_line = 94,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/WebTransportSendOptions/dictionary-member/sendGroup/9bb13b0dce459619fe6cc6c7", .name = "sendGroup", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sendGroup\",\"static\":false,\"special\":[],\"type\":\"WebTransportSendGroup?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/WebTransportSendGroup", .kind = .interface, .native_kind = .reference, .idl = "WebTransportSendGroup", .name = "WebTransportSendGroup", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "webtransport.idl", .source_line = 95, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/WebTransportSendOptions/dictionary-member/sendOrder/26095afb9ab7f8c4297ddb82", .name = "sendOrder", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sendOrder\",\"static\":false,\"special\":[],\"type\":\"long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long long", .kind = .builtin, .native_kind = .i64, .idl = "long long", .name = "long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webtransport.idl", .source_line = 96, .structural_status = .integrated }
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
