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
const RC = @import("../../../../support/rc.zig").RC;

const js = @import("../../../js/js.zig");
const Page = @import("../../../browser/Page.zig");
const Frame = @import("../../../browser/Frame.zig");
const testing = @import("../../../../testing/testing.zig");

const Node = @import("../dom/Node.zig");
const EventTarget = @import("EventTarget.zig");

const String = @import("../../../../support/string.zig").String;
const Allocator = std.mem.Allocator;

const OptionField = struct {
    name: []const u8,
    type: type,
    attrs: std.builtin.Type.Struct.FieldAttributes,
};

fn optionFields(comptime info: std.builtin.Type.Struct) [info.field_names.len]OptionField {
    var result: [info.field_names.len]OptionField = undefined;
    inline for (info.field_names, info.field_types, info.field_attrs, 0..) |name, field_type, attrs, i| {
        result[i] = .{ .name = name, .type = field_type, .attrs = attrs };
    }
    return result;
}

pub const Event = @This();

pub const _prototype_root = true;
_type: Type,
_arena: Allocator,
_bubbles: bool = false,
_cancelable: bool = false,
_composed: bool = false,
_type_string: String,
_target: ?*EventTarget = null,
_current_target: ?*EventTarget = null,
_dispatch_target: ?*EventTarget = null, // Original target for composedPath()
_prevent_default: bool = false,
_stop_propagation: bool = false,
_stop_immediate_propagation: bool = false,
_event_phase: EventPhase = .none,
_time_stamp: u64,
_needs_retargeting: bool = false,
_is_trusted: bool = false,
_in_passive_listener: bool = false,

// There's a period of time between creating an event and handing it off to v8
// where things can fail. If it does fail, we need to deinit the event. The timing
// window can be difficult to capture, so we use a reference count.
// should be 0, 1, or 2. 0
// - 0: no reference, always a transient state going to either 1 or about to be deinit'd
// - 1: either zig or v8 have a reference
// - 2: both zig and v8 have a reference
_rc: RC(u8) = .{},

pub const EventPhase = enum(u8) {
    none = 0,
    capturing_phase = 1,
    at_target = 2,
    bubbling_phase = 3,
};

