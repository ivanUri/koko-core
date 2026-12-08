//! Explicit distinguishable union families, selected before conversion.
//! This is not a general replacement for the legacy Zig union heuristic.
const js = @import("js.zig");

// (interface or long): branded interface first, otherwise ToNumber modulo.
pub fn InterfaceOrLong(comptime Interface: type) type {
    return struct {
        value: union(enum) { object: *Interface, number: i32 },
        pub const webidl_union_argument = true;

        pub fn fromValue(input: js.Value) !@This() {
            if (input.isObject()) {
                if (input.toZig(*Interface)) |object| {
                    return .{ .value = .{ .object = object } };
                } else |_| {}
            }
            return .{ .value = .{ .number = try js.WebIDLInteger.fromNumber(i32, try input.toF64(), .modulo) } };
        }
    };
}

// (double or sequence<double>): GetMethod(Symbol.iterator) once on objects;
// use that exact method for the sequence branch, otherwise restricted double.
pub const DoubleOrSequence = struct {
    value: union(enum) { scalar: f64, sequence: []const js.WebIDLFloat.Double },
    pub const webidl_union_argument = true;

    pub fn fromValue(input: js.Value) !@This() {
        if (try js.WebIDLSequence.iteratorMethod(input)) |method| {
            return .{ .value = .{ .sequence = try js.WebIDLSequence.fromMethod(js.WebIDLFloat.Double, input, method) } };
        }
        return .{ .value = .{ .scalar = (try js.WebIDLFloat.Double.fromValue(input)).value } };
    }
};

pub fn isArgument(comptime T: type) bool {
    return @typeInfo(T) == .@"struct" and @hasDecl(T, "webidl_union_argument");
}
