// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: performance-measure-memory.idl:6
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MemoryMeasurement",
    .name = "MemoryMeasurement",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "performance-measure-memory.idl",
    .source_line = 6,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MemoryMeasurement/dictionary-member/breakdown/8414c41c8be29c93c38a8a57", .name = "breakdown", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"breakdown\",\"static\":false,\"special\":[],\"type\":\"sequence<MemoryBreakdownEntry>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/MemoryBreakdownEntry", .kind = .dictionary, .native_kind = .dictionary, .idl = "MemoryBreakdownEntry", .name = "MemoryBreakdownEntry", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "performance-measure-memory.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MemoryMeasurement/dictionary-member/bytes/44d22adae1ac4248b0655c39", .name = "bytes", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bytes\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "performance-measure-memory.idl", .source_line = 7, .structural_status = .integrated }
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