pub const Type = union(enum) {
    generic,
    before_unload_event: *@import("BeforeUnloadEvent.zig"),
    device_motion_event: *@import("DeviceMotionEvent.zig"),
    device_orientation_event: *@import("DeviceOrientationEvent.zig"),
    error_event: *@import("ErrorEvent.zig"),
    custom_event: *@import("CustomEvent.zig"),
    message_event: *@import("MessageEvent.zig"),
    connect_event: *@import("ConnectEvent.zig"),
    progress_event: *@import("ProgressEvent.zig"),
    navigation_current_entry_change_event: *@import("NavigationCurrentEntryChangeEvent.zig"),
    page_transition_event: *@import("PageTransitionEvent.zig"),
    pop_state_event: *@import("PopStateEvent.zig"),
    ui_event: *@import("UIEvent.zig"),
    promise_rejection_event: *@import("PromiseRejectionEvent.zig"),
    submit_event: *@import("SubmitEvent.zig"),
    form_data_event: *@import("FormDataEvent.zig"),
    close_event: *@import("CloseEvent.zig"),
    hash_change_event: *@import("HashChangeEvent.zig"),
    storage_event: *@import("StorageEvent.zig"),
    toggle_event: *@import("ToggleEvent.zig"),
    rtc_peer_connection_ice_event: *@import("../webrtc/rtc_bindings.zig").RTCPeerConnectionIceEvent,
    offline_audio_completion_event: *@import("OfflineAudioCompletionEvent.zig"),
    animation_event: *@import("AnimationEvent.zig"),
    cookie_change_event: *@import("CookieChangeEvent.zig"),
    track_event: *@import("TrackEvent.zig"),
    extendable_event: *@import("ExtendableEvent.zig"),
    // BEGIN generated events: types
    animation_playback_event: *@import("data/AnimationPlaybackEvent.zig"),
    audio_processing_event: *@import("data/AudioProcessingEvent.zig"),
    blob_event: *@import("data/BlobEvent.zig"),
    captured_mouse_event: *@import("data/CapturedMouseEvent.zig"),
    character_bounds_update_event: *@import("data/CharacterBoundsUpdateEvent.zig"),
    clipboard_change_event: *@import("data/ClipboardChangeEvent.zig"),
    clipboard_event: *@import("data/ClipboardEvent.zig"),
    command_event: *@import("data/CommandEvent.zig"),
    content_visibility_auto_state_change_event: *@import("data/ContentVisibilityAutoStateChangeEvent.zig"),
    document_picture_in_picture_event: *@import("data/DocumentPictureInPictureEvent.zig"),
    font_face_set_load_event: *@import("data/FontFaceSetLoadEvent.zig"),
    gpu_uncaptured_error_event: *@import("data/GPUUncapturedErrorEvent.zig"),
    gamepad_event: *@import("data/GamepadEvent.zig"),
    hid_connection_event: *@import("data/HIDConnectionEvent.zig"),
    hid_input_report_event: *@import("data/HIDInputReportEvent.zig"),
    idb_version_change_event: *@import("data/IDBVersionChangeEvent.zig"),
    midi_connection_event: *@import("data/MIDIConnectionEvent.zig"),
    midi_message_event: *@import("data/MIDIMessageEvent.zig"),
    media_encrypted_event: *@import("data/MediaEncryptedEvent.zig"),
    media_key_message_event: *@import("data/MediaKeyMessageEvent.zig"),
    media_query_list_event: *@import("data/MediaQueryListEvent.zig"),
    media_stream_track_event: *@import("data/MediaStreamTrackEvent.zig"),
    page_reveal_event: *@import("data/PageRevealEvent.zig"),
    page_swap_event: *@import("data/PageSwapEvent.zig"),
    picture_in_picture_event: *@import("data/PictureInPictureEvent.zig"),
    presentation_connection_available_event: *@import("data/PresentationConnectionAvailableEvent.zig"),
    presentation_connection_close_event: *@import("data/PresentationConnectionCloseEvent.zig"),
    rtcdtmf_tone_change_event: *@import("data/RTCDTMFToneChangeEvent.zig"),
    rtc_data_channel_event: *@import("data/RTCDataChannelEvent.zig"),
    rtc_error_event: *@import("data/RTCErrorEvent.zig"),
    rtc_peer_connection_ice_error_event: *@import("data/RTCPeerConnectionIceErrorEvent.zig"),
    rtc_track_event: *@import("data/RTCTrackEvent.zig"),
    security_policy_violation_event: *@import("data/SecurityPolicyViolationEvent.zig"),
    sensor_error_event: *@import("data/SensorErrorEvent.zig"),
    snap_event: *@import("data/SnapEvent.zig"),
    speech_recognition_error_event: *@import("data/SpeechRecognitionErrorEvent.zig"),
    speech_recognition_event: *@import("data/SpeechRecognitionEvent.zig"),
    speech_synthesis_event: *@import("data/SpeechSynthesisEvent.zig"),
    task_priority_change_event: *@import("data/TaskPriorityChangeEvent.zig"),
    text_update_event: *@import("data/TextUpdateEvent.zig"),
    transition_event: *@import("data/TransitionEvent.zig"),
    usb_connection_event: *@import("data/USBConnectionEvent.zig"),
    web_gl_context_event: *@import("data/WebGLContextEvent.zig"),
    window_controls_overlay_geometry_change_event: *@import("data/WindowControlsOverlayGeometryChangeEvent.zig"),
    xr_input_source_event: *@import("data/XRInputSourceEvent.zig"),
    xr_input_sources_change_event: *@import("data/XRInputSourcesChangeEvent.zig"),
    xr_layer_event: *@import("data/XRLayerEvent.zig"),
    xr_reference_space_event: *@import("data/XRReferenceSpaceEvent.zig"),
    xr_session_event: *@import("data/XRSessionEvent.zig"),
    // END generated events: types
};

pub const Options = struct {
    bubbles: bool = false,
    cancelable: bool = false,
    composed: bool = false,
};

pub const InitDictionaryFields: []const []const u8 = &.{ "bubbles", "cancelable", "composed" };
const InitDictionary = js.WebIDLDictionary.Argument(Options, &.{InitDictionaryFields});

fn initWebIDL(typ: []const u8, opts: ?InitDictionary, page: *Page) !*Event {
    return init(typ, if (opts) |arg| arg.value else null, page);
}

pub fn init(typ: []const u8, opts_: ?Options, page: *Page) !*Event {
    const arena = try page.getArena(.tiny, "Event");
    errdefer page.releaseArena(arena);
    const str = try String.init(arena, typ, .{});
    return initWithTrusted(arena, str, opts_, false);
}

