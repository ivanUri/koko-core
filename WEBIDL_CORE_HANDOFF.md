# Koko WebIDL Core — Context, progress and handoff

> Tài liệu chuyển giao giữa các phiên ChatGPT/Codex. Đọc file này trước khi tiếp tục. Cập nhật sau mỗi batch; trạng thái **code written** không đồng nghĩa **verified**.

## 1. Bối cảnh và mục tiêu

- Repository: https://github.com/ivanUri/koko-core
- Koko là browser runtime headless AI-native, phát triển từ Lightpanda. Zig giữ quyền sở hữu DOM, realm, lifecycle, scheduler, navigation, resource loading; V8 thực thi JavaScript; thư viện Rust/C/C++ hỗ trợ các thuật toán phù hợp.
- Mục tiêu sản phẩm: crawl, hiểu nội dung và tương tác với web/SPA ở quy mô lớn; không chạy đua triển khai mọi API của Chromium.
- Vấn đề: số lượng Web API rất lớn. Một người phát triển không nên tự viết tokenizer/parser, boilerplate bindings và toàn bộ test. Chủ dự án yêu cầu tận dụng thư viện và test cộng đồng đã được chứng minh.
- Quyết định: mở rộng generator và Bridge/Caller hiện có, không xây engine DOM thứ hai, không fork toàn bộ Blink/Gecko compiler, không đưa Node.js vào binary runtime.
- Ưu tiên từ chủ dự án: **thay đổi thực sự trong src/core**, không chỉ báo cáo coverage hoặc tooling ngoài runtime. Mỗi batch phải có native consumer và test.
- Nguồn tham chiếu: [WebIDL2.js](https://github.com/w3c/webidl2.js), [WebRef](https://github.com/w3c/webref), [webidl-conversions](https://github.com/jsdom/webidl-conversions), [webidl2js](https://github.com/jsdom/webidl2js), [WPT](https://github.com/web-platform-tests/wpt). Blink/Gecko/Servo/Moli là tham chiếu kiến trúc, không phải dependency runtime mặc định.

## 2. Git và trạng thái xác minh

- Nhánh làm việc hiện tại: `main`.
- Draft PR: https://github.com/ivanUri/koko-core/pull/15
- Core main tại checkpoint này: `7cfaf6e0d9e6437745364c03dec1a9b959cfcade`.
- Commit advanced native core: `4cfde548251660e474cea69868cb0e7bd904f80a`; WPT + threshold integration: `9dda2510d7bc3d89b550182265677a4294cecf07`. Đọc HEAD mới nhất để lấy follow-up fixes.
- WebRef pin: `fbf4756ee9a95eedf4ef55a3286b6f8b1c7d8731`, tree `8c6e2999f447b521d76e501744df82741761393f`.
- Dependency tooling: webidl2@24.5.0, checksum đã đối chiếu với WebRef/GoogleChrome lockfiles. webidl-conversions v8.0.0 (BSD-2-Clause) dùng làm oracle tạo expected values; không phải dependency native.
- Các batch trong checkpoint này đã được push lên `main`. Chưa chạy npm ci, full Node suite hoặc WPT runtime suite trong phiên tác giả; native Zig/V8 build và các regression gate được chạy local. Không dùng GitHub Actions thay thế cho xác minh local khi không cần.
- Không cập nhật coverage baseline, không tuyên bố API verified. Đọc lại git HEAD/PR và kết quả test thực tế trước mọi sửa đổi mới.

## 3. Kiến trúc hiện có

```text
WebRef IDL (immutable pin)
  -> WebIDL2.js parser / AST adapter
  -> inventory schema 5 + resolver + exposure + binding metadata
  -> allowlisted Zig code generator
  -> src/core/webapi/**/JsApi
  -> src/core/js/bridge.zig
  -> Caller.zig -> Local.zig / explicit conversion helpers
  -> V8 + native implementation
```

- `compatibility/webidl/parser.mjs`: legacy parser vẫn mặc định.
- `compatibility/webidl/upstream-parser.mjs`: WebIDL2 AST adapter.
- `compatibility/webidl/audit.mjs`, `audit-model.mjs`: gate so sánh inventory, lock, SPA profiles, annotations.
- `compatibility/bindings/generate.mjs`, `policy.json`: sinh code vào vùng GENERATED của JsApi, kiểm tra IDL pin và drift.
- `src/core/bindings/ApiRegistry.zig`: registry, class ID và prototype chain; không đổi thứ tự tùy tiện vì snapshot.
- `src/core/js/bridge.zig`: constructor, function, accessor, property, interceptor.
- `src/core/js/Caller.zig`: receiver/brand check, argument conversion, native call, exception mapping.
- `src/core/js/Local.zig`: JS/Zig type conversion, struct/dictionary, union probing.
- `src/core/js/Value.zig`, `String.zig`: primitive V8 helpers; legacy Value.toString có hành vi Symbol riêng, không tự động đổi toàn runtime.
- `src/core/webapi/element/html/AttributeReflection.zig`: native content-attribute algorithms; tái sử dụng mutation path thật.

## 4. Những batch đã triển khai

| Batch | Commit | Trạng thái |
|---|---|---|
| P0 WebIDL2 dependency, adapter, migration gate | 065fa7e | Code written; default parser chưa đổi |
| Audit hardening, bảo toàn type annotations | ec8783d | Code written; smoke checks riêng |
| Native HTML reflection | aa802be | Code written; 21 API mới, 31 generated bindings |
| Native integer conversion | fbb6248, a95df75 | Code written; 638 oracle vectors + 4 exact native cases |
| Native string conversion | c31c336 | Code written; 18 input vectors x 4 entry points |
| Native floating-point conversion | d6228a9 | Code written; 96 oracle vectors |
| Handoff ban đầu | e754fe9 | Documentation |
| Native dictionary pilot | 80d00b7, 8b98c59 | Code written; EventInit / CustomEventInit |
| Advanced conversion pilots | 4cfde54 | Code written; sequence, union, overload, callback |
| WPT smoke + threshold union | 9dda251 | Code written; 6 pure JS smoke assertions |

### 4.1 Parser và migration audit

- WebIDL2.js adapter giữ inventory schema hiện tại; không fallback âm thầm khi gặp AST không hỗ trợ.
- So sánh Window, DedicatedWorker, SharedWorker, ServiceWorker; SPA Core/Extended riêng; kiểm tra Git tree, commit và checkout sạch.
- Smoke run đã parse 7 file pinned WebRef: DOM 385, HTML 1600, Fetch 69, Streams 89, URL 27, CSSOM 86, WebIDL 34 member declarations (2290 tổng). Đây không phải full inventory hay runtime conformance.
- Smoke run dùng bundle WPT khai báo version 24.5.0, upstream commit e6d8ab852ec4e76596f6e308eb7f2efc8b613bfd, khác npm tag commit. Không coi đó là xác minh npm package chính xác.
- 6 smoke checks audit/annotations/constant/source line đã chạy trong JS isolate. Full migration audit còn thiếu.

### 4.2 Native HTML reflection

- Policy schema 2 hỗ trợ DOMString, boolean và explicit content attribute aliases; không sinh special semantics giả.
- `Area.zig`: alt, coords, shape, download, noHref (5).
- `TableCell.zig`: headers, abbr, align, axis, height, width, ch, chOff, noWrap, vAlign (10).
- `Table.zig`: align, border, frame, rules, summary, width (6).
- `Script.zig`: chuyển integrity, event, htmlFor sang generated declarations (3 đã có).
- Cộng 7 pilot Anchor/Link: 31 declarations / 6 interfaces. Đối chiếu pinned HTML IDL bằng cả legacy parser và WPT WebIDL2 bundle; source drift 6/6 pass trong smoke check.
- Fixture: `src/browser/tests/regression/generated_html_reflection.html`. Chưa chạy Zig test.
- DOMString reflection helper cũ chưa bảo toàn toàn bộ lone surrogate; không tuyên bố conformance của mọi generated member.

### 4.3 Integer conversion

- `src/core/js/WebIDLInteger.zig`: byte/octet/short/unsigned short/long/unsigned long/long long/unsigned long long, modulo, Clamp, EnforceRange.
- V8 thực hiện ToNumber; native algorithm handles safe-integer bounds cho 64-bit clamp/range, ties-to-even, wrapping.
- Caller opts `webidl_integer_modes` đánh chỉ số theo JS arguments. Null policy entry dùng legacy.
- Consumer: `Blob.slice` dùng hai optional [Clamp] long long, đổi native offsets i32 -> i64; JS null != omitted/undefined.
- 638 expected numeric vectors sinh từ integer exports của webidl-conversions v8.0.0; loại giá trị JS ngoài safe integer range, thêm 4 exact native 64-bit boundary assertions.
- Fixture: `src/browser/tests/regression/blob_webidl_integer.html`.
- Legacy Local integer converter còn tồn tại, có vấn đề 32-bit/64-bit và narrow modulo. Không chuyển toàn bộ tự động khi chưa audit API.

### 4.4 String conversion

- `src/core/js/WebIDLString.zig`: strict ToString, DOMString WTF-8, USVString scalar UTF-8, ByteString Latin-1, LegacyNullToEmptyString.
- `js.zig`/Local: Wtf8String, USVString, ByteString explicit native argument wrappers.
- Consumer: CharacterData.data/appendData/insertData/replaceData; TextEncoder.encode/encodeInto.
- Caller bảo toàn lỗi coercion JsException, TypeError, OutOfMemory thay vì luôn InvalidArgument.
- Fixture `src/browser/tests/regression/webidl_string_conversion.html`: 18 reference inputs, 72 API cases, plus exception checks.
- ByteString backend chưa dùng ở Headers: phải audit raw network bytes, KeyValueList storage, JS output, header validation và constructor conversion trước. Không dùng Latin-1 bytes như UTF-8.
- Legacy Value.toString, generic []u8/slice mapping vẫn giữ. Các DOMString consumer khác cần review dần.

### 4.5 Floating-point conversion

- `src/core/js/WebIDLFloat.zig`: restricted float/double, unrestricted float/double; V8 ToNumber; reject nonfinite/float32 overflow ở restricted, preserve signed zero và nonfinite ở unrestricted.
- `Local.zig`: explicit wrappers, probe không thực thi numeric coercion. `js.zig` export module.
- Consumer: HTMLMediaElement.volume, playbackRate, currentTime thông qua restricted Double wrapper, giữ chữ ký setter native. Không thay đổi unrestricted duration return hoặc toàn bộ f32/f64 legacy.
- 96 numeric reference cases từ webidl-conversions v8.0.0, kiểm tra bit pattern IEEE (NaN kiểm tra isNan).
- Fixture: `src/browser/tests/regression/webidl_float_conversion.html`, kiểm tra audio/video, invalid value, coercion, exception identity và no mutation.
- Media-specific range/playback semantics chưa sửa (ví dụ volume hiện clamp thay vì ném IndexSizeError với giá trị ngoài 0..1). Không coi media API hoàn chỉnh.

### 4.6 Dictionary conversion — pilot

- `src/core/js/WebIDLDictionary.zig`: explicit groups base-to-derived, sorted and checked at comptime, one Get per field, default/required, null/undefined empty, primitive rejection. Initial support limited to boolean and borrowed any; no generic struct rewrite.
- Native consumer: EventInit and CustomEventInit; preserve existing native constructor signatures. CustomEvent detail is borrowed until all getters succeed, then converted to Temp; errdefer releases on native constructor failure.
- Local probe recognizes dictionary without invoking getters. Fixture `src/browser/tests/regression/webidl_dictionary_event.html`, informed by upstream WPT `dom/events/Event-constructors.any.js` and additional local cases.
- At this pilot stage MutationObserverInit was deferred; subsequently implemented in 4cfde54. Other dictionary member types, required member integration tests and native verification remain pending.
- Fixture JavaScript syntax checked using JS Function compilation (not executed against Koko). No Zig compiler in authoring environment (checked `command -v zig`); no native build or test result claimed. Keep PR draft.

### 4.7 Advanced native conversion + WPT smoke (2026-12-09)

- Native batch commit 4cfde54: WebIDLSequence, WebIDLUnion, WebIDLOverload, WebIDLCallback; Local integration, dictionary sequence member support, AbortSignal.any, MutationObserverInit, Select.add/remove, IntersectionObserver callback. Follow-up commit contains IntersectionObserver threshold union integration and WPT tooling.
- Sequence: V8 Symbol.iterator and cached next; conversion once, close on member conversion failure; native call-arena sequence; deep copy when retained. Arbitrary persistent member types, iterator edge cases and reentrancy require native validation.
- Union: explicit interface-or-long and double-or-sequence families; no claim of generic union resolution. Overload: arity-only disjoint effective signatures, actual Select.remove consumer; type-distinguished and variadic overloads pending.
- Callback: borrowed function argument then Temp promotion after all argument conversion, errdefer on failed native creation; MutationObserver/IntersectionObserver. Callback interfaces, callback realm invocation semantics and Promise remain pending.
- Dictionary: MutationObserverInit now converts sequence attributeFilter; IntersectionObserverInit supports current root/rootMargin/threshold subset. delay/scrollMargin/trackVisibility remain unsupported.
- Fixture: src/browser/tests/regression/webidl_advanced_conversion.html, JS syntax checked. WPT: compatibility/wpt/webidl-smoke.json pins WPT commit 8443715216f9912d4269ee388b216f279a308a1f; CDP adapter captures genuine testharness callback; 10 Window test IDs including idlharness. 10/10 corresponding WPT sources checked at pin and Window variants checked; 6 JS smoke assertions passed for status mapping and mocked completion registration. No WPT runtime results yet.
- Local check: Node v22 available; Zig absent; git DNS to github.com failed. No native build or full test run. Do not merge or claim conformance yet.

### 4.8 Koko-IDL executable binding integration (2026-12-18)

- Core commit `1a61c12f`: pins the pushed `koko-idl` boolean-binding commit
  `1a238faf5827dce34d6dbd7dffa839b1c3ff459f` in `build.zig.zon`.
- `webidl-check` is now the parser/semantic validation gate. The separate
  `webidl-bindings-check` gate runs `generate-bindings`, imports the pinned
  `koko_idl` runtime package, and compiles the generated executable binding
  module into the Core graph. The generated smoke fixture includes a boolean
  attribute and a native callback ABI check.
- `src/core/js/WebIDLAdapter.zig` is the first Core-side host adapter. It maps
  borrowed `js.Value` handles, boolean/long/DOMString/object conversions,
  native result conversion, error reporting and an explicit brand-check helper
  onto the engine-neutral `koko-idl` binding host ABI. Handles remain scoped to
  the active V8 callback; no persistence or ownership transfer is claimed.
- Verified locally on Zig 0.17.1/macOS arm64: `zig build test` 951/951 passed
  (123 skipped), `zig build webidl-check` passed, `zig build
  webidl-bindings-check` passed, architecture audit reported 0 new violations,
  `bindings:check` passed, and `compatibility:test` passed 73/73.

### 4.9 Generated binding through Core V8 (2026-12-18)

- Core commit `f58ba1cd`: registers the bounded `KokoIdlSmoke` surface last in
  `ApiRegistry`, preserving all pre-existing class IDs and snapshot order.
- `src/core/webapi/KokoIdlSmoke.zig` uses the generated `make_init`,
  `make_add`, `make_name` and `make_enabled` wrappers from the pinned IDL
  module. Raw V8 callbacks still enter through `Caller`; `WebIDLAdapter`
  supplies borrowed value handles and Core conversions; native state is mapped
  through `TaggedOpaque` and the brand helper runs before native dispatch.
- The fixture
  `src/browser/tests/regression/koko_idl_generated_binding.html` executes a
  real `new KokoIdlSmoke("generated")`, `add(20, 22)`, DOMString getter,
  boolean getter/setter, prototype descriptor check and primitive-receiver
  TypeError check.
- Verified locally: `zig build test` 952/952 passed (124 skipped), generated
  binding gate passed, architecture audit has 0 unresolved registration
  sources, `bindings:check` passed and `compatibility:test` passed 73/73.
- This is an executable registration pilot, not a mass migration. Production
  Web API rollout still needs generated metadata for real interfaces,
  constructor/native ownership policies, broader conversion coverage and WPT
  behavior/idlharness evidence.

### 4.10 Generated TextEncoder production-surface pilot (2026-12-18)

- Core commit `e800ed83` pins `koko-idl` commit `f7e4e757`; the generated
  fixture now includes
  the real Encoding Standard `TextEncoder` surface: constructor, readonly
  `encoding`, `encode(optional USVString)` and `encodeInto(USVString,
  Uint8Array)` with an opaque object-valued result dictionary.
- `src/core/webapi/encoding/TextEncoder.zig` keeps the existing native helpers
  but routes the registered V8 constructor, methods and accessor through the
  generated wrappers. The adapter now supports `USVString`, `Uint8Array`,
  borrowed source values for default handling, and pending JS exception
  preservation.
- `src/browser/tests/regression/text_encoder_generated_binding.html` verifies
  UTF-8 bytes, UTF-16 read counts, descriptor arity, and invalid-receiver
  TypeError. The existing string-conversion regression also passes, including
  `encode(undefined)`, Symbol TypeError and user `toString()` exception
  identity. The full Core suite passes at `953/953` with `124` tests skipped.
- This is a bounded production-surface pilot. Dictionary member generation,
  broad BufferSource coverage, ownership/lifetime policy and upstream WPT
  idlharness evidence remain open before rolling the pattern across API
  groups.

### 4.11 P2 inventory reduction and local runtime evidence (2026-12-18)

- Core commit `087c0aec` refreshes the committed `spa-core` source inventory;
  stale reports that predated existing bindings are gone. The report now has
  `74 MISSING`, `0 PARTIAL` API surfaces and `17 IMPLEMENTED_VERIFIED` entries.
- `compatibility/reports/spa-core/runtime-evidence.json` records a Koko-only
  V8 run with `18/18` behavior cases passing, including all eight composite
  surfaces previously marked partial. This is explicit host-integration
  evidence, not Chromium differential conformance.
- Core commit `572a04bf` fixes the `engine-build` dependency boundary so the
  embedder smoke target receives `koko_idl`, generated bindings and the
  WebSocket module. `npm run engine:build` now compiles successfully.
- Chromium was unavailable on the authoring host; WPT/idlharness and
  Chromium-vs-Koko differential verification remain open. The corresponding
  IDL P2 evidence is recorded at `koko-idl` commits `8d941d7` and `3b79db9`.

## 5. Việc cần làm trước batch tiếp theo — P0 verification

Chạy local trên môi trường Zig/V8 đúng phiên bản của checkout. Đọc AGENTS.md, .zigversion, build.zig và package.json trước khi chọn command.

```sh
git fetch origin
git switch feature/webidl2-compiler-p0
git pull --ff-only origin feature/webidl2-compiler-p0
npm ci
npm run compatibility:test
npm run bindings:check
npm run coverage:init
npm run bindings:verify
npm run webidl:audit -- compatibility/upstream/webref/ed/idl /tmp/koko-webidl-audit.json
```

- Audit exit 0 = projected match, 1 = differences cần review, 2 = error. Output không overwrite; chọn file mới mỗi lần.
- Kiểm tra native numeric helpers độc lập: `zig test src/core/js/WebIDLInteger.zig` và `zig test src/core/js/WebIDLFloat.zig`.
- Format và compile engine theo repo: `npm run engine:build`; chạy native suite bằng `zig build test -Dtest-filter="WebIDL"` sau khi setup đầy đủ V8/dependencies (kiểm tra build options tại checkout), hoặc local CI scripts. Chạy cả các fixture generated reflection, Blob, strings, media, kiểm tra test discovery.
- Chạy `npm run coverage:spa`, `npm run coverage:gate`, so sánh identity với baseline. Không sửa baseline để che lỗi.
- Rà soát kỹ Zig 0.17.x compile-time type info, casts float32 overflow/subnormal/signed zero, error sets, getArgs arity, conversion exception identity, native Blob callers và generated descriptor behavior. Đây là các điểm rủi ro, chưa phải lỗi đã xác nhận.
- Giải quyết các sai khác AST hợp lệ hoặc lỗi adapter; không đổi parser mặc định nếu chưa full gate. Chỉ merge PR sau khi review và native/local test đạt.

## 6. Roadmap Core sau verification

- [x] P0: upstream parser/AST adapter (code only).
- [x] P0: native reflection pilot and extension (code only).
- [x] P0: native integer, string, floating-point conversion helpers (code only).
- [ ] P0: local native compile + tests, full migration audit, fix regressions.
- [x] P1: Dictionary Engine pilot — EventInit/CustomEventInit (code only).
- [x] P1: Dictionary Engine — MutationObserverInit and supported IntersectionObserverInit members (code only).
- [ ] P1: **Dictionary Engine mở rộng** — tiếp tục các IDL member kinds và Fetch RequestInit. WebIDL dictionary: null/undefined empty dictionary; primitive non-object reject; required/default semantics; kế thừa base-to-derived và lexicographic order trong mỗi dictionary; Get mỗi field đúng một lần; inherited getter; preserve JS exceptions. Không áp dụng generic struct conversion mặc định cho mọi internal Zig struct. Dùng explicit IDL metadata/typed wrappers; lấy WPT có sẵn làm test. Sau đó IntersectionObserverInit, Fetch RequestInit.
- [x] P1: Sequence/Iterable pilot — code written, native consumers integrated.
- [ ] P1: Sequence/Iterable verification and expansion — ECMAScript iterator protocol, iterator closing, exception identity, allocation/lifecycle safety, distinguish BufferSource vs sequence. Không coi JS array hoặc variadic là mọi sequence.
- [x] P1: Union/Overload pilot — explicit union families and arity-only overloads (code only).
- [ ] P1: Union/Overload expansion — type distinguishability, required/optional arity, nullable/default, probe không gọi user coercion/getters; tránh convert thử nhiều lần.
- [x] P1: generator sinh executable conversion metadata và native mapping pilot cho boolean, long, DOMString và object; prototype registration vẫn deferred để bảo toàn class IDs/snapshot ordering.
- [ ] P1: migrate selected existing API groups theo WebIDL/WPT evidence; ưu tiên DOM/event/observer/fetch/streams/CSSOM, không tăng phạm vi sang API thiết bị.
- [x] P2: Callback function conversion pilot (code only).
- [ ] P2: Callback interfaces/Promise, realm/lifetime ownership, reentrancy.
- [x] P2: Core build integration gate và engine-neutral V8 adapter pilot (code/build verified).
- [x] P2: Generated binding registration and live JavaScript invocation pilot through `ApiRegistry`/V8; constructor context and generated brand dispatch are covered for the smoke interface.
- [x] P2: bounded production-surface pilot for `TextEncoder`; generated constructor, `USVString`/`Uint8Array` conversion, default handling and JS exception identity are covered through V8.
- [x] P2: refresh stale Core source inventory and record local Koko runtime evidence for the composite WebIDL surfaces.
- [ ] P2: Roll generated registration from the smoke interface into production Web API surfaces with ownership, conversion and WPT evidence.
- [x] P2: pinned Window WPT CDP adapter and smoke manifest (code only).
- [ ] P2: execute upstream WPT idlharness và behavioral suites chạy local, pin nguồn; phân biệt presence, descriptor conformance và behavior.
- [ ] P2: ByteString end-to-end ở Fetch Headers, sau khi audit byte representation.

## 7. Nguyên tắc bắt buộc

1. Tận dụng V8, WebRef, WebIDL2, webidl-conversions, WPT; không tự chế parser/test oracle khi có upstream phù hợp. Check license/pin và không copy engine lớn vào runtime.
2. Zig runtime vẫn là nguồn sự thật cho DOM/lifecycle. Không thêm fake implementation để tăng coverage.
3. Dùng opt-in policy/typed wrapper khi thay đổi conversion; không global rewrite chưa xác minh.
4. Mỗi batch có native consumer, test upstream/đối chứng và regression riêng cho ownership/exception/lifecycle khi cần.
5. Không tuyên bố chạy test hoặc merge khi chưa thực hiện. Không tính source presence là conformance.
6. Không hardcode kết quả runtime để qua WPT. Không sửa baseline chỉ để che regression.
7. Sau mỗi batch cập nhật file này: commit, file, consumer, test thực sự chạy, blocker và next action.

## 8. Prompt mở chat mới

> Đọc repository https://github.com/ivanUri/koko-core, nhánh `main`, file WEBIDL_CORE_HANDOFF.md và commit tích hợp mới nhất. Tiếp tục dự án WebIDL Core theo file handoff; ưu tiên hoàn thiện generated binding registration và live JavaScript regression trên nền adapter đã có. Không tuyên bố end-to-end khi chưa có constructor/method dispatch thật qua V8, brand check và test JS thực thi. Push lên `main` và cập nhật file handoff sau mỗi batch.

## Dependency reuse track

See [docs/DEPENDENCY_REUSE_AUDIT.md](docs/DEPENDENCY_REUSE_AUDIT.md), section 13: first native rust-url migration in same draft PR. URL constructor/statics/href now use existing Rust archive via explicit bridge. Native build/WPT pending; do not remove legacy navigation/encoding helpers before parity. No new dependency added.

## 2026-12-23 — Standalone Koko-IDL ABI upgrade candidate

- Core baseline: `1056533862f8a6d138df84d1807335b20436be35`.
- Compiler/ABI pin: `7c2aa4ba8c40e6121e610827568621819fb5f3a8`.
  Package hash computed from a clean checkout and its Git archive with Zig 0.17.1.
- Keep ApiRegistry ordering and existing native DOM/HTML/JS ownership. The
  existing `KokoIdlSmoke` and `TextEncoder` consumers use the new descriptors:
  UTF-16 DOMString/USVString, numeric policy, explicit default, typed-array view,
  structured result dictionary, and receiver branding before conversion.
  TextEncoder now maps its real host instance to reject forged prototype-only
  receivers; the legacy native encoding entry points remain available.
- `webidl-bindings-check` now runs a generated ABI test rather than compiling a
  lazy unused library. The host compiler uses the build host for cross-target
  generation. `scripts/check-webidl-abi.sh` runs the same fixture against the
  pinned package in Debug and ReleaseSafe without V8 or other native deps.
- Local Linux x86_64, Zig 0.17.1: IDL build PASS; fixture check PASS (3 symbols,
  2 interfaces, 1 dictionary); deterministic generation PASS and pinned
  `scripts/check-webidl-abi.sh` PASS in Debug and ReleaseSafe;
  architecture check reported 0 new boundary violations (3 existing);
  generated reflection drift check PASS (31 approved declarations).
- Full Core `zig build webidl-check webidl-bindings-check` blocked by dependency
  HTTP connection closure (brotli/zlib/nghttp2/curl/libidn2/usrsctp/etc.).
  The repository pins a macOS arm64 V8 archive, not a Linux archive. Live V8
  regression tests are added but not yet executed on this candidate; no browser
  conformance or performance claim is made.
- Remaining boundary: the pinned V8 wrapper does not expose detached/resizable
  ArrayBuffer queries. The current Uint8Array pilot checks identity, range and
  shared backing store; do not advertise complete BufferSource support.
  Additional numeric kinds, descriptor-aware input dictionaries, overload
  selection, callbacks, persistent handles/realm lifecycle and Promise jobs
  remain opt-in future migrations, not implemented by this change.
- Merge gate: native Core build and the real `V8 migration`/WebIDL regression
  suites on a supported V8 profile, then scoped performance checks (especially
  UTF-16 conversion allocations and real TextEncoder branding). Keep the
  independent native implementations for other Web APIs until parity is proven.

## 2026-12-23 — Resumable integration ledger checkpoint

- Core `main` is `b93e40ca` (implementation baseline `ad676abd`); Koko-IDL `main` is `7c2aa4ba8c40e6121e610827568621819fb5f3a8`, exactly matching the Core dependency pin.
- PR #16 is merged. Local ABI gates, generated ABI Debug/ReleaseSafe checks, format, compatibility/binding checks, architecture audit and the full macOS Core/V8 suite pass; the latter reports `953/953` with `124` skipped.
- The real generated-binding pilot covers `KokoIdlSmoke` and `TextEncoder`. It is not evidence that every production Web API has migrated.
- The current SPA inventory has `1204` entries: `17` verified, `1155` unverified, `31` missing and `1` partial. The migration ledger and evidence are in `docs/idl-integration/`.
- Standalone Koko-IDL workflow/build/test pass on the pinned commit, but its workflow reports `697 PASS / 27 UNTESTED` and `strict_ready=false`; no complete WebIDL/browser-conformance claim is made.
- Remaining blockers are detached/resizable BufferSource host capability, post-merge CI confirmation, full WPT/idlharness evidence and ownership/realm proof for broad generated-binding rollout. Legacy parser/converter/generator paths remain until their callers and cleanup are verified.
