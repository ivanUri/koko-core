//! Interfaces of device APIs (WebUSB, Web Bluetooth, Web Serial, WebHID,
//! Web NFC, Web MIDI, WebXR, Gamepad) that only exist on objects obtained from a
//! device. There are no devices, so none is ever created: each is exposed for
//! feature detection, is not constructible, and its members reject every
//! receiver through the bridge's brand check. Entry points live in
//! entry_points.zig.

const js = @import("../../../js/js.zig");

pub fn registerTypes() []const type {
    return &.{
        BluetoothAdvertisingEvent,
        BluetoothCharacteristicProperties,
        BluetoothDataFilter,
        BluetoothDevice,
        BluetoothLEScan,
        BluetoothLEScanFilter,
        BluetoothLEScanPermissionResult,
        BluetoothManufacturerDataFilter,
        BluetoothManufacturerDataMap,
        BluetoothPermissionResult,
        BluetoothRemoteGATTCharacteristic,
        BluetoothRemoteGATTDescriptor,
        BluetoothRemoteGATTServer,
        BluetoothRemoteGATTService,
        BluetoothServiceDataFilter,
        BluetoothServiceDataMap,
        Gamepad,
        GamepadButton,
        GamepadHapticActuator,
        HIDDevice,
        MIDIAccess,
        MIDIInput,
        MIDIInputMap,
        MIDIOutput,
        MIDIOutputMap,
        MIDIPort,
        NDEFMessage,
        NDEFReader,
        NDEFReadingEvent,
        NDEFRecord,
        SerialPort,
        USBAlternateInterface,
        USBConfiguration,
        USBDevice,
        USBEndpoint,
        USBInterface,
        USBInTransferResult,
        USBIsochronousInTransferPacket,
        USBIsochronousInTransferResult,
        USBIsochronousOutTransferPacket,
        USBIsochronousOutTransferResult,
        USBOutTransferResult,
        USBPermissionResult,
        ValueEvent,
        XRAnchor,
        XRAnchorSet,
        XRBody,
        XRBodySpace,
        XRBoundedReferenceSpace,
        XRCamera,
        XRCompositionLayer,
        XRCPUDepthInformation,
        XRCubeLayer,
        XRCylinderLayer,
        XRDepthInformation,
        XREquirectLayer,
        XRFisheyeLayer,
        XRFrame,
        XRGPUBinding,
        XRGPUDepthInformation,
        XRGPUSubImage,
        XRHand,
        XRHitTestResult,
        XRHitTestSource,
        XRInputSource,
        XRInputSourceArray,
        XRJointPose,
        XRJointSpace,
        XRLayer,
        XRLightEstimate,
        XRLightProbe,
        XRMediaBinding,
        XRMesh,
        XRMeshSet,
        XRPermissionStatus,
        XRPlane,
        XRPlaneSet,
        XRPose,
        XRProjectionLayer,
        XRQuadLayer,
        XRRay,
        XRReferenceSpace,
        XRRenderState,
        XRRigidTransform,
        XRSession,
        XRSpace,
        XRSubImage,
        XRTransientInputHitTestResult,
        XRTransientInputHitTestSource,
        XRView,
        XRViewerPose,
        XRViewport,
        XRVisibilityMaskChangeEvent,
        XRWebGLBinding,
        XRWebGLDepthInformation,
        XRWebGLLayer,
        XRWebGLSubImage,
    };
}

/// Member bodies of a type that has no instances.
fn Uninstantiable(comptime T: type) type {
    return struct {
        fn get(_: *const T) ?bool {
            return null;
        }
        fn set(_: *T, _: js.Value) void {}
        fn call(_: *const T) void {}
        fn callStatic() f64 {
            return 0;
        }
    };
}

pub const BluetoothAdvertisingEvent = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(BluetoothAdvertisingEvent);
        pub const Meta = struct {
            pub const name = "BluetoothAdvertisingEvent";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(BluetoothAdvertisingEvent);
        pub const appearance = bridge.accessor(None.get, null, .{});
        pub const device = bridge.accessor(None.get, null, .{});
        pub const manufacturerData = bridge.accessor(None.get, null, .{});
        pub const name = bridge.accessor(None.get, null, .{});
        pub const rssi = bridge.accessor(None.get, null, .{});
        pub const serviceData = bridge.accessor(None.get, null, .{});
        pub const txPower = bridge.accessor(None.get, null, .{});
        pub const uuids = bridge.accessor(None.get, null, .{});
    };
};

pub const BluetoothCharacteristicProperties = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(BluetoothCharacteristicProperties);
        pub const Meta = struct {
            pub const name = "BluetoothCharacteristicProperties";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(BluetoothCharacteristicProperties);
        pub const authenticatedSignedWrites = bridge.accessor(None.get, null, .{});
        pub const broadcast = bridge.accessor(None.get, null, .{});
        pub const indicate = bridge.accessor(None.get, null, .{});
        pub const notify = bridge.accessor(None.get, null, .{});
        pub const read = bridge.accessor(None.get, null, .{});
        pub const reliableWrite = bridge.accessor(None.get, null, .{});
        pub const writableAuxiliaries = bridge.accessor(None.get, null, .{});
        pub const write = bridge.accessor(None.get, null, .{});
        pub const writeWithoutResponse = bridge.accessor(None.get, null, .{});
    };
};

pub const BluetoothDataFilter = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(BluetoothDataFilter);
        pub const Meta = struct {
            pub const name = "BluetoothDataFilter";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(BluetoothDataFilter);
        pub const dataPrefix = bridge.accessor(None.get, null, .{});
        pub const mask = bridge.accessor(None.get, null, .{});
    };
};

pub const BluetoothDevice = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(BluetoothDevice);
        pub const Meta = struct {
            pub const name = "BluetoothDevice";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(BluetoothDevice);
        pub const gatt = bridge.accessor(None.get, null, .{});
        pub const id = bridge.accessor(None.get, null, .{});
        pub const name = bridge.accessor(None.get, null, .{});
        pub const onadvertisementreceived = bridge.accessor(None.get, None.set, .{});
        pub const oncharacteristicvaluechanged = bridge.accessor(None.get, None.set, .{});
        pub const ongattserverdisconnected = bridge.accessor(None.get, None.set, .{});
        pub const onserviceadded = bridge.accessor(None.get, None.set, .{});
        pub const onservicechanged = bridge.accessor(None.get, None.set, .{});
        pub const onserviceremoved = bridge.accessor(None.get, None.set, .{});
        pub const watchingAdvertisements = bridge.accessor(None.get, null, .{});
        pub const forget = bridge.function(None.call, .{});
        pub const watchAdvertisements = bridge.function(None.call, .{});
    };
};

