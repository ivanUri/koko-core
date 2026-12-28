// Accessor factories for the attribute-reflecting members of SVG elements.

const Frame = @import("../../../../browser/Frame.zig");
const Element = @import("../../dom/Element.zig");
const Svg = @import("../Svg.zig");
const AnimatedString = @import("../../svg/AnimatedString.zig");
const cache = @import("../../svg/cache.zig");
const lists = @import("../../svg/lists.zig");
const values = @import("../../svg/values.zig");

/// The element behind any class in the SVG element hierarchy.
pub fn elementOf(node: anytype) *Element {
    if (@TypeOf(node.*) == Svg) return node._proto;
    return elementOf(node._proto);
}

fn ownerFrame(element: *Element, frame: *Frame) *Frame {
    return element.asNode().ownerFrame(frame);
}

fn Getter(comptime T: type, comptime R: type) type {
    return fn (*T, *Frame) anyerror!R;
}

pub fn length(comptime T: type, comptime name: []const u8, comptime axis: values.Axis, comptime default: []const u8) Getter(T, *values.AnimatedLength) {
    return struct {
        fn get(self: *T, frame: *Frame) anyerror!*values.AnimatedLength {
            const element = elementOf(self);
            return values.AnimatedLength.of(element, name, axis, default, ownerFrame(element, frame));
        }
    }.get;
}

/// `index` selects the half of a "x y" pair; `cache_name` keeps the halves apart.
fn numberValue(comptime T: type, comptime name: []const u8, comptime cache_name: []const u8, comptime default: f64, comptime index: u1, comptime percentage: bool) Getter(T, *values.AnimatedNumber) {
    return struct {
        fn get(self: *T, frame: *Frame) anyerror!*values.AnimatedNumber {
            const element = elementOf(self);
            return cache.get(values.AnimatedNumber, element, cache_name, .{
                ._element = element,
                ._attr = name,
                ._default = default,
                ._index = index,
                ._percentage = percentage,
            }, ownerFrame(element, frame));
        }
    }.get;
}

pub fn number(comptime T: type, comptime name: []const u8, comptime default: f64) Getter(T, *values.AnimatedNumber) {
    return numberValue(T, name, name, default, 0, false);
}

pub fn fraction(comptime T: type, comptime name: []const u8) Getter(T, *values.AnimatedNumber) {
    return numberValue(T, name, name, 0, 0, true);
}

pub fn pairedNumber(comptime T: type, comptime name: []const u8, comptime default: f64, comptime index: u1) Getter(T, *values.AnimatedNumber) {
    return numberValue(T, name, name ++ if (index == 0) " x" else " y", default, index, false);
}

pub fn integer(comptime T: type, comptime name: []const u8, comptime cache_name: []const u8, comptime default: i32, comptime index: u1) Getter(T, *values.AnimatedInteger) {
    return struct {
        fn get(self: *T, frame: *Frame) anyerror!*values.AnimatedInteger {
            const element = elementOf(self);
            return cache.get(values.AnimatedInteger, element, cache_name, .{
                ._element = element,
                ._attr = name,
                ._default = default,
                ._index = index,
            }, ownerFrame(element, frame));
        }
    }.get;
}

pub fn boolean(comptime T: type, comptime name: []const u8) Getter(T, *values.AnimatedBoolean) {
    return struct {
        fn get(self: *T, frame: *Frame) anyerror!*values.AnimatedBoolean {
            const element = elementOf(self);
            return cache.get(values.AnimatedBoolean, element, name, .{ ._element = element, ._attr = name }, ownerFrame(element, frame));
        }
    }.get;
}

pub fn enumerationAs(comptime T: type, comptime name: []const u8, comptime cache_name: []const u8, comptime keywords: []const values.Keyword, comptime default: u16) Getter(T, *values.AnimatedEnumeration) {
    return struct {
        fn get(self: *T, frame: *Frame) anyerror!*values.AnimatedEnumeration {
            const element = elementOf(self);
            return cache.get(values.AnimatedEnumeration, element, cache_name, .{
                ._element = element,
                ._attr = name,
                ._keywords = keywords,
                ._default = default,
            }, ownerFrame(element, frame));
        }
    }.get;
}

