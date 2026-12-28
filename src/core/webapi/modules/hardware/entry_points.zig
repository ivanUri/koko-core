//! The device APIs' entry points. There are no devices and no chooser UI, so
//! each answers what a browser answers on such a machine: enumeration is empty,
//! choosing a device ends without a selection, and XR sessions are unsupported.

const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const EventTarget = @import("../event/EventTarget.zig");

pub fn registerTypes() []const type {
    return &.{ USB, Serial, HID, Bluetooth, XRSystem, BluetoothUUID };
}

fn localOf(frame: *Frame) !*const js.Local {
    return frame.js.local orelse error.NotHandled;
}

fn resolveEmptyList(frame: *Frame) !js.Promise {
    const local = try localOf(frame);
    return local.resolvePromise(local.newArray(0).toValue());
}

fn reject(frame: *Frame, err: anyerror) !js.Promise {
    const local = try localOf(frame);
    return local.rejectPromise(.{ .dom_exception = .{ .err = err } });
}

/// Event handler attributes of an entry point. Its events never fire.
fn Handlers(comptime T: type) type {
    return struct {
        fn getFirst(self: *const T) ?js.Function.Global {
            return self._first_handler;
        }
        fn setFirst(self: *T, callback: ?js.Function.Global) void {
            self._first_handler = callback;
        }
        fn getSecond(self: *const T) ?js.Function.Global {
            return self._second_handler;
        }
        fn setSecond(self: *T, callback: ?js.Function.Global) void {
            self._second_handler = callback;
        }
    };
}

