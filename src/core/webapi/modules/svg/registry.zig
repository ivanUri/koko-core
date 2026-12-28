// Every SVG DOM type exposed to script, other than SVGElement and SVGRect,
// which the catalog lists directly.

const lists = @import("lists.zig");
const values = @import("values.zig");
const classes = @import("../element/svg/classes.zig");

pub fn registerTypes() []const type {
    return &([_]type{
        @import("../element/svg/Graphics.zig"),
        @import("../element/svg/Geometry.zig"),
        @import("../element/svg/SvgRoot.zig"),
        @import("../element/svg/Anchor.zig"),
        @import("../element/svg/Rect.zig"),
        @import("AnimatedString.zig"),
        @import("Number.zig"),
        values.Length,
        values.AnimatedLength,
        values.AnimatedNumber,
        values.AnimatedInteger,
        values.AnimatedBoolean,
        values.AnimatedEnumeration,
        values.Angle,
        values.AnimatedAngle,
        values.PreserveAspectRatio,
        values.AnimatedPreserveAspectRatio,
        values.AnimatedRect,
        values.Point,
        values.Transform,
        values.UnitTypes,
        lists.LengthList,
        lists.NumberList,
        lists.PointList,
        lists.TransformList,
        lists.StringList,
        lists.AnimatedLengthList,
        lists.AnimatedNumberList,
        lists.AnimatedTransformList,
    } ++ classes.all);
}

test "WebApi: SVG DOM" {
    try @import("../../../../testing/testing.zig").htmlRunner("svg_dom", .{});
}
