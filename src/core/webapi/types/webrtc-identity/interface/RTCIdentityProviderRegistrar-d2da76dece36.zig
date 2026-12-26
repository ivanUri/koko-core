// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-identity.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RTCIdentityProviderRegistrar",
    .name = "RTCIdentityProviderRegistrar",
    .kind = .interface,
    .specification = "WEBRTC",
    .source_file = "webrtc-identity.idl",
    .source_line = 12,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "RTCIdentityProvider" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "RTCIdentityProviderRegistrar/operation/register/3db5215063043c1759b2f9ee", .name = "register", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"register\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"RTCIdentityProvider\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "idp", .type = .{ .id = "webref/dictionary/RTCIdentityProvider", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCIdentityProvider", .name = "RTCIdentityProvider", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webrtc-identity.idl", .source_line = 13, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
