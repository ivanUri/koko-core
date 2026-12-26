// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: background-fetch.idl:81
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/BackgroundFetchEventInit",
    .name = "BackgroundFetchEventInit",
    .kind = .dictionary,
    .specification = "FETCH",
    .source_file = "background-fetch.idl",
    .source_line = 81,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "ExtendableEventInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/BackgroundFetchEventInit/dictionary-member/registration/dbf81f10007ae7135dda03b1", .name = "registration", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"registration\",\"static\":false,\"special\":[],\"type\":\"BackgroundFetchRegistration\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/BackgroundFetchRegistration", .kind = .interface, .native_kind = .reference, .idl = "BackgroundFetchRegistration", .name = "BackgroundFetchRegistration", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "background-fetch.idl", .source_line = 82, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
