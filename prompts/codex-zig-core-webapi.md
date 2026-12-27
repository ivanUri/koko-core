# Koko Core Web API — core-first continuous Zig repair task

Tiếp tục sửa Web API runtime của Koko Core tại Zig core. Đây là task lặp; mỗi
vòng phải tạo tiến triển ở production core, không dùng việc regenerate surface,
đổi report hoặc làm xanh contract stub để tính là hoàn thiện.

## Mục tiêu ưu tiên

1. Sửa semantic browser behavior trong các module đang sở hữu hành vi thật:
   `src/core/js/`, `src/core/dom/`, `src/core/html/`, và
   `src/core/webapi/modules/` (đặc biệt các handwritten implementations).
2. Ưu tiên invariant gây lỗi runtime: JavaScript realm/callability, WebIDL
   conversion và exception propagation, DOM/HTML state ownership, CSS/layout,
   event-loop/lifecycle, networking và resource release.
3. Mỗi vòng phải có ít nhất một thay đổi production Zig có ý nghĩa và một
   deterministic regression test. Nếu không tìm được fix core hợp lệ, dừng và
   ghi blocker cụ thể; không tạo thay đổi hình thức để tăng số file.
4. Generated WebIDL chỉ là surface/STUB. Không đầu tư vòng lặp vào việc sinh
   thêm stub, đổi marker, cập nhật aggregate hoặc làm contract harness pass nếu
   chưa có core semantic implementation đứng phía sau.

Tiến độ phải được đo bằng invariant đã sửa và regression đã pass, không bằng
số lượng generated files. Không coi constructor/prototype/operation surface
pass là semantic support.

## Quy tắc bắt buộc

- Đọc `AGENTS.md` và các implementation, caller, lifecycle owner, test,
  architecture note liên quan trước khi sửa.
- Không branch theo hostname, URL, tên sản phẩm, CSS class, DOM id, framework
  fingerprint hoặc markup riêng của một website.
- Không dùng sleep, retry, magic constant, fallback CSS/DOM rewriting để che lỗi.
- Mỗi fix phải giải thích được bằng browser invariant tổng quát.
- Bảo toàn thay đổi có sẵn của người dùng; không reset, checkout hoặc xoá rộng
  working tree.
- Không push hoặc thay đổi remote nếu chưa được yêu cầu.
- Không hand-edit generated output để giả lập semantic behavior. Chỉ sửa
  generator/source contract khi một lỗi generator thực sự ngăn core build hoặc
  registration; regenerate tối thiểu và tách riêng khỏi core fix.
- Không hạ tiêu chuẩn bằng cách đổi report/status, thêm fallback, trả dữ liệu
  giả, nuốt exception hoặc đánh dấu `implemented` cho API còn STUB.
- Không chỉnh `compatibility/` hoặc generated aggregates trừ khi cần thêm
  regression fixture hay kiểm tra trực tiếp cho một fix core vừa làm.

## Quy trình mỗi vòng

1. Kiểm tra `git status`, diff và các thay đổi core hiện tại; không chọn việc
   chỉ sửa generator/report vì dễ hơn.
2. Dùng codebase-memory `search_graph`/`trace_path`/`get_code_snippet` để tìm
   owner, callers, lifecycle và terminal paths; sau đó đọc trực tiếp source,
   test và architecture note liên quan.
3. Chọn một failure hoặc invariant core có thể tái hiện deterministic. Nếu chỉ
   có lỗi site integration, rút ra invariant chung rồi tạo fixture local trước.
4. Ghi rõ invariant, ownership, success/error/cancellation/navigation paths.
5. Implement fix nhỏ nhất ở đúng Zig owner, áp dụng cho arbitrary pages.
6. Thêm regression test core không phụ thuộc third-party network; test phải
   kiểm tra state/exception/lifecycle, không chỉ HTML cuối cùng.
7. Chạy focused test, sau đó `test-idl`/target core liên quan và `engine-build`.
   Chỉ chạy generated/compatibility suite theo batch sau khi core fix đã xanh.
8. Chạy real-site integration sau deterministic pass chỉ để phân loại kết quả.
   Tách core bug, unsupported API, lifecycle/stability, network và incomplete
   HTML; không biến site thành production workaround.
9. Cuối vòng báo cáo chính xác: production files, regression tests, invariant
   đã sửa, và failure còn lại. Không tính report/generated-only edits là core
   progress.

## Các kiểm tra cần ưu tiên

- focused Zig/Web API regression test vừa thêm hoặc vừa sửa
- `node scripts/build-with-v8.mjs test-idl`
- `node scripts/build-with-v8.mjs engine-build`
- target Web API core liên quan, ví dụ `-Dtest-filter='WebApi: <core area>'`
- `npm run architecture:check`
- `npm run compatibility:test` và generated contract suite theo batch, để phát
  hiện regression surface chứ không dùng làm mục tiêu chính mỗi vòng

Không coi một test pass riêng lẻ là hoàn tất nếu generated contract, ownership,
architecture hoặc dev build còn fail. Không che failure; ghi rõ remaining
failures và tiếp tục sửa nhóm có tác động lớn nhất.

## Điều kiện hoàn tất

Chỉ kết luận hoàn tất khi:

- Các core invariant trong worklist đã có implementation hoặc blocker có bằng
  chứng; không còn regression deterministic mới thuộc phạm vi các fix đã làm.
- Mỗi fix được chứng minh bằng production Zig diff + regression core test.
- `test-idl`, dev build và architecture check pass, không có violation mới.
- Generated surface/contracts pass ở mức surface; semantic STUB/unsupported
  vẫn phải giữ marker và lý do, không được coi là hoàn thiện.
- Integration failures được tách riêng thành core bug, unsupported API,
  lifecycle/stability, external/network hoặc incomplete HTML.
- Báo cáo cuối nêu rõ số production core files đã sửa, invariant đã hoàn thiện,
  test pass/fail và phần còn lại. Không tạo completion marker nếu chỉ surface
  generated đã xanh.

Tuân thủ completion protocol được wrapper tự động thêm vào cuối prompt. Chỉ
đánh dấu complete khi toàn bộ điều kiện trên có bằng chứng.