pub const BluetoothLEScan = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(BluetoothLEScan);
        pub const Meta = struct {
            pub const name = "BluetoothLEScan";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(BluetoothLEScan);
        pub const acceptAllAdvertisements = bridge.accessor(None.get, null, .{});
        pub const active = bridge.accessor(None.get, null, .{});
        pub const filters = bridge.accessor(None.get, null, .{});
        pub const keepRepeatedDevices = bridge.accessor(None.get, null, .{});
        pub const stop = bridge.function(None.call, .{});
    };
};

pub const BluetoothLEScanFilter = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(BluetoothLEScanFilter);
        pub const Meta = struct {
            pub const name = "BluetoothLEScanFilter";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(BluetoothLEScanFilter);
        pub const manufacturerData = bridge.accessor(None.get, null, .{});
        pub const name = bridge.accessor(None.get, null, .{});
        pub const namePrefix = bridge.accessor(None.get, null, .{});
        pub const serviceData = bridge.accessor(None.get, null, .{});
        pub const services = bridge.accessor(None.get, null, .{});
    };
};

pub const BluetoothLEScanPermissionResult = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(BluetoothLEScanPermissionResult);
        pub const Meta = struct {
            pub const name = "BluetoothLEScanPermissionResult";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(BluetoothLEScanPermissionResult);
        pub const scans = bridge.accessor(None.get, None.set, .{});
    };
};

pub const BluetoothManufacturerDataFilter = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(BluetoothManufacturerDataFilter);
        pub const Meta = struct {
            pub const name = "BluetoothManufacturerDataFilter";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(BluetoothManufacturerDataFilter);
        pub const size = bridge.accessor(None.get, null, .{});
        pub const get = bridge.function(None.call, .{});
        pub const has = bridge.function(None.call, .{});
        pub const delete = bridge.function(None.call, .{});
        pub const clear = bridge.function(None.call, .{});
        pub const entries = bridge.function(None.call, .{});
        pub const keys = bridge.function(None.call, .{});
        pub const values = bridge.function(None.call, .{});
        pub const forEach = bridge.function(None.call, .{});
    };
};

pub const BluetoothManufacturerDataMap = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(BluetoothManufacturerDataMap);
        pub const Meta = struct {
            pub const name = "BluetoothManufacturerDataMap";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(BluetoothManufacturerDataMap);
        pub const size = bridge.accessor(None.get, null, .{});
        pub const get = bridge.function(None.call, .{});
        pub const has = bridge.function(None.call, .{});
        pub const delete = bridge.function(None.call, .{});
        pub const clear = bridge.function(None.call, .{});
        pub const entries = bridge.function(None.call, .{});
        pub const keys = bridge.function(None.call, .{});
        pub const values = bridge.function(None.call, .{});
        pub const forEach = bridge.function(None.call, .{});
    };
};

pub const BluetoothPermissionResult = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(BluetoothPermissionResult);
        pub const Meta = struct {
            pub const name = "BluetoothPermissionResult";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(BluetoothPermissionResult);
        pub const devices = bridge.accessor(None.get, None.set, .{});
    };
};

pub const BluetoothRemoteGATTCharacteristic = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(BluetoothRemoteGATTCharacteristic);
        pub const Meta = struct {
            pub const name = "BluetoothRemoteGATTCharacteristic";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(BluetoothRemoteGATTCharacteristic);
        pub const oncharacteristicvaluechanged = bridge.accessor(None.get, None.set, .{});
        pub const properties = bridge.accessor(None.get, null, .{});
        pub const service = bridge.accessor(None.get, null, .{});
        pub const uuid = bridge.accessor(None.get, null, .{});
        pub const value = bridge.accessor(None.get, null, .{});
        pub const getDescriptor = bridge.function(None.call, .{});
        pub const getDescriptors = bridge.function(None.call, .{});
        pub const readValue = bridge.function(None.call, .{});
        pub const startNotifications = bridge.function(None.call, .{});
        pub const stopNotifications = bridge.function(None.call, .{});
        pub const writeValue = bridge.function(None.call, .{});
        pub const writeValueWithoutResponse = bridge.function(None.call, .{});
        pub const writeValueWithResponse = bridge.function(None.call, .{});
    };
};

pub const BluetoothRemoteGATTDescriptor = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(BluetoothRemoteGATTDescriptor);
        pub const Meta = struct {
            pub const name = "BluetoothRemoteGATTDescriptor";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(BluetoothRemoteGATTDescriptor);
        pub const characteristic = bridge.accessor(None.get, null, .{});
        pub const uuid = bridge.accessor(None.get, null, .{});
        pub const value = bridge.accessor(None.get, null, .{});
        pub const readValue = bridge.function(None.call, .{});
        pub const writeValue = bridge.function(None.call, .{});
    };
};

pub const BluetoothRemoteGATTServer = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(BluetoothRemoteGATTServer);
        pub const Meta = struct {
            pub const name = "BluetoothRemoteGATTServer";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(BluetoothRemoteGATTServer);
        pub const connected = bridge.accessor(None.get, null, .{});
        pub const device = bridge.accessor(None.get, null, .{});
        pub const connect = bridge.function(None.call, .{});
        pub const disconnect = bridge.function(None.call, .{});
        pub const getPrimaryService = bridge.function(None.call, .{});
        pub const getPrimaryServices = bridge.function(None.call, .{});
    };
};

pub const BluetoothRemoteGATTService = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(BluetoothRemoteGATTService);
        pub const Meta = struct {
            pub const name = "BluetoothRemoteGATTService";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(BluetoothRemoteGATTService);
        pub const device = bridge.accessor(None.get, null, .{});
        pub const isPrimary = bridge.accessor(None.get, null, .{});
        pub const oncharacteristicvaluechanged = bridge.accessor(None.get, None.set, .{});
        pub const onserviceadded = bridge.accessor(None.get, None.set, .{});
        pub const onservicechanged = bridge.accessor(None.get, None.set, .{});
        pub const onserviceremoved = bridge.accessor(None.get, None.set, .{});
        pub const uuid = bridge.accessor(None.get, null, .{});
        pub const getCharacteristic = bridge.function(None.call, .{});
        pub const getCharacteristics = bridge.function(None.call, .{});
        pub const getIncludedService = bridge.function(None.call, .{});
        pub const getIncludedServices = bridge.function(None.call, .{});
    };
};

pub const BluetoothServiceDataFilter = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(BluetoothServiceDataFilter);
        pub const Meta = struct {
            pub const name = "BluetoothServiceDataFilter";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(BluetoothServiceDataFilter);
        pub const size = bridge.accessor(None.get, null, .{});
        pub const get = bridge.function(None.call, .{});
        pub const has = bridge.function(None.call, .{});
        pub const delete = bridge.function(None.call, .{});
        pub const clear = bridge.function(None.call, .{});
        pub const entries = bridge.function(None.call, .{});
        pub const keys = bridge.function(None.call, .{});
        pub const values = bridge.function(None.call, .{});
        pub const forEach = bridge.function(None.call, .{});
    };
};

