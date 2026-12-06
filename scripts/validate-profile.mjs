import fs from "node:fs";
import path from "node:path";

const root = path.resolve(process.argv[2] || "browser/fingerprints/chrome-stable-macos-arm64");
const definitionPath = path.join(root, "fingerprint.json");
const errors = [];
const warnings = [];

function fail(message) { errors.push(message); }
function warn(message) { warnings.push(message); }
function readJson(file, label) {
  try { return JSON.parse(fs.readFileSync(file, "utf8")); }
  catch (error) { fail(label + ": " + error.message); return null; }
}
function asset(relative, label, required = false) {
  if (!relative) {
    if (required) fail(label + " asset path is missing");
    else warn(label + " baseline is not present");
    return null;
  }
  const file = path.resolve(root, relative);
  if (!file.startsWith(root + path.sep)) {
    fail(label + " path escapes the profile directory");
    return null;
  }
  if (!fs.existsSync(file)) {
    fail(label + " asset does not exist: " + relative);
    return null;
  }
  return readJson(file, label);
}

if (!fs.existsSync(definitionPath)) {
  console.error("Profile not found: " + definitionPath);
  process.exit(1);
}

const profile = readJson(definitionPath, "fingerprint.json");
if (!profile) process.exit(1);

if (profile.id !== "chrome-stable-macos-arm64") fail("Unexpected profile id");
if (profile.mode !== "profile") fail("mode must be profile");
if (profile.browserFamily !== "chrome") fail("browserFamily must be chrome");
if (profile.personaId !== "macos_arm64") fail("personaId must be macos_arm64");

const capture = profile.capture;
if (!capture) {
  fail("capture metadata is required");
} else {
  if (capture.browser !== "chrome") fail("capture.browser must be chrome");
  if (capture.channel !== "stable") fail("capture.channel must be stable");
  if (capture.platform !== "macos") fail("capture.platform must be macos");
  if (capture.architecture !== "arm64") fail("capture.architecture must be arm64");
  if (!capture.browserVersion) fail("capture.browserVersion is missing");
}

const ua = profile.navigator?.userAgent || "";
const uaData = profile.userAgentData || {};
if (!ua.includes("Chrome/")) fail("navigator.userAgent is not Chrome");
if (profile.navigator?.platform !== "MacIntel") fail("navigator.platform must be MacIntel");
if (uaData.platform !== "macOS") fail("UA-CH platform must be macOS");
if (uaData.architecture !== "arm" || uaData.bitness !== "64") fail("UA-CH architecture must be arm/64-bit");
if (capture?.browserVersion && uaData.uaFullVersion !== capture.browserVersion) {
  fail("captured Chrome version differs from UA-CH full version");
}

const canvas = asset(profile.canvasProbe?.probesFile, "Canvas", true);
if (canvas) {
  for (const key of ["canvas_240_koko", "canvas_50_text", "canvas_50_emoji"]) {
    if (typeof canvas[key] !== "string" || !canvas[key].startsWith("data:image/")) {
      fail("Canvas baseline is missing " + key);
    }
  }
  if (!Array.isArray(canvas.canvas_2_low_entropy) || canvas.canvas_2_low_entropy.length !== 16) {
    fail("Canvas 2x2 low-entropy baseline must contain 16 RGBA bytes");
  }
}

const webgl = asset(profile.webglProbe?.dataFile, "WebGL", true);
if (webgl && (!webgl.parameters || Object.keys(webgl.parameters).length < 8)) {
  fail("WebGL parameter baseline is incomplete");
}

const fonts = asset(profile.fontsFile, "Fonts", true);
if (fonts && (!Array.isArray(fonts) || fonts.length === 0)) fail("Font capture is empty");

const audio = asset(profile.audioProbe?.dataFile, "Audio", false);
if (audio && (!Array.isArray(audio.samples) || audio.samples.length < 5000 ||
              !Array.isArray(audio.freq) || audio.freq.length === 0)) {
  warn("Audio baseline is incomplete; runtime will use lightweight fallback");
}

const metrics = asset(profile.measureTextBaseline?.dataFile, "Text metrics", false);
if (metrics && !Array.isArray(metrics)) fail("Text metrics asset must be an array");

for (const [key, label] of [
  ["windowKeys", "Window keys"],
  ["navigatorKeys", "Navigator keys"],
  ["htmlElementKeys", "HTMLElement keys"],
  ["cssComputedKeys", "CSS computed keys"],
  ["mathsBaseline", "Math baseline"],
  ["clientRectsBaseline", "ClientRects baseline"],
  ["svgBaseline", "SVG baseline"],
]) {
  const spec = profile[key];
  const relative = spec?.dataFile || spec?.enumerableKeysFile;
  if (relative) asset(relative, label, false);
  else warn(label + " baseline is not present");
}

console.log("Profile:", profile.id);
console.log("Chrome:", capture?.browserVersion || uaData.uaFullVersion || "unknown");
console.log("Platform: macOS ARM64 · Stable channel");
console.log("Capture:", capture?.capturedAt || profile.capturedAt || "unknown");
console.log("Errors:", errors.length, "Warnings:", warnings.length);
for (const message of warnings) console.warn("WARN:", message);
for (const message of errors) console.error("ERROR:", message);
if (errors.length) process.exitCode = 1;