pub fn initTrusted(typ: String, opts_: ?Options, page: *Page) !*Event {
    const arena = try page.getArena(.tiny, "Event.trusted");
    errdefer page.releaseArena(arena);
    return initWithTrusted(arena, typ, opts_, true);
}

/// Creates a user-agent event whose type bytes are owned by the event arena.
/// Use this when the caller cannot guarantee that a wrapped String outlives
/// synchronous dispatch, or when the event name does not fit String's SSO.
pub fn initTrustedSlice(typ: []const u8, opts_: ?Options, page: *Page) !*Event {
    const arena = try page.getArena(.tiny, "Event.trusted");
    errdefer page.releaseArena(arena);
    const str = try String.init(arena, typ, .{});
    return initWithTrusted(arena, str, opts_, true);
}

fn initWithTrusted(arena: Allocator, typ: String, opts_: ?Options, comptime trusted: bool) !*Event {
    const opts = opts_ orelse Options{};

    // Round to 2ms for privacy (browsers do this)
    const raw_timestamp = @import("../../../../support/datetime.zig").milliTimestamp(.monotonic);
    const time_stamp = (raw_timestamp / 2) * 2;

    const event = try arena.create(Event);
    event.* = .{
        ._arena = arena,
        ._type = .generic,
        ._bubbles = opts.bubbles,
        ._time_stamp = time_stamp,
        ._cancelable = opts.cancelable,
        ._composed = opts.composed,
        ._type_string = typ,
        ._is_trusted = trusted,
        // Internal trusted events are owned by the dispatch pipeline, not by
        // the creator callsite. They start with no Zig-side owner ref.
        ._rc = if (trusted) RC(u8).init(0) else RC(u8).init(1),
    };
    return event;
}

pub fn isBeingDispatched(self: *const Event) bool {
    return self._event_phase != .none;
}

pub fn initEvent(
    self: *Event,
    event_string: []const u8,
    bubbles: ?bool,
    cancelable: ?bool,
) !void {
    if (self.isBeingDispatched()) {
        return;
    }

    self._type_string = try String.init(self._arena, event_string, .{});
    self._bubbles = bubbles orelse false;
    self._cancelable = cancelable orelse false;
    self._stop_propagation = false;
    self._stop_immediate_propagation = false;
    self._prevent_default = false;
}

pub fn acquireRef(self: *Event) void {
    self._rc.acquire();
}

pub fn deinit(self: *Event, page: *Page) void {
    // V8 FinalizerCallback detachment for the Event-side key happens
    // generically inside `RC.release` (see `src/support/rc.zig`). All we
    // need to do here is release the per-event arena.
    if (self._arena.ptr == page.frame_arena.ptr) {
        // frame.arena must never be stored as Event._arena — releasing it would
        // recycle the entire page frame pool while the document is still live.
        return;
    }
    page.releaseArena(self._arena);
}

pub fn releaseRef(self: *Event, page: *Page) void {
    self._rc.release(self, page);
}

pub fn as(self: *Event, comptime T: type) *T {
    return self.is(T).?;
}