pub const BluetoothServiceDataMap = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(BluetoothServiceDataMap);
        pub const Meta = struct {
            pub const name = "BluetoothServiceDataMap";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(BluetoothServiceDataMap);
        pub const size = bridge.accessor(None.get, null, .{});
        pub const get = bridge.function(None.call, .{});
        pub const has = bridge.function(None.call, .{});
        pub const delete = bridge.function(None.call, .{});
        pub const clear = bridge.function(None.call, .{});
        pub const entries = bridge.function(None.call, .{});
        pub const keys = bridge.function(None.call, .{});
        pub const values = bridge.function(None.call, .{});
        pub const forEach = bridge.function(None.call, .{});
    };
};

pub const Gamepad = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Gamepad);
        pub const Meta = struct {
            pub const name = "Gamepad";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(Gamepad);
        pub const axes = bridge.accessor(None.get, null, .{});
        pub const buttons = bridge.accessor(None.get, null, .{});
        pub const connected = bridge.accessor(None.get, null, .{});
        pub const id = bridge.accessor(None.get, null, .{});
        pub const index = bridge.accessor(None.get, null, .{});
        pub const mapping = bridge.accessor(None.get, null, .{});
        pub const timestamp = bridge.accessor(None.get, null, .{});
        pub const touches = bridge.accessor(None.get, null, .{});
        pub const vibrationActuator = bridge.accessor(None.get, null, .{});
    };
};

pub const GamepadButton = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(GamepadButton);
        pub const Meta = struct {
            pub const name = "GamepadButton";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(GamepadButton);
        pub const pressed = bridge.accessor(None.get, null, .{});
        pub const touched = bridge.accessor(None.get, null, .{});
        pub const value = bridge.accessor(None.get, null, .{});
    };
};

pub const GamepadHapticActuator = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(GamepadHapticActuator);
        pub const Meta = struct {
            pub const name = "GamepadHapticActuator";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(GamepadHapticActuator);
        pub const effects = bridge.accessor(None.get, null, .{});
        pub const playEffect = bridge.function(None.call, .{});
        pub const reset = bridge.function(None.call, .{});
    };
};

pub const HIDDevice = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(HIDDevice);
        pub const Meta = struct {
            pub const name = "HIDDevice";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(HIDDevice);
        pub const collections = bridge.accessor(None.get, null, .{});
        pub const oninputreport = bridge.accessor(None.get, None.set, .{});
        pub const opened = bridge.accessor(None.get, null, .{});
        pub const productId = bridge.accessor(None.get, null, .{});
        pub const productName = bridge.accessor(None.get, null, .{});
        pub const vendorId = bridge.accessor(None.get, null, .{});
        pub const close = bridge.function(None.call, .{});
        pub const forget = bridge.function(None.call, .{});
        pub const open = bridge.function(None.call, .{});
        pub const receiveFeatureReport = bridge.function(None.call, .{});
        pub const sendFeatureReport = bridge.function(None.call, .{});
        pub const sendReport = bridge.function(None.call, .{});
    };
};

pub const MIDIAccess = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(MIDIAccess);
        pub const Meta = struct {
            pub const name = "MIDIAccess";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(MIDIAccess);
        pub const inputs = bridge.accessor(None.get, null, .{});
        pub const onstatechange = bridge.accessor(None.get, None.set, .{});
        pub const outputs = bridge.accessor(None.get, null, .{});
        pub const sysexEnabled = bridge.accessor(None.get, null, .{});
    };
};

pub const MIDIInput = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(MIDIInput);
        pub const Meta = struct {
            pub const name = "MIDIInput";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(MIDIInput);
        pub const onmidimessage = bridge.accessor(None.get, None.set, .{});
    };
};

pub const MIDIInputMap = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(MIDIInputMap);
        pub const Meta = struct {
            pub const name = "MIDIInputMap";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(MIDIInputMap);
        pub const size = bridge.accessor(None.get, null, .{});
        pub const get = bridge.function(None.call, .{});
        pub const has = bridge.function(None.call, .{});
        pub const delete = bridge.function(None.call, .{});
        pub const clear = bridge.function(None.call, .{});
        pub const entries = bridge.function(None.call, .{});
        pub const keys = bridge.function(None.call, .{});
        pub const values = bridge.function(None.call, .{});
        pub const forEach = bridge.function(None.call, .{});
    };
};

pub const MIDIOutput = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(MIDIOutput);
        pub const Meta = struct {
            pub const name = "MIDIOutput";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(MIDIOutput);
        pub const clear = bridge.function(None.call, .{});
        pub const send = bridge.function(None.call, .{});
    };
};

pub const MIDIOutputMap = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(MIDIOutputMap);
        pub const Meta = struct {
            pub const name = "MIDIOutputMap";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(MIDIOutputMap);
        pub const size = bridge.accessor(None.get, null, .{});
        pub const get = bridge.function(None.call, .{});
        pub const has = bridge.function(None.call, .{});
        pub const delete = bridge.function(None.call, .{});
        pub const clear = bridge.function(None.call, .{});
        pub const entries = bridge.function(None.call, .{});
        pub const keys = bridge.function(None.call, .{});
        pub const values = bridge.function(None.call, .{});
        pub const forEach = bridge.function(None.call, .{});
    };
};

pub const MIDIPort = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(MIDIPort);
        pub const Meta = struct {
            pub const name = "MIDIPort";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(MIDIPort);
        pub const connection = bridge.accessor(None.get, null, .{});
        pub const id = bridge.accessor(None.get, null, .{});
        pub const manufacturer = bridge.accessor(None.get, null, .{});
        pub const name = bridge.accessor(None.get, null, .{});
        pub const onstatechange = bridge.accessor(None.get, None.set, .{});
        pub const state = bridge.accessor(None.get, null, .{});
        pub const @"type" = bridge.accessor(None.get, null, .{});
        pub const version = bridge.accessor(None.get, null, .{});
        pub const close = bridge.function(None.call, .{});
        pub const open = bridge.function(None.call, .{});
    };
};

pub const NDEFMessage = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(NDEFMessage);
        pub const Meta = struct {
            pub const name = "NDEFMessage";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(NDEFMessage);
        pub const records = bridge.accessor(None.get, null, .{});
    };
};

pub const NDEFReader = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(NDEFReader);
        pub const Meta = struct {
            pub const name = "NDEFReader";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(NDEFReader);
        pub const onreading = bridge.accessor(None.get, None.set, .{});
        pub const onreadingerror = bridge.accessor(None.get, None.set, .{});
        pub const makeReadOnly = bridge.function(None.call, .{});
        pub const scan = bridge.function(None.call, .{});
        pub const write = bridge.function(None.call, .{});
    };
};

pub const NDEFReadingEvent = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(NDEFReadingEvent);
        pub const Meta = struct {
            pub const name = "NDEFReadingEvent";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(NDEFReadingEvent);
        pub const message = bridge.accessor(None.get, null, .{});
        pub const serialNumber = bridge.accessor(None.get, null, .{});
    };
};

