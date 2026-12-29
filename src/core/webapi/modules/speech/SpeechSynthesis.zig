// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.

const std = @import("std");

const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const EventTarget = @import("../event/EventTarget.zig");
const Event = @import("../event/Event.zig");

pub fn registerTypes() []const type {
    return &.{
        SpeechSynthesis,
        SpeechSynthesisVoice,
        SpeechSynthesisUtterance,
    };
}

pub const SpeechSynthesisVoice = struct {
    _name: []const u8,
    _lang: []const u8,
    _voice_uri: []const u8,
    _local_service: bool,
    _default: bool,

    pub fn getName(self: *const SpeechSynthesisVoice) []const u8 {
        return self._name;
    }

    pub fn getVoiceURI(self: *const SpeechSynthesisVoice) []const u8 {
        return self._voice_uri;
    }

    pub fn getLang(self: *const SpeechSynthesisVoice) []const u8 {
        return self._lang;
    }

    pub fn getLocalService(self: *const SpeechSynthesisVoice) bool {
        return self._local_service;
    }

    pub fn getDefault(self: *const SpeechSynthesisVoice) bool {
        return self._default;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(SpeechSynthesisVoice);
        pub const Meta = struct {
            pub const name = "SpeechSynthesisVoice";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const name = bridge.accessor(SpeechSynthesisVoice.getName, null, .{});
        pub const lang = bridge.accessor(SpeechSynthesisVoice.getLang, null, .{});
        pub const voiceURI = bridge.accessor(SpeechSynthesisVoice.getVoiceURI, null, .{});
        pub const localService = bridge.accessor(SpeechSynthesisVoice.getLocalService, null, .{});
        pub const default = bridge.accessor(SpeechSynthesisVoice.getDefault, null, .{});
    };
};

pub const SpeechSynthesisUtterance = struct {
    _text: []const u8 = "",
    _lang: []const u8 = "",
    _voice: ?*SpeechSynthesisVoice = null,
    _volume: f64 = 1,
    _rate: f64 = 1,
    _pitch: f64 = 1,

    pub fn constructor(text: ?[]const u8, frame: *Frame) !*SpeechSynthesisUtterance {
        return frame._factory.create(SpeechSynthesisUtterance{
            ._text = try frame.arena.dupe(u8, text orelse ""),
        });
    }

    pub fn getText(self: *const SpeechSynthesisUtterance) []const u8 {
        return self._text;
    }

    pub fn setText(self: *SpeechSynthesisUtterance, text: []const u8, frame: *Frame) !void {
        self._text = try frame.arena.dupe(u8, text);
    }

    pub fn getLang(self: *const SpeechSynthesisUtterance) []const u8 {
        return self._lang;
    }

    pub fn setLang(self: *SpeechSynthesisUtterance, lang: []const u8, frame: *Frame) !void {
        self._lang = try frame.arena.dupe(u8, lang);
    }

    pub fn getVoice(self: *const SpeechSynthesisUtterance) ?*SpeechSynthesisVoice {
        return self._voice;
    }

    pub fn setVoice(self: *SpeechSynthesisUtterance, voice: ?*SpeechSynthesisVoice) void {
        self._voice = voice;
    }

    pub fn getVolume(self: *const SpeechSynthesisUtterance) f64 {
        return self._volume;
    }

    pub fn setVolume(self: *SpeechSynthesisUtterance, value: f64) void {
        self._volume = value;
    }

    pub fn getRate(self: *const SpeechSynthesisUtterance) f64 {
        return self._rate;
    }

    pub fn setRate(self: *SpeechSynthesisUtterance, value: f64) void {
        self._rate = value;
    }

    pub fn getPitch(self: *const SpeechSynthesisUtterance) f64 {
        return self._pitch;
    }

    pub fn setPitch(self: *SpeechSynthesisUtterance, value: f64) void {
        self._pitch = value;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(SpeechSynthesisUtterance);
        pub const Meta = struct {
            pub const name = "SpeechSynthesisUtterance";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(SpeechSynthesisUtterance.constructor, .{});
        pub const text = bridge.accessor(SpeechSynthesisUtterance.getText, SpeechSynthesisUtterance.setText, .{});
        pub const lang = bridge.accessor(SpeechSynthesisUtterance.getLang, SpeechSynthesisUtterance.setLang, .{});
        pub const voice = bridge.accessor(SpeechSynthesisUtterance.getVoice, SpeechSynthesisUtterance.setVoice, .{});
        pub const volume = bridge.accessor(SpeechSynthesisUtterance.getVolume, SpeechSynthesisUtterance.setVolume, .{});
        pub const rate = bridge.accessor(SpeechSynthesisUtterance.getRate, SpeechSynthesisUtterance.setRate, .{});
        pub const pitch = bridge.accessor(SpeechSynthesisUtterance.getPitch, SpeechSynthesisUtterance.setPitch, .{});
    };
};

const VoiceSpec = struct {
    name: []const u8,
    lang: []const u8,
    default_voice: bool = false,
};

/// macOS Chrome voice subset (async-loaded like real Chrome).
const macos_chrome_voices = [_]VoiceSpec{
    .{ .name = "Samantha", .lang = "en-US", .default_voice = true },
    .{ .name = "Aaron", .lang = "en-US" },
    .{ .name = "Albert", .lang = "en-US" },
    .{ .name = "Alice", .lang = "it-IT" },
    .{ .name = "Alva", .lang = "sv-SE" },
    .{ .name = "Amélie", .lang = "fr-CA" },
    .{ .name = "Amira", .lang = "ms-MY" },
    .{ .name = "Anna", .lang = "de-DE" },
    .{ .name = "Arthur", .lang = "en-GB" },
    .{ .name = "Carmit", .lang = "he-IL" },
    .{ .name = "Catherine", .lang = "en-AU" },
    .{ .name = "Damayanti", .lang = "id-ID" },
    .{ .name = "Daniel", .lang = "en-GB" },
    .{ .name = "Diego", .lang = "es-AR" },
    .{ .name = "Ellen", .lang = "nl-BE" },
    .{ .name = "Flo", .lang = "en-US" },
    .{ .name = "Fred", .lang = "en-US" },
    .{ .name = "Ioana", .lang = "ro-RO" },
    .{ .name = "Jacques", .lang = "fr-FR" },
    .{ .name = "Joana", .lang = "pt-PT" },
    .{ .name = "Jorge", .lang = "es-ES" },
    .{ .name = "Juan", .lang = "es-MX" },
    .{ .name = "Kanya", .lang = "th-TH" },
    .{ .name = "Karen", .lang = "en-AU" },
    .{ .name = "Kyoko", .lang = "ja-JP" },
    .{ .name = "Laura", .lang = "sk-SK" },
    .{ .name = "Lekha", .lang = "hi-IN" },
    .{ .name = "Luciana", .lang = "pt-BR" },
    .{ .name = "Maged", .lang = "ar-SA" },
    .{ .name = "Mariska", .lang = "hu-HU" },
    .{ .name = "Melina", .lang = "el-GR" },
    .{ .name = "Milena", .lang = "ru-RU" },
    .{ .name = "Moira", .lang = "en-IE" },
    .{ .name = "Monica", .lang = "es-ES" },
    .{ .name = "Nora", .lang = "nb-NO" },
    .{ .name = "Paulina", .lang = "es-MX" },
    .{ .name = "Rishi", .lang = "en-IN" },
    .{ .name = "Sara", .lang = "da-DK" },
    .{ .name = "Satu", .lang = "fi-FI" },
    .{ .name = "Sinji", .lang = "zh-HK" },
    .{ .name = "Tessa", .lang = "en-ZA" },
    .{ .name = "Thomas", .lang = "fr-FR" },
    .{ .name = "Tingting", .lang = "zh-CN" },
    .{ .name = "Veena", .lang = "en-IN" },
    .{ .name = "Victoria", .lang = "en-US" },
    .{ .name = "Xander", .lang = "nl-NL" },
    .{ .name = "Yelda", .lang = "tr-TR" },
    .{ .name = "Yuna", .lang = "ko-KR" },
    .{ .name = "Zosia", .lang = "pl-PL" },
    .{ .name = "Zuzana", .lang = "cs-CZ" },
};

pub const SpeechSynthesis = struct {
    _proto: *EventTarget,
    _pending: bool = false,
    _speaking: bool = false,
    _paused: bool = false,
    _on_voices_changed: ?js.Function.Global = null,

    pub fn asEventTarget(self: *SpeechSynthesis) *EventTarget {
        return self._proto;
    }

    pub fn getPending(self: *const SpeechSynthesis) bool {
        return self._pending;
    }

    pub fn getSpeaking(self: *const SpeechSynthesis) bool {
        return self._speaking;
    }

    pub fn getPaused(self: *const SpeechSynthesis) bool {
        return self._paused;
    }

    pub fn getOnVoicesChanged(self: *const SpeechSynthesis) ?js.Function.Global {
        return self._on_voices_changed;
    }

    pub fn setOnVoicesChanged(self: *SpeechSynthesis, cb: ?js.Function.Global) void {
        self._on_voices_changed = cb;
    }

    pub fn getVoices(self: *const SpeechSynthesis, frame: *Frame) ![]*SpeechSynthesisVoice {
        if (!frame._speech_voices_ready) {
            if (frame.loadedProfile().speechVoices().len > 0) {
                try loadLocalVoices(frame);
                try loadRemoteVoices(frame);
            } else {
                try scheduleVoiceLoad(self, frame);
                return &.{};
            }
        }

        var count: usize = 0;
        for (frame._speech_voices) |v| {
            if (v != null) count += 1;
        }
        const list = try frame.call_arena.alloc(*SpeechSynthesisVoice, count);
        var i: usize = 0;
        for (frame._speech_voices) |v| {
            if (v) |voice| {
                list[i] = voice;
                i += 1;
            }
        }
        return list;
    }

    fn scheduleVoiceLoad(self: *const SpeechSynthesis, frame: *Frame) !void {
        if (frame._speech_voices_load_scheduled) return;
        frame._speech_voices_load_scheduled = true;

        const TaskData = struct {
            synth: *const SpeechSynthesis,
            frame: *Frame,
        };
        const data = try frame.arena.create(TaskData);
        data.* = .{ .synth = self, .frame = frame };

        try frame.js.scheduler.add(data, struct {
            fn run(ctx: *anyopaque) !?u32 {
                const d: *TaskData = @ptrCast(@alignCast(ctx));
                loadFallbackVoices(d.frame) catch return null;
                fireVoicesChanged(d.synth, d.frame) catch {};
                return null;
            }
        }.run, 0, .{ .name = "SpeechSynthesis.loadVoices" });
    }

    fn loadLocalVoices(frame: *Frame) !void {
        if (frame._speech_voices_ready) return;

        const profile_voices = frame.loadedProfile().speechVoices();
        var local_count: usize = 0;
        for (profile_voices) |spec| {
            if (spec.local_service) local_count += 1;
        }

        const slots = try frame._page.frame_arena.alloc(?*SpeechSynthesisVoice, local_count);
        var i: usize = 0;
        for (profile_voices) |spec| {
            if (!spec.local_service) continue;
            slots[i] = try frame._factory.create(SpeechSynthesisVoice{
                ._name = spec.name,
                ._lang = spec.lang,
                ._voice_uri = spec.voice_uri,
                ._local_service = spec.local_service,
                ._default = spec.default_voice,
            });
            i += 1;
        }
        frame._speech_voices = slots;
        frame._speech_voices_ready = true;
    }

    fn loadRemoteVoices(frame: *Frame) !void {
        if (frame._speech_remote_ready) return;
        const profile_voices = frame.loadedProfile().speechVoices();

        var remote_count: usize = 0;
        for (profile_voices) |spec| {
            if (!spec.local_service) remote_count += 1;
        }
        if (remote_count == 0) return;

        const old_len = frame._speech_voices.len;
        const new_slots = try frame._page.frame_arena.alloc(?*SpeechSynthesisVoice, old_len + remote_count);
        @memcpy(new_slots[0..old_len], frame._speech_voices);

        var i: usize = old_len;
        for (profile_voices) |spec| {
            if (spec.local_service) continue;
            new_slots[i] = try frame._factory.create(SpeechSynthesisVoice{
                ._name = spec.name,
                ._lang = spec.lang,
                ._voice_uri = spec.voice_uri,
                ._local_service = spec.local_service,
                ._default = spec.default_voice,
            });
            i += 1;
        }
        frame._speech_voices = new_slots;
        frame._speech_remote_ready = true;
    }

    fn loadFallbackVoices(frame: *Frame) !void {
        if (frame._speech_voices_ready) return;

        const specs = &macos_chrome_voices;
        const s = try frame._page.frame_arena.alloc(?*SpeechSynthesisVoice, specs.len);
        for (specs, 0..) |spec, i| {
            const voice_uri = try std.fmt.allocPrint(
                frame._page.frame_arena,
                "com.apple.voice.compact.{s}.{s}",
                .{ spec.lang, spec.name },
            );
            s[i] = try frame._factory.create(SpeechSynthesisVoice{
                ._name = spec.name,
                ._lang = spec.lang,
                ._voice_uri = voice_uri,
                ._local_service = true,
                ._default = spec.default_voice,
            });
        }
        frame._speech_voices = s;
        frame._speech_voices_ready = true;
    }

    fn fireVoicesChanged(self: *const SpeechSynthesis, frame: *Frame) !void {
        const event = try Event.initTrustedSlice("voiceschanged", null, frame._page);
        try frame._event_manager.dispatchDirect(self._proto, event, self._on_voices_changed, .{ .context = "SpeechSynthesis.voiceschanged" });
    }

    pub fn speak(self: *SpeechSynthesis, _: *SpeechSynthesisUtterance) void {
        self._speaking = false;
        self._pending = false;
    }

    pub fn cancel(self: *SpeechSynthesis) void {
        self._speaking = false;
        self._pending = false;
        self._paused = false;
    }

    pub fn pause(self: *SpeechSynthesis) void {
        self._paused = true;
    }

    pub fn resumeSpeaking(self: *SpeechSynthesis) void {
        self._paused = false;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(SpeechSynthesis);
        pub const Meta = struct {
            pub const name = "SpeechSynthesis";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const pending = bridge.accessor(SpeechSynthesis.getPending, null, .{});
        pub const speaking = bridge.accessor(SpeechSynthesis.getSpeaking, null, .{});
        pub const paused = bridge.accessor(SpeechSynthesis.getPaused, null, .{});
        pub const onvoiceschanged = bridge.accessor(SpeechSynthesis.getOnVoicesChanged, SpeechSynthesis.setOnVoicesChanged, .{});
        pub const getVoices = bridge.function(SpeechSynthesis.getVoices, .{});
        pub const speak = bridge.function(SpeechSynthesis.speak, .{});
        pub const cancel = bridge.function(SpeechSynthesis.cancel, .{});
        pub const pause = bridge.function(SpeechSynthesis.pause, .{});
        pub const @"resume" = bridge.function(SpeechSynthesis.resumeSpeaking, .{});
    };
};

const testing = @import("../../../../testing/testing.zig");

test "SpeechSynthesisUtterance: properties and owned text" {
    try testing.htmlRunner("speech/utterance.html", .{});
}
