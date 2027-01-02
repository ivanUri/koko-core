// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU Affero General Public License for more details.
//
// You should have received a copy of the GNU Affero General Public License
// along with this program.  If not, see <https://www.gnu.org/licenses/>.

const std = @import("std");
const js = @import("../../../js/js.zig");

const Page = @import("../../../browser/Page.zig");
const Frame = @import("../../../browser/Frame.zig");
const Node = @import("../dom/Node.zig");
const EventManager = @import("../../../browser/EventManager.zig");

const Event = @import("Event.zig");

const RegisterOptions = EventManager.RegisterOptions;

const EventTarget = @This();

pub const _prototype_root = true;
_type: Type,

pub const Type = union(enum) {
    generic: void,
    node: *@import("../dom/Node.zig"),
    window: *@import("../html/Window.zig"),
    worker: *@import("../workers/Worker.zig"),
    worker_global_scope: *@import("../workers/WorkerGlobalScope.zig"),
    xhr: *@import("../net/XMLHttpRequestEventTarget.zig"),
    abort_signal: *@import("../abort/AbortSignal.zig"),
    media_query_list: *@import("../css/MediaQueryList.zig"),
    permission_status: *@import("../permissions/Permissions.zig").PermissionStatus,
    network_information: *@import("../netinfo/NetworkInformation.zig"),
    media_devices: *@import("../html/navigator_extras.zig").MediaDevices,
    service_worker_container: *@import("../html/navigator_extras.zig").ServiceWorkerContainer,
    service_worker: *@import("../workers/service_worker.zig").ServiceWorker,
    service_worker_registration: *@import("../workers/service_worker.zig").ServiceWorkerRegistration,
    performance: *@import("../performance-timeline/Performance.zig"),
    speech_synthesis: *@import("../speech/SpeechSynthesis.zig").SpeechSynthesis,
    clipboard: *@import("../html/navigator_extras.zig").Clipboard,
    media_recorder: *@import("../media/MediaRecorder.zig"),
    offscreen_canvas: *@import("../canvas/OffscreenCanvas.zig"),
    message_port: *@import("MessagePort.zig"),
    text_track_cue: *@import("../media/TextTrackCue.zig"),
    navigation: *@import("../navigation/Navigation.zig"),
    screen: *@import("../screen/Screen.zig"),
    screen_orientation: *@import("../screen/Screen.zig").Orientation,
    visual_viewport: *@import("../css-viewport/VisualViewport.zig"),
    file_reader: *@import("../fileapi/FileReader.zig"),
    font_face_set: *@import("../css/FontFaceSet.zig"),
    websocket: *@import("../net/WebSocket.zig"),
    event_source: *@import("../net/EventSource.zig"),
    battery_manager: *@import("../battery-status/BatteryManager.zig"),
    audio_context: *@import("../audio/audio.zig").AudioContext,
    broadcast_channel: *@import("../broadcast-channel/broadcast_channel.zig").BroadcastChannel,
    dom_notification: *@import("../notifications/dom_notification.zig").DomNotification,
    offline_audio_context: *@import("../audio/audio.zig").OfflineAudioContext,
    rtc_peer_connection: *@import("../webrtc/rtc_bindings.zig").RTCPeerConnectionJs,
    rtc_data_channel: *@import("../webrtc/rtc_bindings.zig").RTCDataChannelJs,
    rtc_ice_transport: *@import("../webrtc/transports.zig").RTCIceTransport,
    rtc_dtls_transport: *@import("../webrtc/transports.zig").RTCDtlsTransport,
    rtc_sctp_transport: *@import("../webrtc/transports.zig").RTCSctpTransport,
    shared_worker: *@import("../workers/shared_worker.zig").SharedWorker,
    media_source: *@import("../media/MediaSource.zig"),
    source_buffer: *@import("../media/SourceBuffer.zig"),
    idb_request: *@import("../indexeddb/idb.zig").IDBRequest,
    idb_transaction: *@import("../indexeddb/idb.zig").IDBTransaction,
    idb_database: *@import("../indexeddb/idb.zig").IDBDatabase,
    cookie_store: *@import("../cookiestore/cookie_store.zig").CookieStore,
    sensor: *@import("../generic-sensor/Sensor.zig"),
    animation: *@import("../animation/Animation.zig"),
    text_track: *@import("../media/text_tracks.zig").TextTrack,
    text_track_list: *@import("../media/text_tracks.zig").TextTrackList,
    remote_playback: *@import("../media/playback.zig").RemotePlayback,
    picture_in_picture_window: *@import("../media/playback.zig").PictureInPictureWindow,
    usb: *@import("../hardware/entry_points.zig").USB,
    serial: *@import("../hardware/entry_points.zig").Serial,
    hid: *@import("../hardware/entry_points.zig").HID,
    bluetooth: *@import("../hardware/entry_points.zig").Bluetooth,
    xr_system: *@import("../hardware/entry_points.zig").XRSystem,
};