pub const NDEFRecord = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(NDEFRecord);
        pub const Meta = struct {
            pub const name = "NDEFRecord";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(NDEFRecord);
        pub const data = bridge.accessor(None.get, null, .{});
        pub const encoding = bridge.accessor(None.get, null, .{});
        pub const id = bridge.accessor(None.get, null, .{});
        pub const lang = bridge.accessor(None.get, null, .{});
        pub const mediaType = bridge.accessor(None.get, null, .{});
        pub const recordType = bridge.accessor(None.get, null, .{});
        pub const toRecords = bridge.function(None.call, .{});
    };
};

pub const SerialPort = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(SerialPort);
        pub const Meta = struct {
            pub const name = "SerialPort";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(SerialPort);
        pub const connected = bridge.accessor(None.get, null, .{});
        pub const onconnect = bridge.accessor(None.get, None.set, .{});
        pub const ondisconnect = bridge.accessor(None.get, None.set, .{});
        pub const readable = bridge.accessor(None.get, null, .{});
        pub const writable = bridge.accessor(None.get, null, .{});
        pub const close = bridge.function(None.call, .{});
        pub const forget = bridge.function(None.call, .{});
        pub const getInfo = bridge.function(None.call, .{});
        pub const getSignals = bridge.function(None.call, .{});
        pub const open = bridge.function(None.call, .{});
        pub const setSignals = bridge.function(None.call, .{});
    };
};

pub const USBAlternateInterface = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(USBAlternateInterface);
        pub const Meta = struct {
            pub const name = "USBAlternateInterface";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(USBAlternateInterface);
        pub const alternateSetting = bridge.accessor(None.get, null, .{});
        pub const endpoints = bridge.accessor(None.get, null, .{});
        pub const interfaceClass = bridge.accessor(None.get, null, .{});
        pub const interfaceName = bridge.accessor(None.get, null, .{});
        pub const interfaceProtocol = bridge.accessor(None.get, null, .{});
        pub const interfaceSubclass = bridge.accessor(None.get, null, .{});
    };
};

pub const USBConfiguration = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(USBConfiguration);
        pub const Meta = struct {
            pub const name = "USBConfiguration";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(USBConfiguration);
        pub const configurationName = bridge.accessor(None.get, null, .{});
        pub const configurationValue = bridge.accessor(None.get, null, .{});
        pub const interfaces = bridge.accessor(None.get, null, .{});
    };
};

pub const USBDevice = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(USBDevice);
        pub const Meta = struct {
            pub const name = "USBDevice";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(USBDevice);
        pub const configuration = bridge.accessor(None.get, null, .{});
        pub const configurations = bridge.accessor(None.get, null, .{});
        pub const deviceClass = bridge.accessor(None.get, null, .{});
        pub const deviceProtocol = bridge.accessor(None.get, null, .{});
        pub const deviceSubclass = bridge.accessor(None.get, null, .{});
        pub const deviceVersionMajor = bridge.accessor(None.get, null, .{});
        pub const deviceVersionMinor = bridge.accessor(None.get, null, .{});
        pub const deviceVersionSubminor = bridge.accessor(None.get, null, .{});
        pub const manufacturerName = bridge.accessor(None.get, null, .{});
        pub const opened = bridge.accessor(None.get, null, .{});
        pub const productId = bridge.accessor(None.get, null, .{});
        pub const productName = bridge.accessor(None.get, null, .{});
        pub const serialNumber = bridge.accessor(None.get, null, .{});
        pub const usbVersionMajor = bridge.accessor(None.get, null, .{});
        pub const usbVersionMinor = bridge.accessor(None.get, null, .{});
        pub const usbVersionSubminor = bridge.accessor(None.get, null, .{});
        pub const vendorId = bridge.accessor(None.get, null, .{});
        pub const claimInterface = bridge.function(None.call, .{});
        pub const clearHalt = bridge.function(None.call, .{});
        pub const close = bridge.function(None.call, .{});
        pub const controlTransferIn = bridge.function(None.call, .{});
        pub const controlTransferOut = bridge.function(None.call, .{});
        pub const forget = bridge.function(None.call, .{});
        pub const isochronousTransferIn = bridge.function(None.call, .{});
        pub const isochronousTransferOut = bridge.function(None.call, .{});
        pub const open = bridge.function(None.call, .{});
        pub const releaseInterface = bridge.function(None.call, .{});
        pub const reset = bridge.function(None.call, .{});
        pub const selectAlternateInterface = bridge.function(None.call, .{});
        pub const selectConfiguration = bridge.function(None.call, .{});
        pub const transferIn = bridge.function(None.call, .{});
        pub const transferOut = bridge.function(None.call, .{});
    };
};

pub const USBEndpoint = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(USBEndpoint);
        pub const Meta = struct {
            pub const name = "USBEndpoint";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(USBEndpoint);
        pub const direction = bridge.accessor(None.get, null, .{});
        pub const endpointNumber = bridge.accessor(None.get, null, .{});
        pub const packetSize = bridge.accessor(None.get, null, .{});
        pub const @"type" = bridge.accessor(None.get, null, .{});
    };
};

pub const USBInterface = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(USBInterface);
        pub const Meta = struct {
            pub const name = "USBInterface";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(USBInterface);
        pub const alternate = bridge.accessor(None.get, null, .{});
        pub const alternates = bridge.accessor(None.get, null, .{});
        pub const claimed = bridge.accessor(None.get, null, .{});
        pub const interfaceNumber = bridge.accessor(None.get, null, .{});
    };
};

pub const USBInTransferResult = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(USBInTransferResult);
        pub const Meta = struct {
            pub const name = "USBInTransferResult";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(USBInTransferResult);
        pub const data = bridge.accessor(None.get, null, .{});
        pub const status = bridge.accessor(None.get, null, .{});
    };
};

pub const USBIsochronousInTransferPacket = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(USBIsochronousInTransferPacket);
        pub const Meta = struct {
            pub const name = "USBIsochronousInTransferPacket";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(USBIsochronousInTransferPacket);
        pub const data = bridge.accessor(None.get, null, .{});
        pub const status = bridge.accessor(None.get, null, .{});
    };
};

pub const USBIsochronousInTransferResult = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(USBIsochronousInTransferResult);
        pub const Meta = struct {
            pub const name = "USBIsochronousInTransferResult";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(USBIsochronousInTransferResult);
        pub const data = bridge.accessor(None.get, null, .{});
        pub const packets = bridge.accessor(None.get, null, .{});
    };
};

pub const USBIsochronousOutTransferPacket = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(USBIsochronousOutTransferPacket);
        pub const Meta = struct {
            pub const name = "USBIsochronousOutTransferPacket";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(USBIsochronousOutTransferPacket);
        pub const bytesWritten = bridge.accessor(None.get, null, .{});
        pub const status = bridge.accessor(None.get, null, .{});
    };
};

