# Koko-IDL standalone evidence

Date: 2026-12-23
Commit: `7c2aa4ba8c40e6121e610827568621819fb5f3a8`

Commands run:

- `python3 conformance/workflow.py next`
- `python3 conformance/workflow.py status`
- `python3 conformance/workflow.py test`
- `zig fmt src`
- `zig build`
- `zig build test`
- `zig build run -- check examples/calculator.idl`

Observed results:

- parser/reference corpus passed;
- example CLI check passed: `valid (1 symbols, 1 interfaces, 0 dictionaries, 0 enums)`;
- conversion, strings, runtime, composite, semantic, IR and codegen suites passed;
- workflow status reports `697 PASS / 27 UNTESTED` and `strict_ready=false`.

This is compiler/runtime-neutral evidence, not a claim of complete browser conformance.
