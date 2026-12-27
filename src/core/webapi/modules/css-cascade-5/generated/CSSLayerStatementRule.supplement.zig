// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/css/CSSLayerStatementRule.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "CSSLayerStatementRule";
pub const definition_id = "webref/interface/CSSLayerStatementRule";
pub const owner = "src/core/webapi/modules/css/CSSLayerStatementRule.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "CSSLayerStatementRule/attribute/nameList/9aa26a29aa565039a2cb7986", .name = "nameList", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"nameList\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<CSSOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/css-cascade-5.json", .source_line = 0, .structural_status = .typed },
};
