const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");
const Node = @import("../../dom/Node.zig");
const Element = @import("../../dom/Element.zig");
const HtmlElement = @import("../Html.zig");
const collections = @import("../../collections/collections.zig");

const DataList = @This();

_proto: *HtmlElement,

pub fn asElement(self: *DataList) *Element {
    return self._proto._proto;
}
pub fn asNode(self: *DataList) *Node {
    return self.asElement().asNode();
}

pub fn getOptions(self: *DataList, frame: *Frame) !*collections.HTMLCollection {
    const node_live = collections.NodeLive(.tag).init(self.asNode(), .option, frame);
    return node_live.runtimeGenericWrap(frame);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(DataList);

    pub const Meta = struct {
        pub const name = "HTMLDataListElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const options = bridge.accessor(DataList.getOptions, null, .{});
};

const testing = @import("../../../../../testing/testing.zig");
test "WebApi: HTMLDataListElement options" {
    try testing.htmlRunner("regression/html_datalist_options.html", .{});
}