pub const USBIsochronousOutTransferResult = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(USBIsochronousOutTransferResult);
        pub const Meta = struct {
            pub const name = "USBIsochronousOutTransferResult";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(USBIsochronousOutTransferResult);
        pub const packets = bridge.accessor(None.get, null, .{});
    };
};

pub const USBOutTransferResult = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(USBOutTransferResult);
        pub const Meta = struct {
            pub const name = "USBOutTransferResult";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(USBOutTransferResult);
        pub const bytesWritten = bridge.accessor(None.get, null, .{});
        pub const status = bridge.accessor(None.get, null, .{});
    };
};

pub const USBPermissionResult = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(USBPermissionResult);
        pub const Meta = struct {
            pub const name = "USBPermissionResult";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(USBPermissionResult);
        pub const devices = bridge.accessor(None.get, None.set, .{});
    };
};

pub const ValueEvent = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(ValueEvent);
        pub const Meta = struct {
            pub const name = "ValueEvent";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(ValueEvent);
        pub const value = bridge.accessor(None.get, null, .{});
    };
};

pub const XRAnchor = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRAnchor);
        pub const Meta = struct {
            pub const name = "XRAnchor";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRAnchor);
        pub const anchorSpace = bridge.accessor(None.get, null, .{});
        pub const delete = bridge.function(None.call, .{});
        pub const requestPersistentHandle = bridge.function(None.call, .{});
    };
};

pub const XRAnchorSet = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRAnchorSet);
        pub const Meta = struct {
            pub const name = "XRAnchorSet";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRAnchorSet);
        pub const size = bridge.accessor(None.get, null, .{});
        pub const add = bridge.function(None.call, .{});
        pub const has = bridge.function(None.call, .{});
        pub const delete = bridge.function(None.call, .{});
        pub const clear = bridge.function(None.call, .{});
        pub const entries = bridge.function(None.call, .{});
        pub const keys = bridge.function(None.call, .{});
        pub const values = bridge.function(None.call, .{});
        pub const forEach = bridge.function(None.call, .{});
    };
};

pub const XRBody = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRBody);
        pub const Meta = struct {
            pub const name = "XRBody";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRBody);
        pub const size = bridge.accessor(None.get, null, .{});
        pub const get = bridge.function(None.call, .{});
    };
};

pub const XRBodySpace = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRBodySpace);
        pub const Meta = struct {
            pub const name = "XRBodySpace";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRBodySpace);
        pub const jointName = bridge.accessor(None.get, null, .{});
    };
};

pub const XRBoundedReferenceSpace = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRBoundedReferenceSpace);
        pub const Meta = struct {
            pub const name = "XRBoundedReferenceSpace";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRBoundedReferenceSpace);
        pub const boundsGeometry = bridge.accessor(None.get, null, .{});
    };
};

pub const XRCamera = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRCamera);
        pub const Meta = struct {
            pub const name = "XRCamera";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRCamera);
        pub const height = bridge.accessor(None.get, null, .{});
        pub const width = bridge.accessor(None.get, null, .{});
    };
};

pub const XRCompositionLayer = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRCompositionLayer);
        pub const Meta = struct {
            pub const name = "XRCompositionLayer";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRCompositionLayer);
        pub const blendTextureSourceAlpha = bridge.accessor(None.get, None.set, .{});
        pub const forceMonoPresentation = bridge.accessor(None.get, None.set, .{});
        pub const layout = bridge.accessor(None.get, null, .{});
        pub const mipLevels = bridge.accessor(None.get, null, .{});
        pub const needsRedraw = bridge.accessor(None.get, null, .{});
        pub const opacity = bridge.accessor(None.get, None.set, .{});
        pub const quality = bridge.accessor(None.get, None.set, .{});
        pub const destroy = bridge.function(None.call, .{});
    };
};

pub const XRCPUDepthInformation = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRCPUDepthInformation);
        pub const Meta = struct {
            pub const name = "XRCPUDepthInformation";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRCPUDepthInformation);
        pub const data = bridge.accessor(None.get, null, .{});
        pub const getDepthInMeters = bridge.function(None.call, .{});
    };
};

pub const XRCubeLayer = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRCubeLayer);
        pub const Meta = struct {
            pub const name = "XRCubeLayer";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRCubeLayer);
        pub const onredraw = bridge.accessor(None.get, None.set, .{});
        pub const orientation = bridge.accessor(None.get, None.set, .{});
        pub const space = bridge.accessor(None.get, None.set, .{});
    };
};

pub const XRCylinderLayer = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRCylinderLayer);
        pub const Meta = struct {
            pub const name = "XRCylinderLayer";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRCylinderLayer);
        pub const aspectRatio = bridge.accessor(None.get, None.set, .{});
        pub const centralAngle = bridge.accessor(None.get, None.set, .{});
        pub const onredraw = bridge.accessor(None.get, None.set, .{});
        pub const radius = bridge.accessor(None.get, None.set, .{});
        pub const space = bridge.accessor(None.get, None.set, .{});
        pub const transform = bridge.accessor(None.get, None.set, .{});
    };
};

pub const XRDepthInformation = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRDepthInformation);
        pub const Meta = struct {
            pub const name = "XRDepthInformation";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRDepthInformation);
        pub const height = bridge.accessor(None.get, null, .{});
        pub const normDepthBufferFromNormView = bridge.accessor(None.get, null, .{});
        pub const projectionMatrix = bridge.accessor(None.get, null, .{});
        pub const rawValueToMeters = bridge.accessor(None.get, null, .{});
        pub const transform = bridge.accessor(None.get, null, .{});
        pub const width = bridge.accessor(None.get, null, .{});
    };
};

pub const XREquirectLayer = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XREquirectLayer);
        pub const Meta = struct {
            pub const name = "XREquirectLayer";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XREquirectLayer);
        pub const centralHorizontalAngle = bridge.accessor(None.get, None.set, .{});
        pub const lowerVerticalAngle = bridge.accessor(None.get, None.set, .{});
        pub const onredraw = bridge.accessor(None.get, None.set, .{});
        pub const radius = bridge.accessor(None.get, None.set, .{});
        pub const space = bridge.accessor(None.get, None.set, .{});
        pub const transform = bridge.accessor(None.get, None.set, .{});
        pub const upperVerticalAngle = bridge.accessor(None.get, None.set, .{});
    };
};

pub const XRFisheyeLayer = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRFisheyeLayer);
        pub const Meta = struct {
            pub const name = "XRFisheyeLayer";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRFisheyeLayer);
        pub const space = bridge.accessor(None.get, None.set, .{});
        pub const transform = bridge.accessor(None.get, None.set, .{});
        pub const visibleFieldOfView = bridge.accessor(None.get, None.set, .{});
    };
};

