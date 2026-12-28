# Koko Core — Dependency Reuse & Duplication Audit

**Ngày:** 2026-12-09  
**Phạm vi:** source audit trên nhánh `feature/webidl2-compiler-p0`, snapshot `94e07e225761d8e2685a5f6c13494f74076ef3f4`.  
**Mục tiêu:** giảm code thuật toán tự viết bằng cách tái sử dụng dependency hiện có, không thay đổi kiến trúc DOM/lifecycle và không tăng dependency tùy tiện.

## 1. Kết luận

URL không phải trường hợp duy nhất. Hai đường thuật toán rõ nhất tiếp theo là DOM selector parsing/matching (Zig so với Servo selectors đã có trong Stylo) và media query (Zig matchMedia so với Stylo). CSSOM declaration parsing/validation/serialization cũng còn song song với Stylo; Canvas text vẫn dùng heuristic thay vì Parley. IDNA và UTF-8 form-urlencoding có backend/thư viện chức năng chồng lấn trong graph URL.

Không đồng nhất "trùng chức năng" với "xóa được file". Các file adapter, object model, lifecycle, DOM traversal, caching, tests và policy vẫn cần. Không đề xuất thay thế tất cả bằng Rust hoặc tạo thêm DOM tree.

| Ưu tiên | Nhóm | Kết luận static audit | Quyết định |
|---|---|---|---|
| P0 | URL | Trùng thuật toán rõ ràng | Mở bridge rust-url trước |
| P0 | DOM selectors | Hai parser/matcher đang dùng trong hai đường runtime | Mở Servo selector query bridge |
| P0 | CSS.supports / declaration validation | Stub và parser grammar gần chức năng Stylo | Dùng specified-property parser hiện có, bổ sung supports parser |
| P0 | matchMedia / CSS media queries | Hai đường đánh giá media | Dùng cùng device/context và Stylo evaluator |
| P1 | CSSOM tokenization, parsing, serialization | Trùng phần grammar, không trùng CSSOM object semantics | Migrate theo từng loại declaration/rule |
| P1 | Canvas text metrics | Heuristic riêng dù Parley đang shape/measure layout | Shared font/measurement backend |
| P1 | IDNA + URL/form encoding | Backend/algorithm overlap trong URL family | Hợp nhất theo URL migration; giữ legacy charset |
| P2 | Stylo → Taffy property projection | Parse lại serialized computed CSS | Tối ưu typed projection, không bỏ layout adapter |
| Giữ | HTML/XML, TextDecoder, layout, WebCrypto, PNG | Đã gọi dependency hoặc khác abstraction | Không viết lại |
| Nghiên cứu riêng | XPath, MIME, Canvas raster, SVG, PSL | Chưa chứng minh dependency hiện có thay thế hoàn toàn | Không gắn nhãn redundant |

**Không có runtime benchmark mới, chưa chạy native build, WPT, cargo tree hoặc linker map trong đợt này.** Mọi số dòng dưới đây là số dòng source (gồm test, comment, object model); không phải số dòng có thể xóa. Không dùng chúng để tính % tiết kiệm chính xác.

## 2. Dependency inventory đã xác minh

Nguồn: [build.zig.zon](../build.zig.zon), [Cargo.toml](../src/core/layout/Cargo.toml), [Cargo.lock](../src/core/layout/Cargo.lock).

Rust archive `koko_layout` là staticlib gom layout, HTML và Stylo bridge. Các phiên bản dưới đây là **lockfile của snapshot**, không phải phiên bản mới nhất upstream.

| Dependency | Version khóa | Vai trò |
|---|---|---|
| url | 2.5.9 | WHATWG URL |
| idna | 1.1.0 | IDNA trong Rust URL graph |
| form_urlencoded | 1.2.3 | UTF-8 form encoding/decoding |
| percent-encoding | 2.3.2 | Percent encoding |
| selectors | 0.43.0 | Servo selector parser/matcher |
| cssparser | 0.38.0 | CSS Syntax tokenizer/parser |
| stylo | git 0ab78ce95162eca027c874b505b505ef17a85ac8 | CSS properties, cascade, selectors, media |
| taffy | 0.16.0 | Layout |
| parley / fontique | 0.13.0 / 0.13.0 | Text layout, font discovery |
| skrifa | 0.49.0 | Font parsing/metrics |
| icu_normalizer / icu_properties / icu_segmenter | 2.3.0 | Unicode algorithms |
| encoding_rs | 0.8.44 | Encoding |
| euclid / app_units | 0.22.14 / 0.7.8 | Geometry/unit types |

