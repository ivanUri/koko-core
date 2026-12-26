// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: netinfo.idl:25
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/NavigatorNetworkInformation",
    .name = "NavigatorNetworkInformation",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "netinfo.idl",
    .source_line = 25,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "interface-mixin/NavigatorNetworkInformation/attribute/connection/4f0f00bcf08452bc358315bb", .name = "connection", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"connection\",\"static\":false,\"special\":[],\"type\":\"NetworkInformation\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "NetworkInformation", .name = "NetworkInformation", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "netinfo.idl", .source_line = 26, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
