#!/usr/bin/env bash
# Build and verify only the exact V8 archive used by native Debug CI.
set -euo pipefail

root="$(git rev-parse --show-toplevel)"
profile="$root/.ci-v8/profile"
archive="$profile/obj/zig/libc_v8.a"
action="${1:?expected key, build or verify}"

case "$action" in
  key)
    # Include compiler/SDK versions and all wrapper inputs, not Koko Core edits.
    fingerprint="$(
      {
        uname -s
        uname -m
        xcodebuild -version
        xcrun --sdk macosx --show-sdk-version
        xcrun clang --version
        zig version
        git -C "$root" rev-parse HEAD:vendor/v8-wrapper
        git -C "$root" rev-parse HEAD:scripts/v8-prebuilt-profile.mjs
        git -C "$root" rev-parse HEAD:scripts/ci-v8-cache.sh
      } | shasum -a 256 | awk '{print $1}'
    )"
    printf 'koko-v8-macos-arm64-debug-pc1-asan0-tsan0-v1-%s\n' "$fingerprint"
    ;;
  build)
    # Keep the large checkout and intermediate objects out of the saved cache.
    source_root="$(mktemp -d "${RUNNER_TEMP:-${TMPDIR:-/tmp}}/koko-v8.XXXXXX")"
    (
      cd "$root/vendor/v8-wrapper"
      zig build build-v8 -Doptimize=Debug -Dsymbol_level=1 \
        -Dis_asan=false -Dis_tsan=false -Dv8_enable_sandbox=false \
        -Dv8_enable_pointer_compression=true -Dinspector_subtype=false \
        -Dcache_root="$source_root"
    )
    archives=()
    while IFS= read -r candidate; do
      archives+=("$candidate")
    done < <(find "$source_root" -type f -path '*/out/macos/debug_*/obj/zig/libc_v8.a')
    if [[ "${#archives[@]}" -ne 1 ]]; then
      echo "Expected exactly one V8 Debug archive, got ${#archives[@]}" >&2
      exit 1
    fi
    built="${archives[0]}"
    built_profile="$(dirname "$(dirname "$(dirname "$built")")")"
    test -s "$built"
    for setting in is_debug=true symbol_level=1 is_asan=false is_tsan=false v8_enable_sandbox=false v8_enable_pointer_compression=true; do
      name="${setting%%=*}"
      value="${setting#*=}"
      grep -Eq "^${name}[[:space:]]*=[[:space:]]*${value}[[:space:]]*$" "$built_profile/args.gn"
    done
    mkdir -p "$(dirname "$archive")"
    cp "$built_profile/args.gn" "$profile/args.gn"
    mv "$built" "$archive"
    node "$root/scripts/v8-prebuilt-profile.mjs" record "$archive" - macos aarch64 Debug true false false
    # The source tree was created by this invocation only.
    rm -rf -- "$source_root"
    ;;
  verify)
    test -s "$archive"
    test -s "$profile/args.gn"
    node "$root/scripts/v8-prebuilt-profile.mjs" verify "$archive" - macos aarch64 Debug true false false
    ;;
  *)
    echo "Unknown V8 cache action: $action" >&2
    exit 2
    ;;
esac
