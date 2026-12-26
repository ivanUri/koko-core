// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:154
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/Slottable",
    .name = "Slottable",
    .kind = .interface_mixin,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 154,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "interface-mixin/Slottable/attribute/assignedSlot/7f297ca13942dba0bae3d1e0", .name = "assignedSlot", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"assignedSlot\",\"static\":false,\"special\":[],\"type\":\"HTMLSlotElement?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/HTMLSlotElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLSlotElement", .name = "HTMLSlotElement", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 155, .structural_status = .integrated }},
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
