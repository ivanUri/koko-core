#!/usr/bin/env bash
# Run the same generated ABI gate as build.zig without configuring unrelated
# native browser dependencies (V8, networking, Rust). This is not a V8 test.
set -euo pipefail
cd "$(dirname "$0")/.."
zig_bin="${ZIG:-zig}"
pin="$(sed -n 's/.*\.url = "\(git+https:\/\/github.com\/ivanUri\/koko-idl#[0-9a-f]*\)".*/\1/p' build.zig.zon)"
hash="$(sed -n 's/.*\.hash = "\(koko_idl-[^"]*\)".*/\1/p' build.zig.zon)"
[[ -n "$pin" && -n "$hash" ]]
pkg="zig-pkg/$hash"
if [[ ! -f "$pkg/src/root.zig" ]]; then
  actual="$("$zig_bin" fetch "$pin")"
  [[ "$actual" == "$hash" ]] || { echo "Pinned IDL hash mismatch: $actual" >&2; exit 1; }
fi
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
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
