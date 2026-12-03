#!/usr/bin/env bash
# Use already built binaries; never invoke a source V8 build.
set -euo pipefail
cd "$(dirname "$0")/.."
mode="${1:-smoke}"
out="${2:-bench-results/migration-$(date -u +%Y%m%dT%H%M%SZ)}"
bin="${KOKO_BIN:-zig-out/bin/koko}"
[[ -x "$bin" ]] || { echo "Missing executable: $bin" >&2; exit 2; }
[[ ! -e "$out" ]] || { echo "Refusing to overwrite benchmark evidence: $out" >&2; exit 2; }
mkdir -p "$out"
# build-with-v8 dev builds Debug Core linked to release V8. For A/B, supply
# two binaries built with the same optimization settings, on the same host.
opt="${KOKO_OPTIMIZE:-Debug}"
common=(--baseline koko-cdp --optimize "$opt" --allow-non-release)
run() {
  local executable="$1" label="$2" output="$3"
  shift 3
  node bench/runner.mjs "${common[@]}" --koko-bin "$executable" --koko-label "$label" --output "$output" "$@"
}
case "$mode" in
  smoke)
    run "$bin" candidate "$out/smoke" --quick
    ;;
  stress)
    run "$bin" candidate "$out/long-run" --suite long-run --long-run-warmup 10 --long-run-iterations 1000
    run "$bin" candidate "$out/concurrency" --suite concurrency,idle-memory --density 16,32 --concurrency-warmup 1 --concurrency-iterations 5 --memory-warmup 1 --memory-iterations 5
    run "$bin" candidate "$out/recycle" --suite context-recycle --warmup 5 --iterations 100
    ;;
  compare)
    previous="${3:?Usage: migration-benchmark.sh compare OUTPUT OLD_BINARY}"
    [[ -x "$previous" ]] || { echo "Missing baseline executable: $previous" >&2; exit 2; }
    args=(--suite startup,navigation,session-lifecycle,idle-memory,concurrency,long-run --warmup 5 --iterations 30 --density 1,4,16,32 --long-run-warmup 10 --long-run-iterations 1000)
    run "$previous" baseline "$out/baseline" "${args[@]}"
    run "$bin" candidate "$out/candidate" "${args[@]}"
    baseline=("$out"/baseline/summary/*.json)
    current=("$out"/candidate/summary/*.json)
    [[ ${#baseline[@]} -eq 1 && ${#current[@]} -eq 1 ]]
    node bench/regression-gate.mjs --baseline "${baseline[0]}" --current "${current[0]}" --output "$out/gate" --mode fail --threshold-pct "${KOKO_REGRESSION_THRESHOLD_PCT:-10}"
    ;;
  *) echo "Expected smoke, stress or compare" >&2; exit 2;;
esac
