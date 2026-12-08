const js = @import("../../../js/js.zig");
const Node = @import("../../../dom/Node.zig");
const Element = @import("../../../dom/Element.zig");
const HtmlElement = @import("../Html.zig");

const Table = @This();

_proto: *HtmlElement,

pub fn asElement(self: *Table) *Element {
    return self._proto._proto;
}
pub fn asNode(self: *Table) *Node {
    return self.asElement().asNode();
}

const AttributeReflection = @import("AttributeReflection.zig");

pub const JsApi = struct {
    // BEGIN GENERATED WEBIDL BINDINGS
    pub const @"align" = bridge.accessor(AttributeReflection.String(Table, "align").get, AttributeReflection.String(Table, "align").set, .{});
    pub const border = bridge.accessor(AttributeReflection.String(Table, "border").get, AttributeReflection.String(Table, "border").set, .{});
    pub const frame = bridge.accessor(AttributeReflection.String(Table, "frame").get, AttributeReflection.String(Table, "frame").set, .{});
    pub const rules = bridge.accessor(AttributeReflection.String(Table, "rules").get, AttributeReflection.String(Table, "rules").set, .{});
    pub const summary = bridge.accessor(AttributeReflection.String(Table, "summary").get, AttributeReflection.String(Table, "summary").set, .{});
    pub const width = bridge.accessor(AttributeReflection.String(Table, "width").get, AttributeReflection.String(Table, "width").set, .{});
    // END GENERATED WEBIDL BINDINGS
    pub const bridge = js.Bridge(Table);

    pub const Meta = struct {
        pub const name = "HTMLTableElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };
};
