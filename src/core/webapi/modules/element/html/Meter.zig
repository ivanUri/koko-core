const std = @import("std");
const number = @import("number_attribute.zig");
const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");
const Node = @import("../../dom/Node.zig");
const Element = @import("../../dom/Element.zig");
const HtmlElement = @import("../Html.zig");

const Meter = @This();

_proto: *HtmlElement,

pub fn asElement(self: *Meter) *Element {
    return self._proto._proto;
}
pub fn asNode(self: *Meter) *Node {
    return self.asElement().asNode();
}

pub fn getLabels(self: *Meter, frame: *Frame) !js.Array {
    return @import("Label.zig").getControlLabels(self.asElement(), frame);
}

// Behaviour ported from Lightpanda (https://github.com/lightpanda-io/browser),
// Copyright (C) 2023-2026 Lightpanda (Selecy SAS), AGPL-3.0.

fn getMin(self: *Meter) f64 {
    return number.get(self.asElement(), "min") orelse 0;
}

fn getMax(self: *Meter) f64 {
    return @max(number.get(self.asElement(), "max") orelse 1, self.getMin());
}

fn getValue(self: *Meter) f64 {
    return std.math.clamp(number.get(self.asElement(), "value") orelse 0, self.getMin(), self.getMax());
}

fn getLow(self: *Meter) f64 {
    const min = self.getMin();
    return std.math.clamp(number.get(self.asElement(), "low") orelse min, min, self.getMax());
}

fn getHigh(self: *Meter) f64 {
    const max = self.getMax();
    return std.math.clamp(number.get(self.asElement(), "high") orelse max, self.getLow(), max);
}

fn getOptimum(self: *Meter) f64 {
    const min = self.getMin();
    const max = self.getMax();
    return std.math.clamp(number.get(self.asElement(), "optimum") orelse (min + max) / 2, min, max);
}

fn setValue(self: *Meter, value: f64, frame: *Frame) !void {
    return number.set(self.asElement(), "value", value, frame);
}
fn setMin(self: *Meter, value: f64, frame: *Frame) !void {
    return number.set(self.asElement(), "min", value, frame);
}
fn setMax(self: *Meter, value: f64, frame: *Frame) !void {
    return number.set(self.asElement(), "max", value, frame);
}
fn setLow(self: *Meter, value: f64, frame: *Frame) !void {
    return number.set(self.asElement(), "low", value, frame);
}
fn setHigh(self: *Meter, value: f64, frame: *Frame) !void {
    return number.set(self.asElement(), "high", value, frame);
}
fn setOptimum(self: *Meter, value: f64, frame: *Frame) !void {
    return number.set(self.asElement(), "optimum", value, frame);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Meter);

    pub const Meta = struct {
        pub const name = "HTMLMeterElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const value = bridge.accessor(Meter.getValue, Meter.setValue, .{});
    pub const min = bridge.accessor(Meter.getMin, Meter.setMin, .{});
    pub const max = bridge.accessor(Meter.getMax, Meter.setMax, .{});
    pub const low = bridge.accessor(Meter.getLow, Meter.setLow, .{});
    pub const high = bridge.accessor(Meter.getHigh, Meter.setHigh, .{});
    pub const optimum = bridge.accessor(Meter.getOptimum, Meter.setOptimum, .{});
    pub const labels = bridge.accessor(Meter.getLabels, null, .{});
};