pub const XRFrame = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRFrame);
        pub const Meta = struct {
            pub const name = "XRFrame";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRFrame);
        pub const body = bridge.accessor(None.get, null, .{});
        pub const detectedMeshes = bridge.accessor(None.get, null, .{});
        pub const detectedPlanes = bridge.accessor(None.get, null, .{});
        pub const predictedDisplayTime = bridge.accessor(None.get, null, .{});
        pub const session = bridge.accessor(None.get, null, .{});
        pub const trackedAnchors = bridge.accessor(None.get, null, .{});
        pub const createAnchor = bridge.function(None.call, .{});
        pub const fillJointRadii = bridge.function(None.call, .{});
        pub const fillPoses = bridge.function(None.call, .{});
        pub const getDepthInformation = bridge.function(None.call, .{});
        pub const getHitTestResults = bridge.function(None.call, .{});
        pub const getHitTestResultsForTransientInput = bridge.function(None.call, .{});
        pub const getJointPose = bridge.function(None.call, .{});
        pub const getLightEstimate = bridge.function(None.call, .{});
        pub const getPose = bridge.function(None.call, .{});
        pub const getViewerPose = bridge.function(None.call, .{});
    };
};

pub const XRGPUBinding = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRGPUBinding);
        pub const Meta = struct {
            pub const name = "XRGPUBinding";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRGPUBinding);
        pub const nativeProjectionScaleFactor = bridge.accessor(None.get, null, .{});
        pub const usesDepthValues = bridge.accessor(None.get, null, .{});
        pub const createCubeLayer = bridge.function(None.call, .{});
        pub const createCylinderLayer = bridge.function(None.call, .{});
        pub const createEquirectLayer = bridge.function(None.call, .{});
        pub const createProjectionLayer = bridge.function(None.call, .{});
        pub const createQuadLayer = bridge.function(None.call, .{});
        pub const getDepthInformation = bridge.function(None.call, .{});
        pub const getPreferredColorFormat = bridge.function(None.call, .{});
        pub const getSubImage = bridge.function(None.call, .{});
        pub const getViewSubImage = bridge.function(None.call, .{});
    };
};

pub const XRGPUDepthInformation = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRGPUDepthInformation);
        pub const Meta = struct {
            pub const name = "XRGPUDepthInformation";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRGPUDepthInformation);
        pub const texture = bridge.accessor(None.get, null, .{});
        pub const getViewDescriptor = bridge.function(None.call, .{});
    };
};

pub const XRGPUSubImage = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRGPUSubImage);
        pub const Meta = struct {
            pub const name = "XRGPUSubImage";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRGPUSubImage);
        pub const colorTexture = bridge.accessor(None.get, null, .{});
        pub const depthStencilTexture = bridge.accessor(None.get, null, .{});
        pub const motionVectorTexture = bridge.accessor(None.get, null, .{});
        pub const getViewDescriptor = bridge.function(None.call, .{});
    };
};

pub const XRHand = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRHand);
        pub const Meta = struct {
            pub const name = "XRHand";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRHand);
        pub const size = bridge.accessor(None.get, null, .{});
        pub const get = bridge.function(None.call, .{});
    };
};

pub const XRHitTestResult = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRHitTestResult);
        pub const Meta = struct {
            pub const name = "XRHitTestResult";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRHitTestResult);
        pub const createAnchor = bridge.function(None.call, .{});
        pub const getPose = bridge.function(None.call, .{});
    };
};

pub const XRHitTestSource = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRHitTestSource);
        pub const Meta = struct {
            pub const name = "XRHitTestSource";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRHitTestSource);
        pub const cancel = bridge.function(None.call, .{});
    };
};

pub const XRInputSource = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRInputSource);
        pub const Meta = struct {
            pub const name = "XRInputSource";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRInputSource);
        pub const gamepad = bridge.accessor(None.get, null, .{});
        pub const gripSpace = bridge.accessor(None.get, null, .{});
        pub const hand = bridge.accessor(None.get, null, .{});
        pub const handedness = bridge.accessor(None.get, null, .{});
        pub const profiles = bridge.accessor(None.get, null, .{});
        pub const skipRendering = bridge.accessor(None.get, null, .{});
        pub const targetRayMode = bridge.accessor(None.get, null, .{});
        pub const targetRaySpace = bridge.accessor(None.get, null, .{});
    };
};

pub const XRInputSourceArray = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRInputSourceArray);
        pub const Meta = struct {
            pub const name = "XRInputSourceArray";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRInputSourceArray);
        pub const length = bridge.accessor(None.get, null, .{});
    };
};

pub const XRJointPose = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRJointPose);
        pub const Meta = struct {
            pub const name = "XRJointPose";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRJointPose);
        pub const radius = bridge.accessor(None.get, null, .{});
    };
};

pub const XRJointSpace = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRJointSpace);
        pub const Meta = struct {
            pub const name = "XRJointSpace";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRJointSpace);
        pub const jointName = bridge.accessor(None.get, null, .{});
    };
};

pub const XRLayer = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRLayer);
        pub const Meta = struct {
            pub const name = "XRLayer";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const XRLightEstimate = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRLightEstimate);
        pub const Meta = struct {
            pub const name = "XRLightEstimate";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRLightEstimate);
        pub const primaryLightDirection = bridge.accessor(None.get, null, .{});
        pub const primaryLightIntensity = bridge.accessor(None.get, null, .{});
        pub const sphericalHarmonicsCoefficients = bridge.accessor(None.get, null, .{});
    };
};

pub const XRLightProbe = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRLightProbe);
        pub const Meta = struct {
            pub const name = "XRLightProbe";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRLightProbe);
        pub const onreflectionchange = bridge.accessor(None.get, None.set, .{});
        pub const probeSpace = bridge.accessor(None.get, null, .{});
    };
};

pub const XRMediaBinding = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRMediaBinding);
        pub const Meta = struct {
            pub const name = "XRMediaBinding";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRMediaBinding);
        pub const createCylinderLayer = bridge.function(None.call, .{});
        pub const createEquirectLayer = bridge.function(None.call, .{});
        pub const createFisheyeLayer = bridge.function(None.call, .{});
        pub const createQuadLayer = bridge.function(None.call, .{});
    };
};

pub const XRMesh = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRMesh);
        pub const Meta = struct {
            pub const name = "XRMesh";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRMesh);
        pub const indices = bridge.accessor(None.get, null, .{});
        pub const lastChangedTime = bridge.accessor(None.get, null, .{});
        pub const meshSpace = bridge.accessor(None.get, null, .{});
        pub const semanticLabel = bridge.accessor(None.get, null, .{});
        pub const vertices = bridge.accessor(None.get, null, .{});
    };
};

pub const XRMeshSet = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRMeshSet);
        pub const Meta = struct {
            pub const name = "XRMeshSet";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRMeshSet);
        pub const size = bridge.accessor(None.get, null, .{});
        pub const add = bridge.function(None.call, .{});
        pub const has = bridge.function(None.call, .{});
        pub const delete = bridge.function(None.call, .{});
        pub const clear = bridge.function(None.call, .{});
        pub const entries = bridge.function(None.call, .{});
        pub const keys = bridge.function(None.call, .{});
        pub const values = bridge.function(None.call, .{});
        pub const forEach = bridge.function(None.call, .{});
    };
};

