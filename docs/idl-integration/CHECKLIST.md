# Koko-IDL integration checklist

Chỉ các mục chưa hoàn thành hoặc chưa có đủ bằng chứng được giữ ở đây. Trạng thái hợp lệ: `TODO`, `IN_PROGRESS`, `BLOCKED`. Khi đạt tiêu chí nghiệm thu, chuyển lịch sử sang `COMPLETED.md` và xóa mục khỏi file này.

## P0 — integration nền tảng

| ID | Module/file | Cũ → đích | Dependency | Test bắt buộc | Nghiệm thu | Trạng thái |
|---|---|---|---|---|---|---|
| CORE-IDL-009 | `src/core/js/WebIDLAdapter.zig`, `WebIDLRuntimeAdapter.zig`, generated bindings, `KokoIdlSmoke`, `TextEncoder` | call-scoped adapter/arena → ownership contract của generated binding + host | caller và persistent-handle audit | `test-idl`, full native suite, failure/reentrancy/realm tests | standalone V8 host gate exists; each production handle still needs terminal release proof on success/error/teardown | IN_PROGRESS |
| CORE-IDL-010 | GitHub Actions/PR #16 | CI result hiện còn stale Format failure → xác nhận workflow trên merge commit | CI rerun hoặc workflow run mới | CI build, ABI, format, native suite | CI xanh trên `ad676abd` hoặc blocker có link/run ID | BLOCKED |

## P1/P2 — primitive, numeric và string

| ID | Module/file | Cũ → đích | Dependency | Test bắt buộc | Nghiệm thu | Trạng thái |
|---|---|---|---|---|---|---|
| CORE-IDL-101..116 | `src/core/js/WebIDLInteger.zig`, `WebIDLFloat.zig`, `Local.zig`, `Value.zig`, `Caller.zig`, `WebIDLAdapter.zig`; `koko-idl/src/conversion.zig` | helper/coercion phân tán → conversion semantics của IDL, V8 chỉ cung cấp ECMAScript coercion | audit từng caller | numeric matrix, clamp/enforce-range, NaN/Infinity/signed-zero, exceptions | mọi caller trong phạm vi dùng một implementation và regression pass | TODO |
| CORE-IDL-201..212 | `WebIDLString.zig`, `String.zig`, `Local.zig`, `CData.zig`, CharacterData/Text/Fetch Headers | string conversion legacy → DOMString/USVString/ByteString của IDL; V8 string primitive giữ nguyên | P1 conversion contract | surrogate, UTF-8/UTF-16/WTF-8, side effect, exception identity, TextEncoder/Headers | không còn thuật toán duplicate và không mất exception identity | TODO |

## P3 — BufferSource và TypedArray

| ID | Module/file | Cũ → đích | Dependency | Test bắt buộc | Nghiệm thu | Trạng thái |
|---|---|---|---|---|---|---|
| CORE-IDL-301..307 | V8 wrapper, `WebIDLAdapter`, Blob/TextEncoder consumers | typed-array checks ad hoc → BufferSource descriptors của IDL | host capability audit | ArrayBuffer/SharedArrayBuffer/DataView/TypedArray matrix | descriptor mapping và range/offset đúng | IN_PROGRESS |
| CORE-IDL-308..310 | pinned V8 wrapper + host capability layer | giả định buffer state → detached/resizable/AllowShared/AllowResizable capability thật | capability APIs của pinned V8 | detached/resizable matrix | không giả định state khi host không đọc được | IN_PROGRESS |
| CORE-IDL-311..316 | Blob/TextEncoder and buffer consumers | copy/release phân tán → ownership contract thống nhất | 301..310 | offset/length/alignment, lifetime, zero-length, cleanup | mỗi consumer có regression và không duplicate conversion | IN_PROGRESS |

## P4 — composite types

| ID | Module/file | Cũ → đích | Dependency | Test bắt buộc | Nghiệm thu | Trạng thái |
|---|---|---|---|---|---|---|
| CORE-IDL-401..414 | `WebIDLDictionary.zig`, Event/CustomEvent, MutationObserver/IntersectionObserver, Fetch | struct conversion/legacy dictionary → descriptor-driven dictionary | IDL dictionary metadata | required/default/null/undefined, inheritance, getter count/order, exception, consumers | caller dùng descriptor; không generic-convert mọi Zig struct | TODO |
| CORE-IDL-420..428 | `WebIDLSequence.zig`, iterable/record/collection consumers | collection helpers rời rạc → IDL sequence/record/FrozenArray/ObservableArray | dictionary and BufferSource distinction | iterator protocol, IteratorClose, order, partial cleanup | conversion và ownership evidence độc lập | TODO |
| CORE-IDL-430..439 | `WebIDLUnion.zig`, `WebIDLOverload.zig`, existing union/overload callers | thử convert/arity ad hoc → distinguishability + effective overload của IDL | composite descriptors | nullable union, optional/variadic, no repeated coercion, exception no-retry | chọn overload trước conversion và không retry user code | TODO |

## P5 — object model, interface, callback

