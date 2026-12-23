# Live generated binding evidence

Core commit: `ad676abd`

The Core native suite executed these real V8 regressions:

- `V8 migration: generated koko-idl binding executes through Core` — `KokoIdlSmoke`.
- `V8 migration: generated TextEncoder binding executes through Core` — generated constructor, string conversion and typed-array result.
- generated binding brand checks reject forged receivers before native conversion in the bounded pilot.

The same `zig build test` run completed `953/953` tests with `124` skips. This does not establish that all registered Web APIs use generated bindings.