pub const XRPermissionStatus = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRPermissionStatus);
        pub const Meta = struct {
            pub const name = "XRPermissionStatus";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRPermissionStatus);
        pub const granted = bridge.accessor(None.get, None.set, .{});
    };
};

pub const XRPlane = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRPlane);
        pub const Meta = struct {
            pub const name = "XRPlane";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRPlane);
        pub const lastChangedTime = bridge.accessor(None.get, null, .{});
        pub const orientation = bridge.accessor(None.get, null, .{});
        pub const planeSpace = bridge.accessor(None.get, null, .{});
        pub const polygon = bridge.accessor(None.get, null, .{});
        pub const semanticLabel = bridge.accessor(None.get, null, .{});
    };
};

pub const XRPlaneSet = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRPlaneSet);
        pub const Meta = struct {
            pub const name = "XRPlaneSet";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRPlaneSet);
        pub const size = bridge.accessor(None.get, null, .{});
        pub const add = bridge.function(None.call, .{});
        pub const has = bridge.function(None.call, .{});
        pub const delete = bridge.function(None.call, .{});
        pub const clear = bridge.function(None.call, .{});
        pub const entries = bridge.function(None.call, .{});
        pub const keys = bridge.function(None.call, .{});
        pub const values = bridge.function(None.call, .{});
        pub const forEach = bridge.function(None.call, .{});
    };
};

pub const XRPose = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRPose);
        pub const Meta = struct {
            pub const name = "XRPose";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRPose);
        pub const angularVelocity = bridge.accessor(None.get, null, .{});
        pub const emulatedPosition = bridge.accessor(None.get, null, .{});
        pub const linearVelocity = bridge.accessor(None.get, null, .{});
        pub const transform = bridge.accessor(None.get, null, .{});
    };
};

pub const XRProjectionLayer = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRProjectionLayer);
        pub const Meta = struct {
            pub const name = "XRProjectionLayer";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRProjectionLayer);
        pub const deltaPose = bridge.accessor(None.get, None.set, .{});
        pub const fixedFoveation = bridge.accessor(None.get, None.set, .{});
        pub const ignoreDepthValues = bridge.accessor(None.get, null, .{});
        pub const textureArrayLength = bridge.accessor(None.get, null, .{});
        pub const textureHeight = bridge.accessor(None.get, null, .{});
        pub const textureWidth = bridge.accessor(None.get, null, .{});
    };
};

pub const XRQuadLayer = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRQuadLayer);
        pub const Meta = struct {
            pub const name = "XRQuadLayer";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRQuadLayer);
        pub const height = bridge.accessor(None.get, None.set, .{});
        pub const onredraw = bridge.accessor(None.get, None.set, .{});
        pub const space = bridge.accessor(None.get, None.set, .{});
        pub const transform = bridge.accessor(None.get, None.set, .{});
        pub const width = bridge.accessor(None.get, None.set, .{});
    };
};

pub const XRRay = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRRay);
        pub const Meta = struct {
            pub const name = "XRRay";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRRay);
        pub const direction = bridge.accessor(None.get, null, .{});
        pub const matrix = bridge.accessor(None.get, null, .{});
        pub const origin = bridge.accessor(None.get, null, .{});
    };
};

pub const XRReferenceSpace = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRReferenceSpace);
        pub const Meta = struct {
            pub const name = "XRReferenceSpace";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRReferenceSpace);
        pub const onreset = bridge.accessor(None.get, None.set, .{});
        pub const getOffsetReferenceSpace = bridge.function(None.call, .{});
    };
};

pub const XRRenderState = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRRenderState);
        pub const Meta = struct {
            pub const name = "XRRenderState";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRRenderState);
        pub const baseLayer = bridge.accessor(None.get, null, .{});
        pub const depthFar = bridge.accessor(None.get, null, .{});
        pub const depthNear = bridge.accessor(None.get, null, .{});
        pub const inlineVerticalFieldOfView = bridge.accessor(None.get, null, .{});
        pub const layers = bridge.accessor(None.get, null, .{});
        pub const passthroughFullyObscured = bridge.accessor(None.get, null, .{});
    };
};

pub const XRRigidTransform = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRRigidTransform);
        pub const Meta = struct {
            pub const name = "XRRigidTransform";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRRigidTransform);
        pub const inverse = bridge.accessor(None.get, null, .{});
        pub const matrix = bridge.accessor(None.get, null, .{});
        pub const orientation = bridge.accessor(None.get, null, .{});
        pub const position = bridge.accessor(None.get, null, .{});
    };
};

pub const XRSession = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRSession);
        pub const Meta = struct {
            pub const name = "XRSession";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRSession);
        pub const depthActive = bridge.accessor(None.get, null, .{});
        pub const depthDataFormat = bridge.accessor(None.get, null, .{});
        pub const depthType = bridge.accessor(None.get, null, .{});
        pub const depthUsage = bridge.accessor(None.get, null, .{});
        pub const domOverlayState = bridge.accessor(None.get, null, .{});
        pub const enabledFeatures = bridge.accessor(None.get, null, .{});
        pub const environmentBlendMode = bridge.accessor(None.get, null, .{});
        pub const frameRate = bridge.accessor(None.get, null, .{});
        pub const inputSources = bridge.accessor(None.get, null, .{});
        pub const interactionMode = bridge.accessor(None.get, null, .{});
        pub const isSystemKeyboardSupported = bridge.accessor(None.get, null, .{});
        pub const maxRenderLayers = bridge.accessor(None.get, null, .{});
        pub const onend = bridge.accessor(None.get, None.set, .{});
        pub const onframeratechange = bridge.accessor(None.get, None.set, .{});
        pub const oninputsourceschange = bridge.accessor(None.get, None.set, .{});
        pub const onselect = bridge.accessor(None.get, None.set, .{});
        pub const onselectend = bridge.accessor(None.get, None.set, .{});
        pub const onselectstart = bridge.accessor(None.get, None.set, .{});
        pub const onsqueeze = bridge.accessor(None.get, None.set, .{});
        pub const onsqueezeend = bridge.accessor(None.get, None.set, .{});
        pub const onsqueezestart = bridge.accessor(None.get, None.set, .{});
        pub const onvisibilitychange = bridge.accessor(None.get, None.set, .{});
        pub const persistentAnchors = bridge.accessor(None.get, null, .{});
        pub const preferredReflectionFormat = bridge.accessor(None.get, null, .{});
        pub const renderState = bridge.accessor(None.get, null, .{});
        pub const supportedFrameRates = bridge.accessor(None.get, null, .{});
        pub const trackedSources = bridge.accessor(None.get, null, .{});
        pub const visibilityState = bridge.accessor(None.get, null, .{});
        pub const cancelAnimationFrame = bridge.function(None.call, .{});
        pub const deletePersistentAnchor = bridge.function(None.call, .{});
        pub const end = bridge.function(None.call, .{});
        pub const initiateRoomCapture = bridge.function(None.call, .{});
        pub const pauseDepthSensing = bridge.function(None.call, .{});
        pub const requestAnimationFrame = bridge.function(None.call, .{});
        pub const requestHitTestSource = bridge.function(None.call, .{});
        pub const requestHitTestSourceForTransientInput = bridge.function(None.call, .{});
        pub const requestLightProbe = bridge.function(None.call, .{});
        pub const requestReferenceSpace = bridge.function(None.call, .{});
        pub const restorePersistentAnchor = bridge.function(None.call, .{});
        pub const resumeDepthSensing = bridge.function(None.call, .{});
        pub const updateRenderState = bridge.function(None.call, .{});
        pub const updateTargetFrameRate = bridge.function(None.call, .{});
    };
};

