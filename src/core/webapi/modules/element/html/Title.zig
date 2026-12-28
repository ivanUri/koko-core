const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");
const testing = @import("../../../../../testing/testing.zig");
const Node = @import("../../dom/Node.zig");
const Element = @import("../../dom/Element.zig");
const HtmlElement = @import("../Html.zig");

const Title = @This();

_proto: *HtmlElement,

pub fn asElement(self: *Title) *Element {
    return self._proto._proto;
}
pub fn asNode(self: *Title) *Node {
    return self.asElement().asNode();
}

pub fn getText(self: *Title, frame: *Frame) []const u8 {
    return self.asNode().getTextContentAlloc(frame.call_arena) catch "";
}

pub fn setText(self: *Title, value: []const u8, frame: *Frame) !void {
    return self.asNode().setTextContent(value, frame);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Title);

    pub const Meta = struct {
        pub const name = "HTMLTitleElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const text = bridge.accessor(Title.getText, Title.setText, .{});
};

test "WebApi: HTMLTitleElement text" {
    try testing.htmlRunner("regression/html_title_text.html", .{});
}
