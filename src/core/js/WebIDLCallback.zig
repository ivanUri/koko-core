//! Callback-function arguments are borrowed during conversion. Promote to
//! a realm-owned Temp only once the native API is ready to own the callback.
//! Function.Temp retains the existing owner/realm release contract.
const js = @import("js.zig");

pub const Function = struct {
    value: js.Function,
    pub const webidl_callback_argument = true;

    pub fn fromValue(input: js.Value) !@This() {
        if (!input.isFunction()) return error.TypeError;
        return .{ .value = .{ .local = input.local, .handle = @ptrCast(input.handle) } };
    }

    pub fn retain(self: @This()) !js.Function.Temp {
        return self.value.temp();
    }
};

// Callback interfaces (e.g. EventListener and NodeFilter) have different
// receiver and dynamic method lookup semantics; do not use this wrapper there.