pub fn enumeration(comptime T: type, comptime name: []const u8, comptime keywords: []const values.Keyword, comptime default: u16) Getter(T, *values.AnimatedEnumeration) {
    return enumerationAs(T, name, name, keywords, default);
}

pub fn string(comptime T: type, comptime name: []const u8) Getter(T, *AnimatedString) {
    return struct {
        fn get(self: *T, frame: *Frame) anyerror!*AnimatedString {
            const element = elementOf(self);
            return AnimatedString.of(element, name, ownerFrame(element, frame));
        }
    }.get;
}

pub fn lengthList(comptime T: type, comptime name: []const u8) Getter(T, *lists.AnimatedLengthList) {
    return struct {
        fn get(self: *T, frame: *Frame) anyerror!*lists.AnimatedLengthList {
            const element = elementOf(self);
            return lists.AnimatedLengthList.of(element, name, ownerFrame(element, frame));
        }
    }.get;
}

pub fn numberList(comptime T: type, comptime name: []const u8) Getter(T, *lists.AnimatedNumberList) {
    return struct {
        fn get(self: *T, frame: *Frame) anyerror!*lists.AnimatedNumberList {
            const element = elementOf(self);
            return lists.AnimatedNumberList.of(element, name, ownerFrame(element, frame));
        }
    }.get;
}

pub fn transformList(comptime T: type, comptime name: []const u8) Getter(T, *lists.AnimatedTransformList) {
    return struct {
        fn get(self: *T, frame: *Frame) anyerror!*lists.AnimatedTransformList {
            const element = elementOf(self);
            return lists.AnimatedTransformList.of(element, name, ownerFrame(element, frame));
        }
    }.get;
}

pub fn pointList(comptime T: type, comptime animated: bool) Getter(T, *lists.PointList) {
    return struct {
        fn get(self: *T, frame: *Frame) anyerror!*lists.PointList {
            const element = elementOf(self);
            return lists.PointList.of(element, "points", animated, ownerFrame(element, frame));
        }
    }.get;
}

pub fn stringList(comptime T: type, comptime name: []const u8, comptime separator: u8) Getter(T, *lists.StringList) {
    return struct {
        fn get(self: *T, frame: *Frame) anyerror!*lists.StringList {
            const element = elementOf(self);
            return lists.StringList.of(element, name, separator, ownerFrame(element, frame));
        }
    }.get;
}

pub fn viewBox(comptime T: type) Getter(T, *values.AnimatedRect) {
    return struct {
        fn get(self: *T, frame: *Frame) anyerror!*values.AnimatedRect {
            const element = elementOf(self);
            return values.AnimatedRect.of(element, ownerFrame(element, frame));
        }
    }.get;
}

pub fn preserveAspectRatio(comptime T: type) Getter(T, *values.AnimatedPreserveAspectRatio) {
    return struct {
        fn get(self: *T, frame: *Frame) anyerror!*values.AnimatedPreserveAspectRatio {
            const element = elementOf(self);
            return values.AnimatedPreserveAspectRatio.of(element, ownerFrame(element, frame));
        }
    }.get;
}

pub fn angle(comptime T: type, comptime name: []const u8) Getter(T, *values.AnimatedAngle) {
    return struct {
        fn get(self: *T, frame: *Frame) anyerror!*values.AnimatedAngle {
            const element = elementOf(self);
            return values.AnimatedAngle.of(element, name, ownerFrame(element, frame));
        }
    }.get;
}

pub const unit_types: []const values.Keyword = &.{ .{ "userSpaceOnUse", 1 }, .{ "objectBoundingBox", 2 } };
