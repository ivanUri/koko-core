// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: digital-goods.idl:41
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PurchaseDetails",
    .name = "PurchaseDetails",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "digital-goods.idl",
    .source_line = 41,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PurchaseDetails/dictionary-member/itemId/28c081dfafba570d7cb10578", .name = "itemId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"itemId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "digital-goods.idl", .source_line = 42, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PurchaseDetails/dictionary-member/purchaseToken/d9631580e172700ea083ae13", .name = "purchaseToken", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"purchaseToken\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "digital-goods.idl", .source_line = 43, .structural_status = .integrated }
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