| ID | Module/file | Cũ → đích | Dependency | Test bắt buộc | Nghiệm thu | Trạng thái |
|---|---|---|---|---|---|---|
| CORE-IDL-501..512 | `WebIDLAdapter`, `Caller`, `ApiRegistry`, generated interface metadata | dispatch/brand/descriptor rải rác → generated interface contract; Core giữ native object và class IDs | ApiRegistry ordering audit | brand, cross-realm, constructor/method/attribute/static/special/enum | registration order/class IDs không đổi và receiver check side-effect-free | TODO |
| CORE-IDL-513..520 | `WebIDLCallback.zig`, persistent handles, realm teardown | callback glue ad hoc → callback contract của IDL + V8 persistent ownership | realm/lifecycle contract | callback this/args/result/exception, teardown/cancel, release count | không double-release/use-after-free; callers đã chuyển | TODO |

## P6 — Promise và async

| ID | Module/file | Cũ → đích | Dependency | Test bắt buộc | Nghiệm thu | Trạng thái |
|---|---|---|---|---|---|---|
| CORE-IDL-601..607 | Promise/async adapter, iterator/sequence consumers | async binding glue → IDL contract, V8/Core giữ promise/job semantics | callback and realm ownership | settlement ordering, rejection identity, async iterator/sequence close | cleanup một lần trên error/cancel/completion | TODO |
| CORE-IDL-608..613 | scheduler, microtask, navigation/context teardown | lifecycle assumptions → Core-owned scheduler/realm boundary | 601..607 | thread affinity, microtask, stale realm, teardown | không thêm event loop vào IDL; no stale callback/UAF | TODO |

## P7 — parser, semantic, generator legacy elimination

| ID | Module/file | Cũ → đích | Dependency | Test bắt buộc | Nghiệm thu | Trạng thái |
|---|---|---|---|---|---|---|
| CORE-IDL-701..705 | `compatibility/webidl/`, upstream/reference inventory | legacy parser metadata → Koko-IDL parser/semantic metadata | inventory parity review | parser output, spans/diagnostics, typedef/partial/mixin/includes, exposure/ext attrs | parity reviewed; differences have explicit owner | TODO |
| CORE-IDL-706..709 | `compatibility/bindings/`, `webidl_native.zig`, `koko_idl_binding.zig` | old metadata/codegen → canonical IDL IR and deterministic generator | 701..705 | IR/codegen/golden drift tests | all selected descriptors generated from canonical IR | TODO |
| CORE-IDL-710..717 | legacy callers and compatibility adapters | dual production pipeline → IDL canonical pipeline; reference tools retained for tests | all selected caller migrations | compatibility audit and caller search | no production caller depends on removed parser/resolver/generator | TODO |

## P8 — existing Web API groups

Mỗi nhóm phải được phân rã tiếp theo interface/member thực tế từ source và `ApiRegistry`; không suy đoán denominator.

| ID | Nhóm | Đích | Test bắt buộc | Nghiệm thu | Trạng thái |
|---|---|---|---|---|---|
| CORE-IDL-801 | DOM Core | generated binding + host-owned DOM | native/V8/WPT scope | declaration/native/generated/runtime/cleanup đều có evidence | TODO |
| CORE-IDL-802 | HTML Elements | generated binding + host-owned element behavior | HTML reflection/V8/WPT scope | per-interface/member map | TODO |
| CORE-IDL-803 | Events/EventTarget | dictionary/callback + host dispatch | event/exception/lifecycle | per-member map and cleanup | TODO |
| CORE-IDL-804 | Mutation/other Observers | dictionary/sequence/callback | existing observer fixtures + WPT | per-member map and realm teardown | TODO |
| CORE-IDL-805..807 | URL, Encoding, Blob/File/FileReader | IDL descriptors + host implementations | existing native/V8 fixtures | no loss of active API and verified cleanup | IN_PROGRESS |
| CORE-IDL-808..811 | Fetch/Request/Response/Headers, XHR, Streams, WebSocket | dictionaries, ByteString, Promise/sequence | focused native/V8/WPT | per-interface/member map | TODO |
| CORE-IDL-812..815 | Storage, CSSOM, History/Location/Navigation, Window/Worker/global scopes | generated metadata + host-owned browser semantics | focused native/V8/WPT | per-interface/member map and legacy cleanup | TODO |

## P9 — cleanup, performance, release

| ID | Module/file | Cũ → đích | Dependency | Test bắt buộc | Nghiệm thu | Trạng thái |
|---|---|---|---|---|---|---|
| CORE-IDL-901..908 | whole Core/IDL import and build graph | duplicate/dead wrappers → only verified owner remains; host adapter retained where needed | P1..P8 caller proof | architecture audit, import/caller search, clean build | no unowned duplicate algorithm or circular dependency | TODO |
| CORE-IDL-909..913 | binding dispatch, string/numeric hot paths, migrated APIs | unmeasured → scoped baselines and regression thresholds | stable migrated slice | focused benchmark per hot path | no unexplained significant regression | TODO |
| CORE-IDL-914..918 | native suite, compatibility/WPT, supported platforms, docs, pin | partial release evidence → reproducible release checkpoint | all prior groups | full native, relevant WPT, supported builds, docs, exact pin | release gate and stable dependency recorded | TODO |
