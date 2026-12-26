const js = @import("../../../../js/js.zig");
const String = @import("../../../../../support/string.zig").String;
const Frame = @import("../../../../browser/Frame.zig");
const Node = @import("../../dom/Node.zig");
const Element = @import("../../dom/Element.zig");
const HtmlElement = @import("../Html.zig");

const Output = @This();

_proto: *HtmlElement,

pub fn asElement(self: *Output) *Element {
    return self._proto._proto;
}
pub fn asNode(self: *Output) *Node {
    return self.asElement().asNode();
}

pub fn getLabels(self: *Output, frame: *Frame) !js.Array {
    return @import("Label.zig").getControlLabels(self.asElement(), frame);
}

pub fn getHtmlForList(self: *Output, frame: *Frame) !*@import("../../collections/collections.zig").DOMTokenList {
    return self.asElement().getHtmlForList(frame);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Output);

    pub const Meta = struct {
        pub const name = "HTMLOutputElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const labels = bridge.accessor(Output.getLabels, null, .{});
    pub const htmlFor = bridge.accessor(Output.getHtmlForList, setHtmlFor, .{});
    fn setHtmlFor(self: *Output, value: String, frame: *Frame) !void {
        try (try self.getHtmlForList(frame)).setValue(value, frame);
    }
};