pub fn is(self: *Event, comptime T: type) ?*T {
    switch (self._type) {
        .generic => return if (T == Event) self else null,
        .before_unload_event => |e| return if (T == @import("BeforeUnloadEvent.zig")) e else null,
        .device_motion_event => |e| return if (T == @import("DeviceMotionEvent.zig")) e else null,
        .device_orientation_event => |e| return if (T == @import("DeviceOrientationEvent.zig")) e else null,
        .error_event => |e| return if (T == @import("ErrorEvent.zig")) e else null,
        .custom_event => |e| return if (T == @import("CustomEvent.zig")) e else null,
        .message_event => |e| return if (T == @import("MessageEvent.zig")) e else null,
        .connect_event => |e| return if (T == @import("ConnectEvent.zig")) e else null,
        .progress_event => |e| return if (T == @import("ProgressEvent.zig")) e else null,
        .navigation_current_entry_change_event => |e| return if (T == @import("NavigationCurrentEntryChangeEvent.zig")) e else null,
        .page_transition_event => |e| return if (T == @import("PageTransitionEvent.zig")) e else null,
        .pop_state_event => |e| return if (T == @import("PopStateEvent.zig")) e else null,
        .promise_rejection_event => |e| return if (T == @import("PromiseRejectionEvent.zig")) e else null,
        .submit_event => |e| return if (T == @import("SubmitEvent.zig")) e else null,
        .form_data_event => |e| return if (T == @import("FormDataEvent.zig")) e else null,
        .close_event => |e| return if (T == @import("CloseEvent.zig")) e else null,
        .cookie_change_event => |e| return if (T == @import("CookieChangeEvent.zig")) e else null,
        .track_event => |e| return if (T == @import("TrackEvent.zig")) e else null,
        .hash_change_event => |e| return if (T == @import("HashChangeEvent.zig")) e else null,
        .storage_event => |e| return if (T == @import("StorageEvent.zig")) e else null,
        .toggle_event => |e| return if (T == @import("ToggleEvent.zig")) e else null,
        .animation_event => |e| return if (T == @import("AnimationEvent.zig")) e else null,
        .rtc_peer_connection_ice_event => |e| return if (T == @import("../webrtc/rtc_bindings.zig").RTCPeerConnectionIceEvent) e else null,
        .offline_audio_completion_event => |e| return if (T == @import("OfflineAudioCompletionEvent.zig")) e else null,
        .extendable_event => |e| return if (T == @import("ExtendableEvent.zig")) e else null,
        // BEGIN generated events: casts
        .animation_playback_event => |e| return if (T == @import("data/AnimationPlaybackEvent.zig")) e else null,
        .audio_processing_event => |e| return if (T == @import("data/AudioProcessingEvent.zig")) e else null,
        .blob_event => |e| return if (T == @import("data/BlobEvent.zig")) e else null,
        .captured_mouse_event => |e| return if (T == @import("data/CapturedMouseEvent.zig")) e else null,
        .character_bounds_update_event => |e| return if (T == @import("data/CharacterBoundsUpdateEvent.zig")) e else null,
        .clipboard_change_event => |e| return if (T == @import("data/ClipboardChangeEvent.zig")) e else null,
        .clipboard_event => |e| return if (T == @import("data/ClipboardEvent.zig")) e else null,
        .command_event => |e| return if (T == @import("data/CommandEvent.zig")) e else null,
        .content_visibility_auto_state_change_event => |e| return if (T == @import("data/ContentVisibilityAutoStateChangeEvent.zig")) e else null,
        .document_picture_in_picture_event => |e| return if (T == @import("data/DocumentPictureInPictureEvent.zig")) e else null,
        .font_face_set_load_event => |e| return if (T == @import("data/FontFaceSetLoadEvent.zig")) e else null,
        .gpu_uncaptured_error_event => |e| return if (T == @import("data/GPUUncapturedErrorEvent.zig")) e else null,
        .gamepad_event => |e| return if (T == @import("data/GamepadEvent.zig")) e else null,
        .hid_connection_event => |e| return if (T == @import("data/HIDConnectionEvent.zig")) e else null,
        .hid_input_report_event => |e| return if (T == @import("data/HIDInputReportEvent.zig")) e else null,
        .idb_version_change_event => |e| return if (T == @import("data/IDBVersionChangeEvent.zig")) e else null,
        .midi_connection_event => |e| return if (T == @import("data/MIDIConnectionEvent.zig")) e else null,
        .midi_message_event => |e| return if (T == @import("data/MIDIMessageEvent.zig")) e else null,
        .media_encrypted_event => |e| return if (T == @import("data/MediaEncryptedEvent.zig")) e else null,
        .media_key_message_event => |e| return if (T == @import("data/MediaKeyMessageEvent.zig")) e else null,
        .media_query_list_event => |e| return if (T == @import("data/MediaQueryListEvent.zig")) e else null,
        .media_stream_track_event => |e| return if (T == @import("data/MediaStreamTrackEvent.zig")) e else null,
        .page_reveal_event => |e| return if (T == @import("data/PageRevealEvent.zig")) e else null,
        .page_swap_event => |e| return if (T == @import("data/PageSwapEvent.zig")) e else null,
        .picture_in_picture_event => |e| return if (T == @import("data/PictureInPictureEvent.zig")) e else null,
        .presentation_connection_available_event => |e| return if (T == @import("data/PresentationConnectionAvailableEvent.zig")) e else null,
        .presentation_connection_close_event => |e| return if (T == @import("data/PresentationConnectionCloseEvent.zig")) e else null,
        .rtcdtmf_tone_change_event => |e| return if (T == @import("data/RTCDTMFToneChangeEvent.zig")) e else null,
        .rtc_data_channel_event => |e| return if (T == @import("data/RTCDataChannelEvent.zig")) e else null,
        .rtc_error_event => |e| return if (T == @import("data/RTCErrorEvent.zig")) e else null,
        .rtc_peer_connection_ice_error_event => |e| return if (T == @import("data/RTCPeerConnectionIceErrorEvent.zig")) e else null,
        .rtc_track_event => |e| return if (T == @import("data/RTCTrackEvent.zig")) e else null,
        .security_policy_violation_event => |e| return if (T == @import("data/SecurityPolicyViolationEvent.zig")) e else null,
        .sensor_error_event => |e| return if (T == @import("data/SensorErrorEvent.zig")) e else null,
        .snap_event => |e| return if (T == @import("data/SnapEvent.zig")) e else null,
        .speech_recognition_error_event => |e| return if (T == @import("data/SpeechRecognitionErrorEvent.zig")) e else null,
        .speech_recognition_event => |e| return if (T == @import("data/SpeechRecognitionEvent.zig")) e else null,
        .speech_synthesis_event => |e| return if (T == @import("data/SpeechSynthesisEvent.zig")) e else null,
        .task_priority_change_event => |e| return if (T == @import("data/TaskPriorityChangeEvent.zig")) e else null,
        .text_update_event => |e| return if (T == @import("data/TextUpdateEvent.zig")) e else null,
        .transition_event => |e| return if (T == @import("data/TransitionEvent.zig")) e else null,
        .usb_connection_event => |e| return if (T == @import("data/USBConnectionEvent.zig")) e else null,
        .web_gl_context_event => |e| return if (T == @import("data/WebGLContextEvent.zig")) e else null,
        .window_controls_overlay_geometry_change_event => |e| return if (T == @import("data/WindowControlsOverlayGeometryChangeEvent.zig")) e else null,
        .xr_input_source_event => |e| return if (T == @import("data/XRInputSourceEvent.zig")) e else null,
        .xr_input_sources_change_event => |e| return if (T == @import("data/XRInputSourcesChangeEvent.zig")) e else null,
        .xr_layer_event => |e| return if (T == @import("data/XRLayerEvent.zig")) e else null,
        .xr_reference_space_event => |e| return if (T == @import("data/XRReferenceSpaceEvent.zig")) e else null,
        .xr_session_event => |e| return if (T == @import("data/XRSessionEvent.zig")) e else null,
        // END generated events: casts
        .ui_event => |e| {
            if (T == @import("UIEvent.zig")) {
                return e;
            }
            return e.is(T);
        },
    }
    return null;
}

