# Koko Core — generated Web API semantic completion

Tiếp tục hoàn thiện semantic Web API còn được đánh dấu `STUB`/`PARTIAL` trong
Koko Core. Generated WebIDL là surface/bridge; implementation phải nằm ở
canonical handwritten Zig owner và phải hoạt động qua generated binding.

## Mục tiêu

- Giảm số API semantic STUB thật sự, không chỉ đổi marker hoặc làm report đẹp.
- Mỗi vòng hoàn thiện một nhóm API có ownership rõ ràng và có deterministic
  regression test.
- Ưu tiên theo giá trị runtime và dependency fan-out:
  1. `Request`/`Response`/`Headers`/`URLSearchParams` và body/clone/stream.
  2. `ReadableStream` và lifecycle của stream/body.
  3. `Blob`/`File`/`FileReader`/`TextDecoder`.
  4. DOM collections, event targets, form controls và worker messaging.
  5. Các generated APIs khác chỉ sau khi nhóm trên đã có owner/test hoặc có
     blocker cụ thể.

Không triển khai theo hostname/site. Nếu một site làm lộ lỗi, rút ra invariant
chung rồi tạo fixture local.

## Quy tắc kiến trúc

- Đọc `AGENTS.md`, implementation, callers, lifecycle owner và tests trước khi
  sửa.
- Dùng codebase-memory để trace owner/callers/data flow trước patch.
- Không hand-edit hàng loạt `src/core/webapi/generated/` để giả semantic.
  Generated code chỉ được regenerate từ generator/source contract khi cần để
  expose owner thật hoặc sửa lỗi generator.
- Không trả dữ liệu giả, nuốt exception, sleep/retry, magic constant hoặc
  fallback theo site.
- Mỗi resource/handle/arena/stream/task có một owner và terminal release path;
  cover success, error, cancellation, navigation và stale realm.
- Không đánh dấu `implemented`/`verified` nếu chưa có runtime evidence.
- Giữ STUB/unsupported và lý do rõ ràng cho phần chưa làm được.

## Quy trình bắt buộc mỗi vòng

1. Đọc `status_report.json`, generated manifest/worklist và working tree để
   chọn một API/nhóm còn STUB có dependency fan-out cao.
2. Trace generated bridge tới canonical handwritten owner và tất cả callers.
3. Viết fixture deterministic local trước hoặc cùng lúc với implementation.
4. Sửa production Zig owner, không sửa triệu chứng ở CLI/exporter.
5. Chạy focused test; sau đó `test-idl`, `engine-build`, architecture check và
   compatibility/generated contract suite theo batch.
6. Sau khi focused test pass, chạy một integration fetch đơn giản bằng binary
   dev hiện tại:
   `./zig-out/bin/koko fetch https://example.com`.
   Ghi exit code, HTTP status/final URL nếu có, thời gian, kích thước output và
   phân biệt rõ lỗi network/sandbox với lỗi core. Nếu live network bị chặn,
   dùng loopback fixture deterministic và ghi rõ đó là fallback evidence.
7. Chạy benchmark reproducible sau fetch, tối thiểu bằng Core `ReleaseFast`
   link với archive V8 prebuilt đã verify; không dùng source-V8 bootstrap và
   không dùng `node scripts/build-with-v8.mjs benchmark` vì wrapper đó dành cho
   Dev/Debug Core:
   ```sh
   V8_ARCHIVE=$(find .koko-cache/prebuilt-v8 -path '*-release/libc_v8.a' -print -quit)
   zig build benchmark -Doptimize=ReleaseFast -Ddeps-optimize=fast \
     -Ddev=true -Dprebuilt_v8_path="$V8_ARCHIVE" \
     -Dstrict-prebuilt-v8=true -Dv8_enable_pointer_compression=true \
     -Dv8_missing_shims=false -fno-incremental -- --quick
   ```
   Nếu build đã tạo binary ReleaseFast, có thể chạy trực tiếp
   `node bench/runner.mjs --koko-bin <binary> --optimize ReleaseFast --quick`
   để tránh link lặp. Khi nhóm API liên quan là network/DOM, thêm suite hẹp tương ứng nếu có thể.
   Khi nhóm API liên quan là network/DOM, thêm suite hẹp tương ứng nếu có thể.
   Lưu artifact vào thư mục output riêng, báo p50/p95, success rate và lỗi;
   không dùng timing của một live site làm semantic pass/fail.
8. Chỉ cập nhật status/report sau khi runtime test chứng minh behavior.
9. Cuối vòng báo cáo: production files, generated API/member đã semantic hóa,
   test pass/fail, unsupported còn lại và blocker.

## Điều kiện hoàn tất

Chỉ tạo completion marker khi mọi thay đổi có production implementation +
deterministic regression, build/architecture pass, và toàn bộ remaining STUB /
unsupported đã được phân loại có lý do. Surface contract pass không đủ để kết
luận semantic completion.

Tuân thủ completion protocol do `scripts/codex-loop.sh` thêm vào prompt.
