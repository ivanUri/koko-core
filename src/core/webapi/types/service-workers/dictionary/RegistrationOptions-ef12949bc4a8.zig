// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: service-workers.idl:76
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RegistrationOptions",
    .name = "RegistrationOptions",
    .kind = .dictionary,
    .specification = "WORKERS",
    .source_file = "service-workers.idl",
    .source_line = 76,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RegistrationOptions/dictionary-member/scope/1698b4ecc370685211e9993c", .name = "scope", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"scope\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 77, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RegistrationOptions/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"WorkerType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/WorkerType", .kind = .enum, .native_kind = .enum, .idl = "WorkerType", .name = "WorkerType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"classic\"", .source_file = "service-workers.idl", .source_line = 78, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RegistrationOptions/dictionary-member/updateViaCache/4e8364503748859fd026f97c", .name = "updateViaCache", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"updateViaCache\",\"static\":false,\"special\":[],\"type\":\"ServiceWorkerUpdateViaCache\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ServiceWorkerUpdateViaCache", .kind = .enum, .native_kind = .enum, .idl = "ServiceWorkerUpdateViaCache", .name = "ServiceWorkerUpdateViaCache", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"imports\"", .source_file = "service-workers.idl", .source_line = 79, .structural_status = .integrated }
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
