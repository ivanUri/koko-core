#!/usr/bin/env bash
# Run the same generated ABI gate as build.zig without configuring unrelated
# native browser dependencies (V8, networking, Rust). This is not a V8 test.
set -euo pipefail
cd "$(dirname "$0")/.."
zig_bin="${ZIG:-zig}"
pin="$(sed -n 's/.*\.url = "\(git+https:\/\/github.com\/ivanUri\/koko-idl#[0-9a-f]*\)".*/\1/p' build.zig.zon)"
hash="$(sed -n 's/.*\.hash = "\(koko_idl-[^"]*\)".*/\1/p' build.zig.zon)"
[[ -n "$pin" && -n "$hash" ]]
tmp="$(mktemp -d)"
fetch_root="$(mktemp -d)"
trap 'rm -rf "$tmp" "$fetch_root"' EXIT

# Always fetch into an isolated cache. The checked-in build package directory
# may be absent on CI, or may contain a package from a different checkout. The
# source returned by `zig fetch` is the only source used by this gate.
actual="$(ZIG_GLOBAL_CACHE_DIR="$fetch_root/cache" "$zig_bin" fetch "$pin")"
[[ "$actual" == "$hash" ]] || { echo "Pinned IDL hash mismatch: $actual" >&2; exit 1; }
source_root="$(find "$fetch_root/cache/tmp" -type f -path '*/src/root.zig' -print -quit)"
[[ -n "$source_root" ]] || { echo "zig fetch did not produce koko-idl/src/root.zig" >&2; exit 1; }
pkg="$(dirname "$(dirname "$source_root")")"
[[ -f "$pkg/src/main.zig" && -f "$pkg/src/root.zig" ]] || {
  echo "Fetched koko-idl package is incomplete: $pkg" >&2
  exit 1
}

"$zig_bin" build-exe --dep koko_idl -Mroot="$pkg/src/main.zig" -Mkoko_idl="$pkg/src/root.zig" -femit-bin="$tmp/koko-idl"
"$tmp/koko-idl" check compatibility/fixtures/webidl/koko-idl-smoke.idl
"$tmp/koko-idl" generate-bindings --runtime-import koko_idl_binding compatibility/fixtures/webidl/koko-idl-smoke.idl "$tmp/generated.zig"
"$tmp/koko-idl" generate-bindings --runtime-import koko_idl_binding compatibility/fixtures/webidl/koko-idl-smoke.idl "$tmp/generated-again.zig"
cmp "$tmp/generated.zig" "$tmp/generated-again.zig"
for mode in Debug ReleaseSafe; do
  "$zig_bin" test -O "$mode" --dep generated --dep koko_idl -Mroot=compatibility/fixtures/webidl/generated_abi_test.zig \
    --dep koko_idl_binding -Mgenerated="$tmp/generated.zig" \
    --dep koko_idl -Mkoko_idl_binding=src/core/js/koko_idl_binding.zig \
    -Mkoko_idl="$pkg/src/root.zig"
done
