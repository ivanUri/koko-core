// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cross-origin-storage.idl:23
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/NavigatorCrossOriginStorage",
    .name = "NavigatorCrossOriginStorage",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "cross-origin-storage.idl",
    .source_line = 23,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "interface-mixin/NavigatorCrossOriginStorage/attribute/crossOriginStorage/4c7ec90f5b870f67b3dda19e", .name = "crossOriginStorage", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"crossOriginStorage\",\"static\":false,\"special\":[],\"type\":\"CrossOriginStorageManager\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CrossOriginStorageManager", .kind = .interface, .native_kind = .reference, .idl = "CrossOriginStorageManager", .name = "CrossOriginStorageManager", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cross-origin-storage.idl", .source_line = 24, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface_mixin,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
