const std = @import("std");
const number = @import("number_attribute.zig");
const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");
const Node = @import("../../dom/Node.zig");
const Element = @import("../../dom/Element.zig");
const HtmlElement = @import("../Html.zig");

const Progress = @This();

_proto: *HtmlElement,

pub fn asElement(self: *Progress) *Element {
    return self._proto._proto;
}
pub fn asNode(self: *Progress) *Node {
    return self.asElement().asNode();
}

pub fn getLabels(self: *Progress, frame: *Frame) !js.Array {
    return @import("Label.zig").getControlLabels(self.asElement(), frame);
}

// Behaviour ported from Lightpanda (https://github.com/lightpanda-io/browser),
// Copyright (C) 2023-2026 Lightpanda (Selecy SAS), AGPL-3.0.

/// Limited to positive numbers, defaulting to 1.
fn getMax(self: *Progress) f64 {
    const max = number.get(self.asElement(), "max") orelse return 1;
    return if (max > 0) max else 1;
}

fn setMax(self: *Progress, value: f64, frame: *Frame) !void {
    if (std.math.isFinite(value) and value <= 0) return;
    return number.set(self.asElement(), "max", value, frame);
}

/// Null without a value attribute (indeterminate); 0 when it is unparsable.
fn currentValue(self: *Progress) ?f64 {
    const element = self.asElement();
    if (element.getAttributeSafe(comptime .wrap("value")) == null) return null;
    return std.math.clamp(number.get(element, "value") orelse 0, 0, self.getMax());
}

fn getValue(self: *Progress) f64 {
    return self.currentValue() orelse 0;
}

fn setValue(self: *Progress, value: f64, frame: *Frame) !void {
    return number.set(self.asElement(), "value", value, frame);
}

fn getPosition(self: *Progress) f64 {
    const value = self.currentValue() orelse return -1;
    return value / self.getMax();
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Progress);

    pub const Meta = struct {
        pub const name = "HTMLProgressElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const max = bridge.accessor(Progress.getMax, Progress.setMax, .{});
    pub const value = bridge.accessor(Progress.getValue, Progress.setValue, .{});
    pub const position = bridge.accessor(Progress.getPosition, null, .{});
    pub const labels = bridge.accessor(Progress.getLabels, null, .{});
};