Lockfile presence không đồng nghĩa API đã export hoặc code chắc chắn còn trong binary sau LTO. Nếu cần gọi transitive crate trực tiếp, khai báo direct dependency phù hợp lock và review feature/license, không tự ý upgrade toàn graph.

Các dependency C có sẵn: libcurl, BoringSSL, nghttp2, zlib, Brotli, SQLite, libidn2 2.3.8, usrsctp; V8 wrapper vendored. Không thêm Ada, ICU4C, libxml2 hoặc rasterizer mới vào scope audit này.

## 3. P0 — URL, IDNA và form encoding (baseline)

### Evidence

- [browser/URL.zig](../src/core/browser/URL.zig) — 3,354 dòng. resolve L98; IPv4 L687–800; IPv6 L836–985; canonicalizeFileHref L1074; canonicalizeHref L1132; canParse L1411; getOrigin L1882; setters L1984–2210.
- [webapi/URL.zig](../src/core/webapi/modules/url/URL.zig) — 389 dòng; gọi U.canParse, U.resolve, U.set*.
- [URLSearchParams.zig](../src/core/webapi/modules/net/URLSearchParams.zig) — 381 dòng; paramsFromString L320 gọi KeyValueList.
- [Stylo lib.rs](../src/core/stylo/lib.rs#L235) sử dụng url::Url::parse("about:blank") cho UrlExtraData, không phải shared Zig URL backend.
- [idna.zig](../src/support/sys/idna.zig) — 112 dòng; idn2_to_ascii_8z L42; toAscii L67 có fallback cho hostname Unicode. Rust url sử dụng idna riêng.
- [KeyValueList.zig](../src/core/webapi/modules/dom/KeyValueList.zig) — 872 dòng; fromUrlEncodedString L246; percentDecodeField L285; urlEncode L414; UTF-8 L489, legacy L511.

### Hướng refactor

1. Thêm module URL bridge vào archive Rust hiện có; input/output ptr+len, status explicit, caller-owned output. Dùng url::Url parse/join, getters và setters; giữ nguyên public API Zig trong migration.
2. So sánh parser độc lập với WPT urltestdata.json, setters_tests.json, IDNA, urlencoded-parser; sau đó integration URL/Location/Anchor/Fetch/Worker.
3. Tách UTF-8 form encoding để dùng form_urlencoded; không dùng mặc định cho form legacy encoding, NCR fallback, CRLF normalization hoặc raw network bytes.
4. Review mọi caller libidn2 trước khi bỏ dependency; so sánh IDNA UTS46, forbidden host code points và IPv4 edge cases; không dùng hai backend fallback âm thầm.
5. Chỉ xóa thuật toán cũ khi parity/performance đạt. Giữ Zig document encoding, Blob URL registry, origin security policy, URLSearchParams live identity, allocation và navigation semantics. Không coi Url::set_host là thay thế 1:1 cho mọi DOM setter.

## 4. P0 — DOM Selector Engine: phát hiện lớn nhất sau URL

### Evidence: xác nhận hai đường thuật toán

| File Zig | Dòng | Chức năng |
|---|---:|---|
| [selector/Parser.zig](../src/core/webapi/modules/selector/Parser.zig) | 1,793 | parseList, parse, pseudoClass, nth, escapes, attributes |
| [selector/List.zig](../src/core/webapi/modules/selector/List.zig) | 983 | matchSegments, matchDescendant/Child/Sibling, matchesAttribute, matchesPseudoClass, :has |
| [selector/Selector.zig](../src/core/webapi/modules/selector/Selector.zig) | 449 | DOM query APIs, AST, serialization |
| **Tổng phạm vi file** | **3,225** | Không phải số dòng chắc chắn xóa được |

Call chain đã đọc:
- Selector.zig L32–35 querySelector → Frame.parseSelectorCached.
- L38–52 querySelectorAll → Parser.parseList; result được lưu trong frame arena.
- L66–95 matches / matchesWithScope → List.matches.
- [Frame.zig L314–334](../src/core/browser/Frame.zig#L314) cache AST Zig với giới hạn kích thước/lifetime.
- [browser/selector/SelectorEngine.zig](../src/core/browser/selector/SelectorEngine.zig) — 273 dòng, sử dụng selector API để điều phối query xuyên frame; **không phải parser dư thừa**.
- [stylo/dom_adapter.rs L451](../src/core/stylo/dom_adapter.rs#L451) đã implement SelectorsElement cho KokoElement (parent, sibling, attrs, namespace, pseudo).
- [stylo/lib.rs L214–218](../src/core/stylo/lib.rs#L214) bật Stylo :has và nth-child-of; Servo matcher hiện dùng trong CSS.

### Đề xuất

Dùng adapter DOM callback hiện có để parse/match selector theo chế độ DOM query; không xây cây HTML Rust riêng. Mở C ABI parse/compile + query/match batch (ưu tiên tránh FFI mỗi node/mỗi selector). Cache compiled selector theo realm, parse context, namespaces/quirks; giải phóng khi navigation. Giữ Zig NodeList static snapshot, DOM tree order, dedup, query scope, cross-frame policy, class/id index nếu có lợi.

**Rủi ro cần chứng minh:** Stylo adapter đang có giả định NoQuirks và một số pseudo/state hooks chưa đầy đủ (dom_adapter.rs L325, L659, L923). CSS matching context không tự động giống DOM query: :scope, shadow boundaries, relative selector, :visited privacy, namespaces, detached roots, invalid syntax. Không dùng computed-style traversal để trả kết quả query. Cần read-only matching mode, không mutation style flags ngoài ý muốn.

**Gate:** WPT dom/nodes ParentNode-querySelector/querySelectorAll, Element-matches/closest, CSS selectors :has/:nth-child/:scope, XML/SVG namespace, shadow/detached tree, invalid syntax; benchmark query nhanh theo ID/class + complex selector, nhiều query cache hit và navigation teardown. Xóa Parser/List matching algorithms từng nhóm khi tất cả caller migrate; giữ lớp result/ownership.

## 5. P0/P1 — CSSOM parser, validation và serialization

### Evidence

| File | Dòng | Phần đang trùng |
|---|---:|---|
| [browser/css/Tokenizer.zig](../src/core/browser/css/Tokenizer.zig) | 958 | CSS tokenization |
| [browser/css/Parser.zig](../src/core/browser/css/Parser.zig) | 504 | declaration list, stylesheet rules |
| [CSSStyleDeclaration.zig](../src/core/webapi/modules/css/CSSStyleDeclaration.zig) | 1,318 | property validation/canonicalization, shorthand |
| [CSSStyleSheet.zig](../src/core/webapi/modules/css/CSSStyleSheet.zig) | 433 | parse rule text |
| **Tổng phạm vi file** | **3,213** | Bao gồm CSSOM object code, tests |

- CSSStyleDeclaration L81, L565: CssParser.parseDeclarationsList.
- L316–375: setPropertyImpl → isValidDeclaration chỉ kiểm tra token/bracket, known name; normalizePropertyValue tự canonicalize.
- L625, L671–710: shorthand và rgb/anchor canonicalization thủ công.
- CSSStyleSheet L266–269, L365–369: insertRule/replaceSync dùng Parser.parseStylesheet, sau đó notify Stylo.
- [CSS.zig L147–151](../src/core/webapi/modules/css/CSS.zig#L147): CSS.supports bỏ qua args và luôn true. Đây là **stub**, không phải duplicate implementation hoàn chỉnh. L23–45 valueMatchesSyntax là validation thủ công.
- [Stylo lib.rs L978–1026](../src/core/stylo/lib.rs#L978): đã có serialize_specified_property, PropertyId::parse_enabled_for_all_content + parse_style_attribute + property_value_to_css. Export C ABI L1417.
- [style_engine/abi.zig L195–217](../src/core/browser/style_engine/abi.zig#L195): function table chưa có specified-property field; StyleEngine.zig chưa có wrapper tương ứng. Có sẵn primitive Rust nhưng chưa nối vào đường setProperty đã đọc.
- [docs/stylo-integration.md](stylo-integration.md): computed style đã thuộc Stylo, handwritten cascade đã rời runtime. CSSOM object behavior vẫn ở Zig. **Không xóa/viết lại computed-style engine.**

### Đề xuất

P0 nhỏ: wire specified-property validation/serialization với đúng document base URL, quirks, feature flags và error mapping. ABI version bump nếu đổi function table. CSS.supports cần parser cho cả (property,value) và supports condition (selector(), boolean combinations, etc.); không dùng luôn serialize đơn property để thay toàn bộ supports. Không báo true cho grammar/chức năng không hỗ trợ.

P1: bridge cssparser/Stylo declaration list + stylesheet parsed metadata; giữ Zig CSSRule prototypes, parent links, live CSSRuleList/MediaList, mutation invalidation, origin-clean/security. Dùng batch API, không roundtrip token-by-token. Chỉ xóa Zig tokenizer khi tất cả consumers (kể cả custom properties, rule subclasses) đã thay.

**Gate:** WPT css/cssom (setProperty, cssText, shorthand, priorities, insertRule/deleteRule, CSS.supports), CSS Variables, @supports, custom-property grammar, stylesheet base URL, CSSOM object identity; kiểm tra computed style trước/sau mutation. Không dựa vào lịch sử pass để tuyên bố bản refactor pass.

## 6. P0 — Media query engine

- [MediaQueryEval.zig](../src/core/webapi/modules/css/MediaQueryEval.zig) — 508 dòng: matches L64; featureBoolean L248; matchValue L269; parseLength L382; resolution L394; logical/numeric comparisons.
- [MediaQueryList.zig](../src/core/webapi/modules/css/MediaQueryList.zig) — 106 dòng: getMatches L45–60 dựng Viewport từ identity profile rồi gọi MediaQueryEval.matches.
- Stylo đã xử lý stylesheet media evaluation theo docs/stylo-integration.md. Kết quả matchMedia() và @media hiện có thể khác vì hai parser/evaluator. Chưa chứng minh parity của mọi feature.

**Đề xuất:** export media query parse/evaluate/serialize từ Stylo, dùng cùng device snapshot với CSS cascade (viewport != screen, DPR, color scheme, media type, resolution). Giữ MediaQueryList identity, events/listeners, resize invalidation, lifecycle Zig. Không thêm fake device values chỉ để qua test.

**Gate:** test cùng query trong @media và matchMedia trên viewport/device changes; invalid query, comma/not/and/or, range syntax, prefers-color-scheme, resolution và onchange. Sau parity loại bỏ MediaQueryEval nếu không còn caller.

## 7. P1 — Canvas text measurement / font handling

- [canvas/TextMetrics.zig](../src/core/webapi/modules/canvas/TextMetrics.zig) — 384 dòng: init L41–71 dùng MeasureTextIntelligent.lookup, nếu không có thì estimateTextWidth; L133–172 dùng heuristic font_size*0.52 và tỷ lệ ký tự/byte.
- [CanvasRenderingContext2D.zig](../src/core/webapi/modules/canvas/CanvasRenderingContext2D.zig) — 605 dòng: measureText L370–371 → TextMetrics.init; rasterizeText L374 và drawGlyph L451.
- [stylo/parley_adapter.rs](../src/core/stylo/parley_adapter.rs) — 883 dòng; measure_with_parley L677 dùng FontContext/LayoutContext.
- [layout/lib.rs L1460–1507](../src/core/layout/lib.rs#L1460): Taffy compute_layout_with_measure gọi Parley, có text-measure cache.

Đây là **functional overlap/approximation**, không phải hai text engines đầy đủ. Layout đã dùng Parley, Canvas text chưa dùng cùng backend. Heuristic byte-based width không tương đương shaping/ligature/combining/BiDi.

Đề xuất shared measurement bridge dùng Parley/fontique/skrifa đã có; typed font style, actual glyph advances, bounding metrics, baseline, no-wrap Canvas semantics. Giữ TextMetrics Web API, canvas state, maxWidth behavior và memory ownership; thống nhất font inventory/loading theo session. Rasterization glyph thật là việc riêng: Parley layout không phải complete Canvas rasterizer. Không mở rộng giả lập fingerprint làm tiêu chí correctness.

**Gate:** WPT canvas text metrics, ASCII/CJK/Việt/Arabic/emoji, combining marks, kerning, ligature, fallback fonts, font-load invalidation; đo width/layout cùng font file xác định, benchmark cache. Chưa chứng minh estimateLayoutTextWidth còn caller ngoài TextMetrics; kiểm tra trước xóa.

## 8. P2 — Stylo → Taffy typed projection (tối ưu, không phải duplicate engine)

- [taffy_mapping.rs](../src/core/stylo/taffy_mapping.rs) — 859 dòng: parse_display L440, parse_length L500, parse_grid_track L715, parse_flex_direction L613, split_top_level L755.
- [LayoutEngine.zig](../src/core/layout/LayoutEngine.zig) — 388 dòng: setComputedStyle L262–295 chuyển property string qua ABI.
- [Frame.zig L1445–1464](../src/core/browser/Frame.zig#L1445) compute + snapshotAbsolute lấy kết quả Rust; [layout/lib.rs L1460](../src/core/layout/lib.rs#L1460) gọi Taffy thật.

Có serialization/reparse các computed values đã được Stylo parse; có thể giảm CPU/alloc/bridge bytes bằng typed computed-style projection. Taffy không tự hiểu toàn bộ CSS semantics, adapter mapping vẫn phải tồn tại. Ưu tiên đo ffi_calls, copied_bytes, parse time, projection cache trước. Giữ dirty generations, geometry snapshots, inline formatting, DOM identity. Không kết luận còn legacy layout engine thứ hai từ kích thước Frame.zig.

## 9. Các nhóm không nên refactor chỉ vì nhìn thấy code Zig

| Nhóm | Bằng chứng | Kết luận |
|---|---|---|
| HTML/XML parser | [Parser.zig](../src/core/parser/Parser.zig) parse/parseXML/fragment qua [html5ever.zig](../src/core/parser/html5ever.zig) FFI; [Rust bridge](../src/core/html5ever/lib.rs) | Đã reuse, callback sink cần giữ |
| TextDecoder | [TextDecoder.zig L159–199](../src/core/webapi/modules/encoding/TextDecoder.zig#L159) gọi encoding_decoder_decode/encoding_decode; Rust dùng encoding_rs | Đã reuse, streaming state/BOM/fatal thuộc Web API; audit lỗi riêng, không thay cả engine |
| Layout | LayoutEngine + Frame compute/snapshot + Taffy | Đã reuse, projection/geometry không phải duplicate layout |
| AES/HMAC/KDF | [AES.zig](../src/core/webapi/modules/crypto/AES.zig) EVP_Encrypt/Decrypt; [HMAC.zig](../src/core/webapi/modules/crypto/HMAC.zig), [KDF.zig](../src/core/webapi/modules/crypto/KDF.zig) libcrypto | Có backend native; kiểm tra từng algorithm/semantics, không thay toàn bộ crypto |
| PNG | [PngEncoder.zig](../src/core/webapi/modules/canvas/PngEncoder.zig) c_stb | Đã có encoder, không viết PNG mới |
| CSS cascade | Stylo docs và computed reads trong CSSStyleDeclaration L255–285 | Đã thay cascade; không khôi phục engine handwritten |

## 10. Các ứng viên cần nghiên cứu thêm (không xác nhận trùng)

- XPath: [Parser.zig](../src/core/xpath/Parser.zig) 954 dòng + [Evaluator.zig](../src/core/xpath/Evaluator.zig) 976 dòng. xml5ever là XML parser, **không phải XPath evaluator**. Cần đánh giá XPath backend có DOM adapter phù hợp, tránh copy cả DOM và mất node identity.
- MIME: [Mime.zig](../src/core/browser/Mime.zig) 824 dòng có parse, sniff, charset prescan. encoding_rs không thực hiện WHATWG MIME sniffing; libcurl content-type header không thay thế thuật toán browser. Không xác nhận có dependency hiện tại thay thế.
- Canvas raster/SVG: Parley không thay Canvas path/stroke/clip/raster; stb PNG không phải renderer. Có thể đánh giá dependency mới sau P0, nhưng ngoài scope reuse-first.
- PSL: [public_suffix_list.zig](../src/data/public_suffix_list.zig) 10,117 dòng chủ yếu **generated data**, không phải 10k dòng handwritten logic. Không đánh giá tiết kiệm code từ số dòng này. Audit wildcard/exception, cookie/site policy, update workflow trước khi cân nhắc libpsl.
- ICU crates trong lock: ứng viên dùng lại cho Unicode segmentation/normalization; chưa xác minh mọi Zig caller hoặc export. Không thay V8 DOMString/WTF-8 bằng Unicode scalar normalization (khác semantics).
- HTTP/scheduler: libcurl/network backend và browser Fetch lifecycle khác nhiệm vụ. Chưa xác nhận có duplicate đáng xóa.
- WebIDL: legacy parser + WebIDL2.js migration là duplicate có chủ đích, đang có audit gate ở PR #15. Chỉ retire parser cũ khi full corpus parity. Native bridge/conversion vẫn cần cho Zig/V8; webidl-conversions chỉ oracle, không phải runtime replacement.

## 11. Thứ tự thực hiện và acceptance gates

| Batch | Phạm vi | Deliverable |
|---|---|---|
| 0 | Baseline current branch | Native build + regression, WPT pinned, cargo tree/features, symbol/link map, binary/RSS/latency |
| 1 | URL | rust-url bridge + parser diff runner; IDNA/query follow-up |
| 2 | CSS.supports / specified property | dùng primitive Rust đã có + test CSSOM |
| 3 | Media queries | một evaluator shared context |
| 4 | DOM selectors | compiled selector bridge + detached/shadow/namespace semantics |
| 5 | CSSOM parsing | migrate declaration/rule families, retire tokenizer khi không còn caller |
| 6 | Canvas text | shared measurement backend |
| 7 | Projection | typed Stylo → Taffy nếu benchmark chứng minh lợi ích |

Gate chung:
1. Đọc AGENTS.md, handoff, current callers; không merge code chưa compile.
2. Pin deps, review license/features/Cargo.lock; dùng archive hiện tại; không thêm crate mới nếu dependency đã có.
3. FFI contract pointer+length, no unwind, ownership explicit, bounded allocation; batch khi cần; không retain borrowed memory.
4. Test đối chứng upstream WPT và Chromium, giữ exception/identity/lifecycle; không hardcode result, không silently fallback.
5. So sánh before/after parser/selector time, RSS, binary size, build time và end-to-end SPA. Mọi regression phải được giải thích.
6. Migration có đường rollback ngắn hạn; xóa legacy chỉ sau callsite migration và test gate. Không duy trì hai engine production dài hạn.
7. Cập nhật file này và checkpoint IDL tương ứng nếu thay conversion, ghi commit + test thật. Đừng lấy số dòng giảm làm KPI duy nhất.

## 12. Nguồn và giới hạn

Nguồn chính là các file repository được đọc tại snapshot đã ghi đầu báo cáo, không dựa vào tên dependency hoặc suy đoán từ kích thước file. Số liệu WPT URL trong báo cáo là dữ liệu lịch sử ngày 2026-07-04, không phải trạng thái hiện tại. Upstream reference: [rust-url](https://github.com/servo/rust-url), [Stylo](https://github.com/servo/stylo), [Parley](https://github.com/linebender/parley), [Taffy](https://github.com/DioxusLabs/taffy), [WPT](https://github.com/web-platform-tests/wpt). Chưa đánh giá release mới/upstream license hoặc binary linkage thực tế trong phiên này.

Đây là static review có trọng tâm, không phải exhaustive dead-code audit trên mọi file/callgraph. Không có phần code nào đã được xóa hoặc dependency nào được thêm bởi báo cáo. Mọi refactor đề xuất cần chạy validation trên máy build Koko.

## 13. Implementation batch 1A — URL Web API parser migration

- Added `src/core/layout/url_backend.rs` to the existing Rust archive and build inputs. No Cargo dependency or lockfile changes.
- Added `src/core/browser/URLBackend.zig` (explicit status, Rust-owned transient Url handle, Zig allocator copy, exactly one free).
- Replaced the duplicated preprocessing/resolution/check path for new URL, URL.canParse, URL.parse and URL.href with the shared rust-url parser. Native signatures retained; JS bindings use USVString and explicit optional base semantics. No parser fallback.
- `webapi/URL.zig` source lines: 389 before, 352 after (including tests and wrappers). The old 3,354-line browser/URL.zig remains for navigation, encoding, setters and getters until those call paths are migrated. This batch does not claim overall source-size reduction; bridge and tests add code.
- Native Rust unit tests and HTML fixture added; JS syntax checked. Zig, Cargo, rustc absent in the authoring environment; GitHub direct clone DNS failed. No native build, Rust test or WPT pass claimed.
- Next: build and run regression, compare URL WPT vectors, then migrate browser/URL.zig standard UTF-8 resolve and remove unreachable helpers. Legacy document encoding, URL setters, blob/security origin and CSS validation remain separately gated. Stylo specified-property parser currently constructs a declaration string and needs proper property-value/context validation before CSSOM migration; not changed in this batch.

### Reference verification (same batch)

- Node.js v22.16.0: 45 reference assertions passed (10 valid URL/base pairs and 5 invalid pairs, each checked through constructor, canParse and parse). This establishes expected JS behavior for the new fixture, not rust-url or Koko runtime results.
- Source inspection at 7d349450b3883a5be5328cdf774cb3ef13eb91a1 confirms four Web API binding entries route to the new backend and the new Rust module is tracked in Zig build inputs.
- Reproduce native tests locally: `cargo test --locked --manifest-path src/core/layout/Cargo.toml url_backend`; `npm run engine:build`; run native regression fixture `regression/rust_url_backend.html` via existing htmlRunner test target. Then execute pinned URL WPT parser/setter/origin/searchParams variants; record failures and performance before deleting legacy navigation code.

## 14. Implementation batch 1B — Core URL resolution

- Standard no-explicit-encoding resolution with absolute bases or absolute input now routes through URLBackend, including strict always_dupe calls. No retry through the old parser on failure.
- Existing relative-path utility, scheme-only base shorthand and explicit document encoding remain on the named resolveLegacy path. This is a deliberate migration boundary, not a claim that the old algorithm is removed.
- Internal canParse now uses rust-url instead of the duplicated fixed 8192-byte buffer, resolve and validation sequence. Its empty-base sentinel remains for internal compatibility; JS bindings retain explicit empty-base rejection.
- Added deterministic native regression cases for encoded dot segments, fragment removal, IPv4 normalization, invalid base/input, and retained legacy relative paths. Native execution pending. Source size 3354 -> 3382 lines; no overall reduction claimed. Next retire explicit encoding path using rust-url encoding override and audit relative-path callers before deleting resolveLegacy.

## 15. Implementation batch 1C — URL component setters

- Verified the locked rust-url v2.5.9 upstream quirks.rs exports all nine browser-specific setters. Replaced handwritten Zig protocol/host/hostname/port/pathname/search/hash/username/password implementations with shared C ABI calls to those functions. Invalid component assignments preserve the original parsed URL; no legacy fallback.
- browser/URL.zig: 3382 -> 3199 lines (includes new regression test). Shared legacy helpers remain for resolver and serialization. Rust/Zig bridge grows to support nine operations; no dependency changes.
- Native build, WPT setters and integration tests pending. Existing native callers with noncanonical or invalid current URLs require verification; USVString conversion of all DOM setters is a separate follow-up. No runtime parity claimed.

## 16. Implementation batch 1D — setter boundary cleanup

- Removed private buildOpaqueUrl helper after confirming no references remain in browser/URL.zig. Source 3199 -> 3184 lines.
- All nine DOM component setters now use explicit USVString conversion before Rust; native signatures retained. Added regression for surrogate replacement, null/undefined conversion, invalid/default ports, Symbol rejection and live searchParams identity. Fixture syntax checked only.
- Kept borrowed-slice getters deliberately: reparsing canonical href and allocating for each getter would add overhead. Origin/security and legacy encoding remain pending; no native test run or full parser deletion claimed.

## 17. Implementation batch 1E — document encoding backend

Standard absolute URL resolution now uses rust-url for explicit UTF-8 and legacy charset labels as well as absent encoding. The legacy query override uses the existing encoding_rs crate, output encoding normalization and NCR fallback supplied by encoding_rs. Unknown labels use UTF-8. No new dependency. Relative utility and scheme-only shorthand remain on resolveLegacy; standalone ensureEncoded callers have not been migrated. Added native expected-value cases for UTF-8 path and Windows-1252 query. The focused Rust backend suite passes 5/5 with `cargo test --locked --manifest-path src/core/layout/Cargo.toml url_backend`; WPT and full legacy encoding vectors remain pending before deleting the old parser. browser/URL.zig 3184 -> 3197 lines; this batch adds bridge/test code rather than claiming net deletion.

## 18. Batch 1F — shared origin, IDNA, form and legacy cleanup

- Origin serialization delegates to rust-url, retaining the blob HTTP(S) restriction and null for opaque/invalid origins. Security caller integration and WPT pending.
- IDNA helper delegates non-ASCII host conversion to rust-url Host::parse; ASCII passthrough retained. libidn2 build dependency not removed pending full link/caller audit.
- Form parser now uses rust-url's re-exported form_urlencoded parser, copying borrowed pair data synchronously. UTF-8 query serialization uses byte_serialize; HTML form CRLF/legacy charset paths retained deliberately. No new crate.
- Legacy processResolved no longer invokes Zig canonicalization; absolute results use Rust, relative utility results stay relative. Removed 28 unreferenced private helpers: sanitizeAuthorityC0, isTabOrNewline, normalizeAuthorityPort, isDefaultPort, serializeOpaqueFragment, canonicalizeHref, canonicalizeOpaqueHref, serializeOpaquePath, hasExplicitHierarchicalPath, normalizeHostForHref, formatIpv4Address, normalizeHostCodepoints, percentDecodeHostSlice, serializeQueryForHref, serializeFragmentForHref, percentEncodeHost, normalizeIpv6HostForHref, formatIpv6Canonical, readIpv6Hextets, canonicalizeFileHref, normalizeFilePathname, canonicalizeSchemeSlashHref, shortenPathname, segmentIsDot, segmentIsDotDot, getSearchSerialized, getHashSerialized, buildUrlWithUserInfo. The follow-up cleanup also removed the unused absolute-input helper, manual URL validator and its IPv4/IPv6/host validation chain; no in-repository callers remained. Relative resolver and standalone ensureEncoded remain, as do public compatibility helpers and tests. Full legacy deletion is not claimed.
- Source lines (including tests): browser URL 3197 -> 2583 in this batch; current URL.zig is 2043 lines after the follow-up cleanup. KeyValueList 872 -> 802; IDNA 112 -> 63. Canonical component ranges now come from rust-url and Zig getters borrow those ranges without allocating; legacy/noncanonical inputs retain a compatibility fallback. The focused Rust ABI suite passes 6/6, covering component ranges, callback ownership, origin/IDNA, form pairs, setters and legacy encoding. The URL-filtered native test reaches the URL bridge but the overall test compile remains blocked by pre-existing errors in `Event.zig` and `Frame.zig`; WPT and security regression remain pending.

## 19. Batch 2A — Stylo CSS validation

- CSS.supports no longer returns true unconditionally. Both condition and property/value paths delegate to the pinned Stylo grammar. CSSStyleDeclaration validation shares the same single-declaration parser; removed the Zig token-depth validation loop. Existing normalization, mutation and property access remain.
- Promoted already locked cssparser 0.38.0 to direct dependency; no new package version. Shared Stylo feature initialization used by both engines. CSSStyleDeclaration 1318 -> 1295 lines.
- Native compile and fixture execution pending; JS fixture syntax checked. Current validation context is author/no-quirks/about:blank; document-specific URL/quirks and custom property edge cases require verification. CSS.supports optional null conversion remains separate.
- Media migration blocked on shared device snapshot: StylistStore currently hardcodes 1280x720, DPR 1, light scheme while matchMedia reads frame identity. Do not replace evaluator with a mismatched device. Next wire a shared device configuration into StylistStore and matchMedia, then retire Zig evaluator.

## Batch 2B — Frame media snapshot

Frame.mediaDevice uses windowProfile (including iframe and CDP emulation), devicePixelRatio, screen profile and color preference. Stylesheet preparation compares the snapshot and rebuilds all scoped Stylo stores when changed, avoiding reuse of stale cascade data. Rust retains a pending device for the next stylesheet replacement. matchMedia remains on the existing evaluator until the shared evaluation API is wired. Native build and viewport regression pending; verify ABI return type, device pixel units, layout invalidation and failed replacement retry. No claim of full migration.