pub fn getType(self: *const Event) []const u8 {
    return self._type_string.str();
}

pub fn getBubbles(self: *const Event) bool {
    return self._bubbles;
}

pub fn getCancelable(self: *const Event) bool {
    return self._cancelable;
}

pub fn getComposed(self: *const Event) bool {
    return self._composed;
}

pub fn getTarget(self: *const Event) ?*EventTarget {
    return self._target;
}

pub fn getCurrentTarget(self: *const Event) ?*EventTarget {
    return self._current_target;
}

pub fn preventDefault(self: *Event) void {
    if (self._in_passive_listener) return;
    if (self._cancelable) {
        self._prevent_default = true;
    }
}

pub fn setPassiveListener(self: *Event, passive: bool) void {
    self._in_passive_listener = passive;
}

pub fn stopPropagation(self: *Event) void {
    self._stop_propagation = true;
}

pub fn stopImmediatePropagation(self: *Event) void {
    self._stop_immediate_propagation = true;
    self._stop_propagation = true;
}

pub fn getDefaultPrevented(self: *const Event) bool {
    return self._prevent_default;
}

pub fn getReturnValue(self: *const Event) bool {
    return !self._prevent_default;
}

pub fn setReturnValue(self: *Event, v: bool) void {
    if (!v) {
        // Setting returnValue=false is equivalent to preventDefault()
        if (self._in_passive_listener) return;
        if (self._cancelable) {
            self._prevent_default = true;
        }
    }
}

pub fn getCancelBubble(self: *const Event) bool {
    return self._stop_propagation;
}

pub fn setCancelBubble(self: *Event) void {
    self.stopPropagation();
}

