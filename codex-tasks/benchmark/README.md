# Benchmark validation
Source changes: direct-core adds iframe, worker, messaging and shadow fixtures, rotates workload order, defaults to 30 measured and 5 warmup iterations, and records failure evidence without embedding partial HTML in the report. Its fixed `domcontentloaded` + 100 ms settle policy is applied to every workload so asynchronous markers are observed under a reproducible completion contract.

Run `for file in bench/suites/direct-core.mjs bench/common/process-tree.mjs bench/common/live-evidence.mjs; do node --check "$file"; done` and `node --test bench/tests/*.test.mjs bench/common/*.test.mjs`. Build ReleaseFast once; run direct-core at 1000, 10000 and 100000 nodes with explicit output paths:

```sh
node bench/suites/direct-core.mjs --koko-bin zig-out/bin/koko --nodes 1000 --warmup 5 --iterations 30 --settle-ms 100 --output bench-results/direct-core-1k.json
node bench/suites/direct-core.mjs --koko-bin zig-out/bin/koko --nodes 10000 --warmup 5 --iterations 30 --settle-ms 100 --output bench-results/direct-core-10k.json
node bench/suites/direct-core.mjs --koko-bin zig-out/bin/koko --nodes 100000 --warmup 5 --iterations 30 --settle-ms 100 --output bench-results/direct-core-100k.json
```

The report includes the binary SHA-256, fixture contract, completion policy, per-attempt partial-output sizes, and process-tree resource sample counts. A missing sample is reported as unavailable rather than silently treated as zero. Validate asynchronous fixture completion against the adapter wait semantics; do not relax correctness markers. Compare identical fixture versions, host, binary build mode, wait policy and sampling configuration. 100000-node runs are stress tests, not typical pages.
Remaining: native phase timing and structured challenge JSON, environment compatibility gate, persistent-session and concurrent workloads, aggregate process-tree CPU/RSS, WPT and LexBench correctness baseline. Keep external-site outcomes separate from deterministic performance gates; never exclude failures silently. Record actual results and blockers. No CDP expansion.