pub const USB = struct {
    _proto: *EventTarget,
    _first_handler: ?js.Function.Global = null,
    _second_handler: ?js.Function.Global = null,

    pub fn getDevices(_: *USB, frame: *Frame) !js.Promise {
        return resolveEmptyList(frame);
    }

    pub fn requestDevice(_: *USB, _: js.Value, frame: *Frame) !js.Promise {
        return reject(frame, error.NotFound);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(USB);
        pub const Meta = struct {
            pub const name = "USB";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const Prototype = EventTarget;
        const handlers = Handlers(USB);
        pub const onconnect = bridge.accessor(handlers.getFirst, handlers.setFirst, .{});
        pub const ondisconnect = bridge.accessor(handlers.getSecond, handlers.setSecond, .{});
        pub const getDevices = bridge.function(USB.getDevices, .{});
        pub const requestDevice = bridge.function(USB.requestDevice, .{});
    };
};

pub const Serial = struct {
    _proto: *EventTarget,
    _first_handler: ?js.Function.Global = null,
    _second_handler: ?js.Function.Global = null,

    pub fn getPorts(_: *Serial, frame: *Frame) !js.Promise {
        return resolveEmptyList(frame);
    }

    pub fn requestPort(_: *Serial, _: ?js.Value, frame: *Frame) !js.Promise {
        return reject(frame, error.NotFound);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Serial);
        pub const Meta = struct {
            pub const name = "Serial";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const Prototype = EventTarget;
        const handlers = Handlers(Serial);
        pub const onconnect = bridge.accessor(handlers.getFirst, handlers.setFirst, .{});
        pub const ondisconnect = bridge.accessor(handlers.getSecond, handlers.setSecond, .{});
        pub const getPorts = bridge.function(Serial.getPorts, .{});
        pub const requestPort = bridge.function(Serial.requestPort, .{});
    };
};

pub const HID = struct {
    _proto: *EventTarget,
    _first_handler: ?js.Function.Global = null,
    _second_handler: ?js.Function.Global = null,

    pub fn getDevices(_: *HID, frame: *Frame) !js.Promise {
        return resolveEmptyList(frame);
    }

    /// WebHID reports a dismissed chooser as an empty selection, not an error.
    pub fn requestDevice(_: *HID, _: js.Value, frame: *Frame) !js.Promise {
        return resolveEmptyList(frame);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(HID);
        pub const Meta = struct {
            pub const name = "HID";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const Prototype = EventTarget;
        const handlers = Handlers(HID);
        pub const onconnect = bridge.accessor(handlers.getFirst, handlers.setFirst, .{});
        pub const ondisconnect = bridge.accessor(handlers.getSecond, handlers.setSecond, .{});
        pub const getDevices = bridge.function(HID.getDevices, .{});
        pub const requestDevice = bridge.function(HID.requestDevice, .{});
    };
};

pub const Bluetooth = struct {
    _proto: *EventTarget,
    _first_handler: ?js.Function.Global = null,
    _second_handler: ?js.Function.Global = null,

    /// The emulated desktop has a Bluetooth adapter with nothing in range.
    pub fn getAvailability(_: *Bluetooth, frame: *Frame) !js.Promise {
        const local = try localOf(frame);
        return local.resolvePromise(true);
    }

    pub fn requestDevice(_: *Bluetooth, _: ?js.Value, frame: *Frame) !js.Promise {
        return reject(frame, error.NotFound);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Bluetooth);
        pub const Meta = struct {
            pub const name = "Bluetooth";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const Prototype = EventTarget;
        const handlers = Handlers(Bluetooth);
        pub const onavailabilitychanged = bridge.accessor(handlers.getFirst, handlers.setFirst, .{});
        pub const getAvailability = bridge.function(Bluetooth.getAvailability, .{});
        pub const requestDevice = bridge.function(Bluetooth.requestDevice, .{});
    };
};

pub const XRSystem = struct {
    _proto: *EventTarget,
    _first_handler: ?js.Function.Global = null,
    _second_handler: ?js.Function.Global = null,

    const SessionMode = enum { @"inline", @"immersive-vr", @"immersive-ar" };

    /// No XR device, and no inline sessions either: requestSession has nothing
    /// to hand out, so support is never claimed.
    pub fn isSessionSupported(_: *XRSystem, mode: []const u8, frame: *Frame) !js.Promise {
        _ = std.meta.stringToEnum(SessionMode, mode) orelse return error.TypeError;
        const local = try localOf(frame);
        return local.resolvePromise(false);
    }

    pub fn requestSession(_: *XRSystem, mode: []const u8, _: ?js.Value, frame: *Frame) !js.Promise {
        _ = std.meta.stringToEnum(SessionMode, mode) orelse return error.TypeError;
        return reject(frame, error.NotSupported);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRSystem);
        pub const Meta = struct {
            pub const name = "XRSystem";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const Prototype = EventTarget;
        const handlers = Handlers(XRSystem);
        pub const ondevicechange = bridge.accessor(handlers.getFirst, handlers.setFirst, .{});
        pub const isSessionSupported = bridge.function(XRSystem.isSessionSupported, .{});
        pub const requestSession = bridge.function(XRSystem.requestSession, .{});
    };
};

/// https://webbluetoothcg.github.io/web-bluetooth/#standardized-uuids
/// Only the commonly used assigned names are known.
pub const BluetoothUUID = struct {
    _pad: bool = false,

    const Assigned = struct { []const u8, u32 };
    const services = [_]Assigned{
        .{ "generic_access", 0x1800 },
        .{ "generic_attribute", 0x1801 },
        .{ "device_information", 0x180a },
        .{ "heart_rate", 0x180d },
        .{ "battery_service", 0x180f },
    };
    const characteristics = [_]Assigned{
        .{ "gap.device_name", 0x2a00 },
        .{ "battery_level", 0x2a19 },
        .{ "manufacturer_name_string", 0x2a29 },
        .{ "heart_rate_measurement", 0x2a37 },
        .{ "body_sensor_location", 0x2a38 },
    };
    const descriptors = [_]Assigned{
        .{ "gatt.characteristic_user_description", 0x2901 },
        .{ "gatt.client_characteristic_configuration", 0x2902 },
    };

    pub fn canonicalUUID(alias: u32, frame: *Frame) ![]const u8 {
        return std.fmt.allocPrint(frame.call_arena, "{x:0>8}-0000-1000-8000-00805f9b34fb", .{alias});
    }

    pub fn getService(name: js.Value, frame: *Frame) ![]const u8 {
        return resolve(&services, name, frame);
    }

    pub fn getCharacteristic(name: js.Value, frame: *Frame) ![]const u8 {
        return resolve(&characteristics, name, frame);
    }

    pub fn getDescriptor(name: js.Value, frame: *Frame) ![]const u8 {
        return resolve(&descriptors, name, frame);
    }

    fn resolve(table: []const Assigned, value: js.Value, frame: *Frame) ![]const u8 {
        const local = try localOf(frame);
        if (value.isNumber()) {
            return canonicalUUID(try local.jsValueToZig(u32, value), frame);
        }
        const name = try local.jsValueToZig([]const u8, value);
        if (isUuid(name)) return name;
        for (table) |entry| {
            if (std.mem.eql(u8, entry[0], name)) return canonicalUUID(entry[1], frame);
        }
        return error.TypeError;
    }

    /// A lower-case 8-4-4-4-12 UUID.
    fn isUuid(str: []const u8) bool {
        if (str.len != 36) return false;
        for (str, 0..) |c, i| {
            const dash = i == 8 or i == 13 or i == 18 or i == 23;
            if (dash != (c == '-')) return false;
            if (!dash and !std.ascii.isDigit(c) and (c < 'a' or c > 'f')) return false;
        }
        return true;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(BluetoothUUID);
        pub const Meta = struct {
            pub const name = "BluetoothUUID";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const canonicalUUID = bridge.function(BluetoothUUID.canonicalUUID, .{ .static = true });
        pub const getService = bridge.function(BluetoothUUID.getService, .{ .static = true });
        pub const getCharacteristic = bridge.function(BluetoothUUID.getCharacteristic, .{ .static = true });
        pub const getDescriptor = bridge.function(BluetoothUUID.getDescriptor, .{ .static = true });
    };
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: device APIs without devices" {
    try testing.htmlRunner("hardware/no_devices.html", .{});
}
