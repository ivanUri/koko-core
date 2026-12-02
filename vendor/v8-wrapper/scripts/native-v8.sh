#!/usr/bin/env bash
# Execute native build work in the maker phase, not the Zig configurer.
set -euo pipefail
root="$1"; depot_input="$2"; cache="$3"; version="$4"; revision="$5"; os="$6"; arch="$7"; profile="$8"
# Zig may pass "." and "./zig-pkg/..." relative to its initial cwd.
# Resolve them before changing cwd into the V8 checkout.
root="$(cd "$root" && pwd -P)"
depot_input="$(cd "$depot_input" && pwd -P)"
for input in src/binding.cpp src/inspector.h build-tools/.gn build-tools/BUILD.gn; do
  if [[ ! -f "$root/$input" ]]; then
    echo "Missing wrapper input: $root/$input" >&2
    exit 1
  fi
done
shift 8
debug="$1"; symbols="$2"; asan="$3"; tsan="$4"; sandbox="$5"; pc="$6"
case "$(uname -s):$(uname -m):$os:$arch" in
  Darwin:arm64:macos:aarch64|Darwin:x86_64:macos:x86_64|Linux:x86_64:linux:x86_64|Linux:aarch64:linux:aarch64) ;;
  *) echo "V8 source builds must use a matching native host" >&2; exit 2;;
esac
mkdir -p "$cache"
cache="$(cd "$cache" && pwd -P)"
src="$cache/v8-$version-${revision:0:12}"
depot="$cache/depot_tools-$version"
lock="$cache/.native-build-lock"
if ! mkdir "$lock"; then echo "Another V8 build is using $cache (remove stale lock only after confirming no build is running)" >&2; exit 1; fi
trap 'rmdir "$lock"' EXIT
if [[ ! -f "$depot/.bootstrap-complete" ]]; then
  mkdir -p "$depot"
  cp -R "$depot_input/." "$depot/"
  printf '%s\n' '{"user":"koko","status":"opt-out","countdown":20,"version":1}' > "$depot/build_telemetry.cfg"
  (cd "$depot" && ./ensure_bootstrap)
  touch "$depot/.bootstrap-complete"
fi
export PATH="$depot:$PATH"
export DEPOT_TOOLS_UPDATE=0
mkdir -p "$src"
cd "$src"
if [[ ! -f .bootstrap-complete ]]; then
  printf '%s\n' "solutions = [{\"name\": \".\", \"url\": \"https://chromium.googlesource.com/v8/v8.git@$revision\", \"deps_file\": \"DEPS\", \"managed\": False, \"custom_deps\": {}}]" > .gclient
  gclient sync
  test "$(git rev-parse HEAD)" = "$revision"
  python3 tools/clang/scripts/update.py
  touch .bootstrap-complete
fi
test "$(git rev-parse HEAD)" = "$revision"
mkdir -p zig
# Refresh only changed staged files to preserve incremental native compilation.
for pair in 'src/binding.cpp:binding.cpp' 'src/inspector.h:inspector.h' 'build-tools/.gn:zig/.gn' 'build-tools/BUILD.gn:zig/BUILD.gn'; do
  from="$root/${pair%%:*}"; to="${pair#*:}"
  if ! cmp -s "$from" "$to"; then cp "$from" "$to"; fi
done
out="out/$os/$profile"
args="use_siso=true is_official_build=false is_debug=$debug symbol_level=$symbols is_asan=$asan is_tsan=$tsan v8_enable_sandbox=$sandbox v8_enable_pointer_compression=$pc enable_rust=false v8_enable_i18n_support=true v8_enable_ecma402_icu4x=false v8_enable_temporal_support=false"
gn --root=. --root-target=//zig --dotfile=zig/.gn gen "$out" --args="$args"
# Optional jobs cap for a memory-constrained developer Mac.
if [[ -n "${KOKO_V8_JOBS:-}" ]]; then
  [[ "$KOKO_V8_JOBS" =~ ^[1-9][0-9]*$ ]]
  autoninja -C "$out" -j "$KOKO_V8_JOBS" c_v8
else
  autoninja -C "$out" c_v8
fi
test -s "$out/obj/zig/libc_v8.a"