pub fn init(page: *Page) !*EventTarget {
    return page.factory.create(EventTarget{
        ._type = .generic,
    });
}

/// IndexedDB objects belong to the realm that created them.
fn idbOwner(exec: *const js.Execution, entry: *Frame) *Frame {
    return switch (exec.context.global) {
        .frame => |frame| frame,
        .worker => entry,
    };
}

fn ownerFrameForTarget(target: *EventTarget, entry: *Frame) *Frame {
    return switch (target._type) {
        .node => |n| n.ownerFrame(entry),
        .window => |w| w._frame,
        .idb_request => |request| idbOwner(request._exec, entry),
        .idb_transaction => |transaction| idbOwner(transaction._exec, entry),
        .idb_database => |database| idbOwner(database._exec, entry),
        else => entry,
    };
}

pub fn dispatchEvent(self: *EventTarget, event: *Event, exec: *js.Execution) !bool {
    if (event.isBeingDispatched()) {
        return error.InvalidStateError;
    }
    event._is_trusted = false;

    switch (exec.context.global) {
        .frame => |entry| {
            const frame = ownerFrameForTarget(self, entry);
            event.acquireRef();
            defer _ = event.releaseRef(frame._page);
            try frame._event_manager.dispatch(self, event);
        },
        .worker => |wgs| try wgs.dispatch(self, event, null, .{}),
    }
    return !event._cancelable or !event._prevent_default;
}

const AddEventListenerOptions = union(enum) {
    capture: bool,
    options: RegisterOptions,
};

pub const EventListenerCallback = union(enum) {
    function: js.Function,
    object: js.Object,
};
pub fn addEventListener(self: *EventTarget, typ: []const u8, callback_: ?EventListenerCallback, opts_: ?AddEventListenerOptions, exec: *js.Execution) !void {
    const callback = callback_ orelse return;

    const em_callback: EventManager.Callback = switch (callback) {
        .object => |obj| .{ .object = obj },
        .function => |func| .{ .function = func },
    };

    const options = blk: {
        const o = opts_ orelse break :blk RegisterOptions{};
        break :blk switch (o) {
            .options => |opts| opts,
            .capture => |capture| RegisterOptions{ .capture = capture },
        };
    };

    switch (exec.context.global) {
        .frame => |entry| {
            const frame = ownerFrameForTarget(self, entry);
            try frame._event_manager.register(self, typ, em_callback, options);
        },
        .worker => |wgs| {
            _ = try wgs._event_manager.registerIgnoringNoops(self, typ, em_callback, options);
        },
    }

    if (std.mem.eql(u8, typ, "message")) {
        switch (self._type) {
            .message_port => |port| {
                port.start() catch {};
                port.flushPendingDeliveries() catch {};
            },
            .worker_global_scope => |wgs| wgs.scheduleDeferredFlushUndelivered() catch {},
            .worker => |w| w.scheduleDeferredFlushUndelivered() catch {},
            else => {},
        }
    }

    if (std.mem.eql(u8, typ, "connect")) {
        switch (self._type) {
            .worker_global_scope => |wgs| wgs.flushPendingConnects() catch {},
            else => {},
        }
    }
}