pub fn getEventPhase(self: *const Event) u8 {
    return @backingInt(self._event_phase);
}

pub fn getTimeStamp(self: *const Event) u64 {
    return self._time_stamp;
}

pub fn setTrusted(self: *Event) void {
    self._is_trusted = true;
}

pub fn setUntrusted(self: *Event) void {
    self._is_trusted = false;
}

pub fn getIsTrusted(self: *const Event) bool {
    return self._is_trusted;
}

pub fn composedPath(self: *Event, exec: *const js.Execution) ![]const *EventTarget {
    // Return empty array if event is not being dispatched
    if (self._event_phase == .none) {
        return &.{};
    }

    // Use dispatch_target (original target) if available, otherwise fall back to target
    // This is important because _target gets retargeted during event dispatch
    const target = self._dispatch_target orelse self._target orelse return &.{};

    // Only nodes have a propagation path
    const target_node = switch (target._type) {
        .node => |n| n,
        else => return &.{},
    };

    // Build the path by walking up from target
    var path_len: usize = 0;
    var path_buffer: [128]*EventTarget = undefined;
    var stopped_at_shadow_boundary = false;

    // Track closed shadow boundaries (position in path and host position)
    var closed_shadow_boundary: ?struct { shadow_end: usize, host_start: usize } = null;

    var node: ?*Node = target_node;
    while (node) |n| {
        if (path_len >= path_buffer.len) {
            break;
        }
        path_buffer[path_len] = n.asEventTarget();
        path_len += 1;

        // Check if this node is a shadow root
        if (n._type == .document_fragment) {
            if (n._type.document_fragment._type == .shadow_root) {
                const shadow = n._type.document_fragment._type.shadow_root;

                // If event is not composed, stop at shadow boundary
                if (!self._composed) {
                    stopped_at_shadow_boundary = true;
                    break;
                }

                // Track the first closed shadow boundary we encounter
                if (shadow._mode == .closed and closed_shadow_boundary == null) {
                    // Mark where the shadow root is in the path
                    // The next element will be the host
                    closed_shadow_boundary = .{
                        .shadow_end = path_len - 1, // index of shadow root
                        .host_start = path_len, // index where host will be
                    };
                }

                // Jump to the shadow host and continue
                node = shadow._host.asNode();
                continue;
            }
        }

        node = n._parent;
    }

    // Add window at the end, if the path reaches a document that has one.
    const reaches_window = path_len > 0 and switch (path_buffer[path_len - 1]._type) {
        .node => |last| switch (last._type) {
            .document => |document| document._frame != null,
            else => false,
        },
        else => false,
    };
    if (!stopped_at_shadow_boundary and reaches_window) {
        switch (exec.context.global) {
            .frame => |frame| if (path_len < path_buffer.len) {
                path_buffer[path_len] = frame.window.asEventTarget();
                path_len += 1;
            },
            .worker => {},
        }
    }

    // Determine visible path based on current_target and closed shadow boundaries
    var visible_start_index: usize = 0;

    if (closed_shadow_boundary) |boundary| {
        // Check if current_target is outside the closed shadow
        // If current_target is null or is at/after the host position, hide shadow internals
        const current_target = self._current_target;

        if (current_target) |ct| {
            // Find current_target in the path
            var ct_index: ?usize = null;
            for (path_buffer[0..path_len], 0..) |elem, i| {
                if (elem == ct) {
                    ct_index = i;
                    break;
                }
            }

            // If current_target is at or after the host (outside the closed shadow),
            // hide everything from target up to the host
            if (ct_index) |idx| {
                if (idx >= boundary.host_start) {
                    visible_start_index = boundary.host_start;
                }
            }
        }
    }

    // Calculate the visible portion of the path
    const visible_path_len = if (path_len > visible_start_index) path_len - visible_start_index else 0;

    // Allocate and return the visible path using call_arena (short-lived)
    const path = try exec.call_arena.alloc(*EventTarget, visible_path_len);
    @memcpy(path, path_buffer[visible_start_index..path_len]);
    return path;
}

pub fn populateFromOptions(self: *Event, opts: anytype) void {
    self._bubbles = opts.bubbles;
    self._cancelable = opts.cancelable;
    self._composed = opts.composed;
}

