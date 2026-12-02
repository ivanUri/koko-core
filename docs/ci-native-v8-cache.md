# Native quality CI: V8 archive cache

The macOS arm64 Quality job retains the original Debug runtime checks and uses
a separate source-build step for V8 14.0.365.4. On a cold run it compiles the
wrapper with the same Debug GN profile (pointer compression on, ASAN/TSAN and
sandbox off), records a SHA-256 ABI sidecar, and saves just the archive,
profile args.gn and sidecar before compiling Koko. The V8 source checkout and
Ninja objects are not cached.

The cache key includes the wrapper Git tree, the cache producer and verifier
scripts, platform, architecture, Xcode/SDK/clang and Zig versions. No prefix
restore is permitted: a changed native profile must build a fresh archive.
Both check and test use strict prebuilt verification and disable legacy shim
fallbacks. On a cache miss the job permits up to 180 minutes; ordinary Zig
cache capacity is 4096 MiB. Failure to save the cache is non-blocking, but
archive verification, compile and test remain mandatory.

The cache is an optimization, not a release artifact. Do not accept untrusted
external prebuilt libraries or manually re-record a failing checksum.
If a cache entry is corrupt, delete its exact GitHub Actions cache entry and
rerun. The benchmark and release workflows are unchanged.

Acceptance: cold Quality run completes V8 and saves an archive, a second run
with identical V8 inputs restores the same cache and skips source build,
and both runs execute the native compile and deterministic tests. Check
the cache-hit output and elapsed step durations before claiming speedups.