const RemoveEventListenerOptions = union(enum) {
    capture: bool,
    options: Options,

    const Options = struct {
        capture: bool = false,
    };
};
pub fn removeEventListener(self: *EventTarget, typ: []const u8, callback_: ?EventListenerCallback, opts_: ?RemoveEventListenerOptions, exec: *js.Execution) !void {
    const callback = callback_ orelse return;

    // For object callbacks, check if handleEvent exists
    if (callback == .object) {
        if (try callback.object.getFunction("handleEvent") == null) {
            return;
        }
    }

    const em_callback: EventManager.Callback = switch (callback) {
        .function => |func| .{ .function = func },
        .object => |obj| .{ .object = obj },
    };

    const use_capture = blk: {
        const o = opts_ orelse break :blk false;
        break :blk switch (o) {
            .capture => |capture| capture,
            .options => |opts| opts.capture,
        };
    };

    switch (exec.context.global) {
        .frame => |entry| {
            const frame = ownerFrameForTarget(self, entry);
            frame._event_manager.remove(self, typ, em_callback, use_capture);
        },
        .worker => |wgs| {
            wgs._event_manager.remove(self, typ, em_callback, use_capture);
        },
    }
}

pub fn format(self: *EventTarget, writer: *std.Io.Writer) !void {
    return switch (self._type) {
        .node => |n| n.format(writer),
        .generic => writer.writeAll("<EventTarget>"),
        .window => writer.writeAll("<Window>"),
        .worker => writer.writeAll("<Worker>"),
        .worker_global_scope => writer.writeAll("<WorkerGlobalScope>"),
        .xhr => writer.writeAll("<XMLHttpRequestEventTarget>"),
        .abort_signal => writer.writeAll("<AbortSignal>"),
        .media_query_list => writer.writeAll("<MediaQueryList>"),
        .permission_status => writer.writeAll("<PermissionStatus>"),
        .network_information => writer.writeAll("<NetworkInformation>"),
        .media_devices => writer.writeAll("<MediaDevices>"),
        .service_worker_container => writer.writeAll("<ServiceWorkerContainer>"),
        .service_worker => writer.writeAll("<ServiceWorker>"),
        .service_worker_registration => writer.writeAll("<ServiceWorkerRegistration>"),
        .performance => writer.writeAll("<Performance>"),
        .speech_synthesis => writer.writeAll("<SpeechSynthesis>"),
        .clipboard => writer.writeAll("<Clipboard>"),
        .media_recorder => writer.writeAll("<MediaRecorder>"),
        .offscreen_canvas => writer.writeAll("<OffscreenCanvas>"),
        .message_port => writer.writeAll("<MessagePort>"),
        .text_track_cue => writer.writeAll("<TextTrackCue>"),
        .navigation => writer.writeAll("<Navigation>"),
        .screen => writer.writeAll("<Screen>"),
        .screen_orientation => writer.writeAll("<ScreenOrientation>"),
        .visual_viewport => writer.writeAll("<VisualViewport>"),
        .file_reader => writer.writeAll("<FileReader>"),
        .font_face_set => writer.writeAll("<FontFaceSet>"),
        .websocket => writer.writeAll("<WebSocket>"),
        .event_source => writer.writeAll("<EventSource>"),
        .battery_manager => writer.writeAll("<BatteryManager>"),
        .audio_context => writer.writeAll("<AudioContext>"),
        .broadcast_channel => writer.writeAll("<BroadcastChannel>"),
        .dom_notification => writer.writeAll("<Notification>"),
        .offline_audio_context => writer.writeAll("<OfflineAudioContext>"),
        .rtc_peer_connection => writer.writeAll("<RTCPeerConnection>"),
        .rtc_data_channel => writer.writeAll("<RTCDataChannel>"),
        .rtc_ice_transport => writer.writeAll("<RTCIceTransport>"),
        .rtc_dtls_transport => writer.writeAll("<RTCDtlsTransport>"),
        .rtc_sctp_transport => writer.writeAll("<RTCSctpTransport>"),
        .shared_worker => writer.writeAll("<SharedWorker>"),
        .media_source => writer.writeAll("<MediaSource>"),
        .source_buffer => writer.writeAll("<SourceBuffer>"),
        .idb_request => |request| writer.writeAll(if (request._type == .open) "<IDBOpenDBRequest>" else "<IDBRequest>"),
        .idb_transaction => writer.writeAll("<IDBTransaction>"),
        .idb_database => writer.writeAll("<IDBDatabase>"),
        .cookie_store => writer.writeAll("<CookieStore>"),
        .animation => writer.writeAll("<Animation>"),
        .text_track => writer.writeAll("<TextTrack>"),
        .text_track_list => writer.writeAll("<TextTrackList>"),
        .remote_playback => writer.writeAll("<RemotePlayback>"),
        .picture_in_picture_window => writer.writeAll("<PictureInPictureWindow>"),
        .usb => writer.writeAll("<USB>"),
        .serial => writer.writeAll("<Serial>"),
        .hid => writer.writeAll("<HID>"),
        .bluetooth => writer.writeAll("<Bluetooth>"),
        .xr_system => writer.writeAll("<XRSystem>"),
        .sensor => writer.writeAll("<Sensor>"),
    };
}