pub const XRSpace = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRSpace);
        pub const Meta = struct {
            pub const name = "XRSpace";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const XRSubImage = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRSubImage);
        pub const Meta = struct {
            pub const name = "XRSubImage";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRSubImage);
        pub const viewport = bridge.accessor(None.get, null, .{});
    };
};

pub const XRTransientInputHitTestResult = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRTransientInputHitTestResult);
        pub const Meta = struct {
            pub const name = "XRTransientInputHitTestResult";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRTransientInputHitTestResult);
        pub const inputSource = bridge.accessor(None.get, null, .{});
        pub const results = bridge.accessor(None.get, null, .{});
    };
};

pub const XRTransientInputHitTestSource = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRTransientInputHitTestSource);
        pub const Meta = struct {
            pub const name = "XRTransientInputHitTestSource";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRTransientInputHitTestSource);
        pub const cancel = bridge.function(None.call, .{});
    };
};

pub const XRView = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRView);
        pub const Meta = struct {
            pub const name = "XRView";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRView);
        pub const camera = bridge.accessor(None.get, null, .{});
        pub const eye = bridge.accessor(None.get, null, .{});
        pub const index = bridge.accessor(None.get, null, .{});
        pub const isFirstPersonObserver = bridge.accessor(None.get, null, .{});
        pub const projectionMatrix = bridge.accessor(None.get, null, .{});
        pub const recommendedViewportScale = bridge.accessor(None.get, null, .{});
        pub const transform = bridge.accessor(None.get, null, .{});
        pub const requestViewportScale = bridge.function(None.call, .{});
    };
};

pub const XRViewerPose = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRViewerPose);
        pub const Meta = struct {
            pub const name = "XRViewerPose";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRViewerPose);
        pub const views = bridge.accessor(None.get, null, .{});
    };
};

pub const XRViewport = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRViewport);
        pub const Meta = struct {
            pub const name = "XRViewport";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRViewport);
        pub const height = bridge.accessor(None.get, null, .{});
        pub const width = bridge.accessor(None.get, null, .{});
        pub const x = bridge.accessor(None.get, null, .{});
        pub const y = bridge.accessor(None.get, null, .{});
    };
};

pub const XRVisibilityMaskChangeEvent = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRVisibilityMaskChangeEvent);
        pub const Meta = struct {
            pub const name = "XRVisibilityMaskChangeEvent";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRVisibilityMaskChangeEvent);
        pub const eye = bridge.accessor(None.get, null, .{});
        pub const index = bridge.accessor(None.get, null, .{});
        pub const indices = bridge.accessor(None.get, null, .{});
        pub const session = bridge.accessor(None.get, null, .{});
        pub const vertices = bridge.accessor(None.get, null, .{});
    };
};

pub const XRWebGLBinding = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRWebGLBinding);
        pub const Meta = struct {
            pub const name = "XRWebGLBinding";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRWebGLBinding);
        pub const nativeProjectionScaleFactor = bridge.accessor(None.get, null, .{});
        pub const usesDepthValues = bridge.accessor(None.get, null, .{});
        pub const createCubeLayer = bridge.function(None.call, .{});
        pub const createCylinderLayer = bridge.function(None.call, .{});
        pub const createEquirectLayer = bridge.function(None.call, .{});
        pub const createProjectionLayer = bridge.function(None.call, .{});
        pub const createQuadLayer = bridge.function(None.call, .{});
        pub const foveateBoundTexture = bridge.function(None.call, .{});
        pub const getCameraImage = bridge.function(None.call, .{});
        pub const getDepthInformation = bridge.function(None.call, .{});
        pub const getReflectionCubeMap = bridge.function(None.call, .{});
        pub const getSubImage = bridge.function(None.call, .{});
        pub const getViewSubImage = bridge.function(None.call, .{});
    };
};

pub const XRWebGLDepthInformation = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRWebGLDepthInformation);
        pub const Meta = struct {
            pub const name = "XRWebGLDepthInformation";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRWebGLDepthInformation);
        pub const imageIndex = bridge.accessor(None.get, null, .{});
        pub const texture = bridge.accessor(None.get, null, .{});
        pub const textureType = bridge.accessor(None.get, null, .{});
    };
};

pub const XRWebGLLayer = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRWebGLLayer);
        pub const Meta = struct {
            pub const name = "XRWebGLLayer";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRWebGLLayer);
        pub const antialias = bridge.accessor(None.get, null, .{});
        pub const fixedFoveation = bridge.accessor(None.get, None.set, .{});
        pub const framebuffer = bridge.accessor(None.get, null, .{});
        pub const framebufferHeight = bridge.accessor(None.get, null, .{});
        pub const framebufferWidth = bridge.accessor(None.get, null, .{});
        pub const ignoreDepthValues = bridge.accessor(None.get, null, .{});
        pub const getNativeFramebufferScaleFactor = bridge.function(None.callStatic, .{ .static = true });
        pub const getViewport = bridge.function(None.call, .{});
    };
};

pub const XRWebGLSubImage = struct {
    _pad: bool = false,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(XRWebGLSubImage);
        pub const Meta = struct {
            pub const name = "XRWebGLSubImage";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        const None = Uninstantiable(XRWebGLSubImage);
        pub const colorTexture = bridge.accessor(None.get, null, .{});
        pub const colorTextureHeight = bridge.accessor(None.get, null, .{});
        pub const colorTextureWidth = bridge.accessor(None.get, null, .{});
        pub const depthStencilTexture = bridge.accessor(None.get, null, .{});
        pub const depthStencilTextureHeight = bridge.accessor(None.get, null, .{});
        pub const depthStencilTextureWidth = bridge.accessor(None.get, null, .{});
        pub const imageIndex = bridge.accessor(None.get, null, .{});
        pub const motionVectorTexture = bridge.accessor(None.get, null, .{});
    };
};