pub fn inheritOptions(comptime T: type, comptime additions: anytype) type {
    var all_fields: []const OptionField = &.{};

    if (@hasField(T, "_proto")) {
        const t_fields = @typeInfo(T).@"struct";

        inline for (t_fields.field_names, t_fields.field_types) |name, field_type| {
            if (std.mem.eql(u8, name, "_proto")) {
                const ProtoType = @typeInfo(field_type).pointer.child;
                if (@hasDecl(ProtoType, "Options")) {
                    const parent_options = @typeInfo(ProtoType.Options);
                    all_fields = all_fields ++ optionFields(parent_options.@"struct");
                }
            }
        }
    }

    const additions_info = @typeInfo(additions);
    all_fields = all_fields ++ optionFields(additions_info.@"struct");

    var field_names: [all_fields.len][]const u8 = undefined;
    var field_types: [all_fields.len]type = undefined;
    var field_attrs: [all_fields.len]std.builtin.Type.Struct.FieldAttributes = undefined;
    for (all_fields, 0..) |field, i| {
        field_names[i] = field.name;
        field_types[i] = field.type;
        field_attrs[i] = field.attrs;
    }
    return @Struct(.auto, null, &field_names, &field_types, &field_attrs);
}

pub fn populatePrototypes(self: anytype, opts: anytype, trusted: bool) void {
    const T = @TypeOf(self.*);

    if (@hasField(T, "_proto")) {
        populatePrototypes(self._proto, opts, trusted);
    }

    if (@hasDecl(T, "populateFromOptions")) {
        T.populateFromOptions(self, opts);
    }

    // Set isTrusted at the Event level (base of prototype chain)
    if (T == Event or @hasField(T, "is_trusted")) {
        self._is_trusted = trusted;
        // Trusted events created by browser runtime are short-lived and are
        // released by dispatch. Start with no creator-owned ref so lifecycle
        // does not depend on every callsite manually releasing.
        if (trusted) {
            self._rc = RC(u8).init(0);
        }
    }
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Event);

    pub const Meta = struct {
        pub const name = "Event";

        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };

    pub const constructor = bridge.constructor(Event.initWebIDL, .{});
    pub const @"type" = bridge.accessor(Event.getType, null, .{});
    pub const bubbles = bridge.accessor(Event.getBubbles, null, .{});
    pub const cancelable = bridge.accessor(Event.getCancelable, null, .{});
    pub const composed = bridge.accessor(Event.getComposed, null, .{});
    pub const target = bridge.accessor(Event.getTarget, null, .{});
    pub const srcElement = bridge.accessor(Event.getTarget, null, .{});
    pub const currentTarget = bridge.accessor(Event.getCurrentTarget, null, .{});
    pub const eventPhase = bridge.accessor(Event.getEventPhase, null, .{});
    pub const defaultPrevented = bridge.accessor(Event.getDefaultPrevented, null, .{});
    pub const timeStamp = bridge.accessor(Event.getTimeStamp, null, .{});
    pub const isTrusted = bridge.accessor(Event.getIsTrusted, null, .{});
    pub const preventDefault = bridge.function(Event.preventDefault, .{});
    pub const stopPropagation = bridge.function(Event.stopPropagation, .{});
    pub const stopImmediatePropagation = bridge.function(Event.stopImmediatePropagation, .{});
    pub const composedPath = bridge.function(Event.composedPath, .{});
    pub const initEvent = bridge.function(Event.initEvent, .{});
    // deprecated
    pub const returnValue = bridge.accessor(Event.getReturnValue, Event.setReturnValue, .{});
    // deprecated
    pub const cancelBubble = bridge.accessor(Event.getCancelBubble, Event.setCancelBubble, .{});

    // Event phase constants
    pub const NONE = bridge.property(@backingInt(EventPhase.none), .{ .template = true });
    pub const CAPTURING_PHASE = bridge.property(@backingInt(EventPhase.capturing_phase), .{ .template = true });
    pub const AT_TARGET = bridge.property(@backingInt(EventPhase.at_target), .{ .template = true });
    pub const BUBBLING_PHASE = bridge.property(@backingInt(EventPhase.bubbling_phase), .{ .template = true });
};

// tested in event_target

test "WebApi: WebIDL dictionary Event constructors" {
    try testing.htmlRunner("regression/webidl_dictionary_event.html", .{});
}

test "WebApi: handwritten event constructors retain prototype ownership" {
    try testing.htmlRunner("regression/handwritten_event_registration.html", .{});
}
