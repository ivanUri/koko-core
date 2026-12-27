// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/css/CSSContainerRule.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "CSSContainerRule";
pub const definition_id = "webref/interface/CSSContainerRule";
pub const owner = "src/core/webapi/modules/css/CSSContainerRule.zig";
pub const missing_members = &.{
    structural.Member{ .id = "CSSContainerRule/attribute/conditions/3717daa1069403507b11da0b", .name = "conditions", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"conditions\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<CSSContainerCondition>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/CSSContainerCondition", .kind = .dictionary, .native_kind = .dictionary, .idl = "CSSContainerCondition", .name = "CSSContainerCondition", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/css-conditional-5.json", .source_line = 0, .structural_status = .typed },
};

pub const unverified_members = &.{
    structural.Member{ .id = "CSSContainerRule/attribute/containerName/0bf1dbfb9dd81e13602d71ba", .name = "containerName", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"containerName\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/css-conditional-5.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "CSSContainerRule/attribute/containerQuery/f4eeb433bb411f18154eceea", .name = "containerQuery", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"containerQuery\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/css-conditional-5.json", .source_line = 0, .structural_status = .typed },
};
