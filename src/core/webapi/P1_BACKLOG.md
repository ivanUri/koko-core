# KOKO-CORE P1 backlog

P1 turns the closed structural model into verified runtime behavior.

## Functional binding completion

- Replace runtime fallback stubs with handwritten bindings in domain folders.
- Resolve the 1,007 stub/partial definition gaps in dependency order.
- Implement dictionary conversion, enum validation, typedef conversion,
  callback invocation, overload selection, nullable values, and Promise/error
  propagation.
- Convert each `unverified_members` supplement into an exact signature proof or
  an explicitly documented WebIDL exception.

## Engine and adapter boundaries

- Route browser/frame services through `src/engine/contracts.zig`.
- Keep V8 handles, isolate/context lifecycle, microtasks, promises, exceptions,
  and ownership behind `src/engine/v8_adapter_contracts.zig` and the adapter.
- Add concrete lifecycle, realm, worker, network, storage, security, rendering,
  layout, and resource providers without importing browser implementation types
  into the engine contract layer.

## Context and registration

- Validate Page, DedicatedWorker, SharedWorker, ServiceWorker, and Worklet
  exposure against runtime installation behavior.
- Preserve catalog/class-ID ordering while replacing generated runtime entries
  with verified implementations.
- Add duplicate-name and ownership diagnostics to the regular compatibility
  gate.

## Verification and upstream maintenance

- Run static compatibility reports after every pinned WebRef update.
- Add runtime surface snapshots, differential binding cases, and WPT batches.
- Record browser version, build configuration, feature flags, and upstream
  commit/content hashes for every evidence run.
- Add build, test, benchmark, and CI gates once the runtime migration begins.
