//! Arity-only effective overload sets. Type-distinguished and variadic
//! signatures require explicit dispatch metadata, not speculative coercion.
const std = @import("std");

pub const Signature = struct { required: usize, maximum: usize };

pub fn select(comptime signatures: []const Signature, count: usize) error{TypeError}!usize {
    comptime {
        if (signatures.len == 0) @compileError("Empty WebIDL overload set");
        for (signatures, 0..) |sig, i| {
            if (sig.required > sig.maximum) @compileError("Invalid overload arity");
            for (signatures[0..i]) |prior| {
                if (sig.required <= prior.maximum and prior.required <= sig.maximum)
                    @compileError("Type-distinguished overloads need explicit dispatch");
            }
        }
    }
    const maximum = comptime blk: {
        var max: usize = 0;
        for (signatures) |sig| max = @max(max, sig.maximum);
        break :blk max;
    };
    const effective = @min(count, maximum);
    inline for (signatures, 0..) |sig, i| {
        if (effective >= sig.required and effective <= sig.maximum) return i;
    }
    return error.TypeError;
}

test "WebIDL arity overload selection" {
    const testing = std.testing;
    const signatures: []const Signature = &.{ Signature{ .required = 0, .maximum = 0 }, Signature{ .required = 1, .maximum = 1 } };
    try testing.expectEqual(@as(usize, 0), try select(signatures, 0));
    try testing.expectEqual(@as(usize, 1), try select(signatures, 1));
    try testing.expectEqual(@as(usize, 1), try select(signatures, 5));
    try testing.expectError(error.TypeError, select(&.{.{ .required = 2, .maximum = 2 }}, 1));
}
