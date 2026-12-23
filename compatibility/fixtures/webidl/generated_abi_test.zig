//! Generated ABI smoke, deliberately independent of V8. Actual JS semantics
//! are tested separately by the Core HTML regression fixtures.
const std = @import("std");
const idl = @import("koko_idl").binding;
const generated = @import("generated");

const State = struct {
    receiver: u8 = 0,
    argument: u8 = 0,
    forged: u8 = 0,
    conversions: usize = 0,
    defaults: usize = 0,
    returned_dictionary: bool = false,

    fn state(userdata: *anyopaque) *State {
        return @ptrCast(@alignCast(userdata));
    }
    fn typeOf(userdata: *anyopaque, value: idl.Value) idl.Error!idl.ValueKind {
        const self = state(userdata);
        return if (value.handle == @as(*anyopaque, &self.argument)) .undefined else .object;
    }
    fn brand(userdata: *anyopaque, value: idl.Value, descriptor: *const idl.TypeDescriptor) idl.Error!bool {
        return value.handle == @as(*anyopaque, &state(userdata).receiver) and std.mem.eql(u8, descriptor.name, "TextEncoder");
    }
    fn convert(userdata: *anyopaque, value: idl.Value, kind: idl.ConversionKind) idl.Error!idl.NativeValue {
        state(userdata).conversions += 1;
        return switch (kind) {
            .usv_string => .{ .kind = .usv_string, .value = .{ .usv_string = &.{'A'} } },
            .uint8_array => .{ .kind = .uint8_array, .value = .{ .typed_array = .{ .kind = .uint8, .element_size = 1, .value = value } } },
            else => error.Unsupported,
        };
    }
    fn convertDefault(userdata: *anyopaque, literal: []const u8, parameter: *const idl.Parameter) idl.Error!idl.NativeValue {
        if (parameter.kind != .usv_string or !std.mem.eql(u8, literal, "\"\"")) return error.InvalidBinding;
        state(userdata).defaults += 1;
        return .{ .kind = .usv_string, .value = .{ .usv_string = &.{} } };
    }
    fn toJs(userdata: *anyopaque, value: *const idl.NativeValue) idl.Error!idl.Value {
        const self = state(userdata);
        switch (value.value) {
            .typed_array => |item| return item.value,
            .dictionary => |item| {
                if (item.fields.len != 2 or item.fields[0].value.value.unsigned_long_long != 1) return error.InvalidBinding;
                self.returned_dictionary = true;
            },
            else => return error.Unsupported,
        }
        return .{ .handle = &self.receiver };
    }
    fn isUint8Array(userdata: *anyopaque, value: idl.Value) idl.Error!bool {
        return value.handle == @as(*anyopaque, &state(userdata).receiver);
    }
    fn encode(userdata: *anyopaque, receiver: idl.Value, args: []const idl.NativeValue) idl.Error!idl.NativeValue {
        _ = userdata;
        if (args.len != 1 or args[0].presence != .defaulted or args[0].value.usv_string.len != 0) return error.InvalidBinding;
        return .{ .kind = .uint8_array, .value = .{ .typed_array = .{ .kind = .uint8, .element_size = 1, .value = receiver } } };
    }
    fn encodeInto(_: *anyopaque, _: idl.Value, args: []const idl.NativeValue) idl.Error!idl.NativeValue {
        if (args.len != 2 or args[0].kind != .usv_string or args[1].kind != .uint8_array) return error.InvalidBinding;
        const allocator = std.testing.allocator;
        const fields = try allocator.alloc(idl.DictionaryField, 2);
        fields[0] = .{ .name = "read", .value = .{ .kind = .unsigned_long_long, .value = .{ .unsigned_long_long = 1 } } };
        fields[1] = .{ .name = "written", .value = .{ .kind = .unsigned_long_long, .value = .{ .unsigned_long_long = 1 } } };
        return .{ .kind = .dictionary, .value = .{ .dictionary = .{ .fields = fields, .allocator = allocator } } };
    }
};

test "generated encoder ABI uses brand before coercion, defaults, typed arrays and structured dictionary" {
    var state: State = .{};
    const host: idl.Host = .{
        .userdata = &state,
        .typeOf = State.typeOf,
        .convert = State.convert,
        .convertDefaultDescriptor = State.convertDefault,
        .isInstanceOf = State.brand,
        .isUint8Array = State.isUint8Array,
        .toJs = State.toJs,
    };
    const receiver: idl.Value = .{ .handle = &state.receiver };
    const argument: idl.Value = .{ .handle = &state.argument };
    const encoder = generated.TextEncoder.make_encode(&host, &state, std.testing.allocator, State.encode);
    try std.testing.expectError(error.TypeError, encoder.invokeMethod(.{ .handle = &state.forged }, &.{argument}));
    try std.testing.expectEqual(@as(usize, 0), state.conversions);
    _ = try encoder.invokeMethod(receiver, &.{});
    _ = try encoder.invokeMethod(receiver, &.{argument});
    try std.testing.expectEqual(@as(usize, 2), state.defaults);
    const into = generated.TextEncoder.make_encodeInto(&host, &state, std.testing.allocator, State.encodeInto);
    _ = try into.invokeMethod(receiver, &.{ argument, receiver });
    try std.testing.expect(state.returned_dictionary);
    try std.testing.expectEqual(@as(usize, 2), state.conversions);
}