pub fn toString(self: *EventTarget) []const u8 {
    return switch (self._type) {
        .node => return "[object Node]",
        .generic => return "[object EventTarget]",
        .window => return "[object Window]",
        .worker => return "[object Worker]",
        .worker_global_scope => return "[object WorkerGlobalScope]",
        .xhr => return "[object XMLHttpRequestEventTarget]",
        .abort_signal => return "[object AbortSignal]",
        .media_query_list => return "[object MediaQueryList]",
        .permission_status => return "[object PermissionStatus]",
        .network_information => return "[object NetworkInformation]",
        .media_devices => return "[object MediaDevices]",
        .service_worker_container => return "[object ServiceWorkerContainer]",
        .service_worker => return "[object ServiceWorker]",
        .service_worker_registration => return "[object ServiceWorkerRegistration]",
        .performance => return "[object Performance]",
        .speech_synthesis => return "[object SpeechSynthesis]",
        .clipboard => return "[object Clipboard]",
        .media_recorder => return "[object MediaRecorder]",
        .offscreen_canvas => return "[object OffscreenCanvas]",
        .message_port => return "[object MessagePort]",
        .text_track_cue => return "[object TextTrackCue]",
        .navigation => return "[object Navigation]",
        .screen => return "[object Screen]",
        .screen_orientation => return "[object ScreenOrientation]",
        .visual_viewport => return "[object VisualViewport]",
        .file_reader => return "[object FileReader]",
        .font_face_set => return "[object FontFaceSet]",
        .websocket => return "[object WebSocket]",
        .event_source => return "[object EventSource]",
        .battery_manager => return "[object BatteryManager]",
        .audio_context => return "[object AudioContext]",
        .broadcast_channel => return "[object BroadcastChannel]",
        .dom_notification => return "[object Notification]",
        .offline_audio_context => return "[object OfflineAudioContext]",
        .rtc_peer_connection => return "[object RTCPeerConnection]",
        .rtc_data_channel => return "[object RTCDataChannel]",
        .rtc_ice_transport => return "[object RTCIceTransport]",
        .rtc_dtls_transport => return "[object RTCDtlsTransport]",
        .rtc_sctp_transport => return "[object RTCSctpTransport]",
        .shared_worker => return "[object SharedWorker]",
        .media_source => return "[object MediaSource]",
        .source_buffer => return "[object SourceBuffer]",
        .idb_request => |request| return if (request._type == .open) "[object IDBOpenDBRequest]" else "[object IDBRequest]",
        .idb_transaction => return "[object IDBTransaction]",
        .idb_database => return "[object IDBDatabase]",
        .cookie_store => return "[object CookieStore]",
        .animation => return "[object Animation]",
        .text_track => return "[object TextTrack]",
        .text_track_list => return "[object TextTrackList]",
        .remote_playback => return "[object RemotePlayback]",
        .picture_in_picture_window => return "[object PictureInPictureWindow]",
        .usb => return "[object USB]",
        .serial => return "[object Serial]",
        .hid => return "[object HID]",
        .bluetooth => return "[object Bluetooth]",
        .xr_system => return "[object XRSystem]",
        .sensor => return "[object Sensor]",
    };
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(EventTarget);

    pub const Meta = struct {
        pub const name = "EventTarget";

        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };

    pub const constructor = bridge.constructor(EventTarget.init, .{});
    pub const dispatchEvent = bridge.function(EventTarget.dispatchEvent, .{ .dom_exception = true });
    pub const addEventListener = bridge.function(EventTarget.addEventListener, .{ .length = 2 });
    pub const removeEventListener = bridge.function(EventTarget.removeEventListener, .{ .length = 2 });
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: EventTarget" {
    // we create thousands of these per frame. Nothing should bloat it.
    try testing.expectEqual(16, @sizeOf(EventTarget));
    try testing.htmlRunner("events.html", .{});
}
