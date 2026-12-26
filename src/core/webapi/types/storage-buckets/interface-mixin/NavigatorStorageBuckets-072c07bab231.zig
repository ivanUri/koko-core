// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: storage-buckets.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/NavigatorStorageBuckets",
    .name = "NavigatorStorageBuckets",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "storage-buckets.idl",
    .source_line = 7,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "interface-mixin/NavigatorStorageBuckets/attribute/storageBuckets/898d3ef35ab0a64dbd5a9bbf", .name = "storageBuckets", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"storageBuckets\",\"static\":false,\"special\":[],\"type\":\"StorageBucketManager\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/StorageBucketManager", .kind = .interface, .native_kind = .reference, .idl = "StorageBucketManager", .name = "StorageBucketManager", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "storage-buckets.idl", .source_line = 8, .structural_status = .integrated }},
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
