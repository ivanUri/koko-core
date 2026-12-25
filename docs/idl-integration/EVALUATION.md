# Vì sao không chuyển toàn bộ binding sang koko-idl

Ngày đánh giá: 2026-12-25.

## Quyết định

- Khi chạy, Core tiếp tục dùng `bridge` (`src/core/js/bridge.zig`, `Caller.zig`) cho các Web API.
- WebIDL được dùng **lúc phát triển** để đối chiếu, không thêm lớp nào vào đường gọi từ V8.
- Các hàm chuyển số dùng chung từ koko-idl (`conversion`) vẫn được giữ, vì Core gọi thẳng chúng.
- Kế hoạch chuyển toàn bộ interface sang binding do koko-idl sinh ra được dừng.

Quyết định này thay cho mục tiêu "tích hợp full" trước đó.

## Lý do

### 1. Chậm hơn ở đường nóng

So với `bridge`, mỗi lần gọi qua binding của koko-idl làm thêm:

| Việc | `bridge` | Binding koko-idl |
|---|---|---|
| Kiểm receiver | Một lần, so ID số | Thêm lần thứ hai, dò **tên** qua danh sách interface |
| Tham số và kết quả | V8 ↔ kiểu Zig | Thêm `NativeValue` và mảng tham số trung gian |
| Chuỗi | UTF-8 trực tiếp | Thêm một lượt qua UTF-16, tức thêm cấp phát và chép |
| Mô tả kiểu | Cố định lúc biên dịch | Được đọc và kiểm lại lúc chạy |

Đây là kết luận từ đọc mã. **Chưa đo**: máy phát triển (Windows) không build được Core. Những thuộc tính như `event.type`, `event.target` được gọi rất nhiều nên không nên trả thêm chi phí này.

### 2. Code dài hơn, không ngắn đi

`bridge` suy ra cách chuyển đổi từ chữ ký hàm Zig, nên mỗi thành viên thường chỉ cần một dòng.

Bản thử chuyển `Event` và `CustomEvent` thêm 216 dòng, bớt 51 dòng; 182 dòng trong đó là phần mở và đóng gói giá trị. Bản thử đã được gỡ, không nằm trong repo.

Một lớp chuyển kiểu lúc biên dịch có thể làm phần này ngắn lại, nhưng không bỏ được các chi phí ở mục 1.

### 3. Hai đường song song

Chuyển từng phần nghĩa là trong thời gian dài Core có cả `bridge` lẫn binding sinh tự động. Điều đó đi ngược mục tiêu ban đầu là mỗi việc chỉ có một bản cài đặt.

### 4. Rủi ro lớn, khó kiểm

- Bộ WebRef đầy đủ sinh ra khoảng 15 MB mã Zig, đăng ký cho 1117 interface. Nó biên dịch được nhưng chưa từng chạy với V8.
- Core cần V8 dựng sẵn, hiện chỉ có cho macOS arm64.
- Dictionary đệ quy nhận một object tự trỏ vào chính nó có thể đệ quy không giới hạn khi chuyển đổi. Việc này chưa được xử lý.

## IDL vẫn có ích ở đâu

`npm run coverage:full` đã báo thành viên **thiếu**. `npm run coverage:signatures` bổ sung phần còn lại: thành viên **có nhưng sai hình dạng**.

```sh
npm run coverage:init        # tải WebRef đã pin, chỉ cần một lần
npm run coverage:signatures  # ghi coverage-results/signatures/
```

Trên Windows, `coverage:init` hiện lỗi đường dẫn trong `compatibility/cli.mjs`; chạy thẳng `node compatibility/upstream/update.mjs --only webref --locked`.

Công cụ chỉ đọc mã nguồn, so `length`, setter, `static`, loại thành viên và giá trị hằng.

### Kết quả lần đầu (WebRef `fbf4756`, context Window)

Kiểm được 2449 thành viên, lệch 219, không đọc được 214.

| Loại | Số | Ví dụ |
|---|---:|---|
| Sai `length` | 131 | `URL.constructor` là 2, chuẩn là 1; `TextDecoder.decode` là 2, chuẩn là 0 |
| Thiếu setter | 52 | `Location.hostname`, `HTMLSelectElement.length`, `Window.innerWidth` |
| Sai loại thành viên | 36 | Nhiều thuộc tính canvas là data property thay vì accessor |

Trong 131 chỗ sai `length`, 74 chỗ thuộc các interface WebGL.

Cách đọc kết quả:

- Mỗi dòng là **đầu mối cần xác minh** với đặc tả và Chromium, chưa phải lỗi đã chứng minh. Mới soát tay một phần mẫu.
- Công cụ đọc mã nguồn, không chạy V8. `length` được suy từ chữ ký Zig khi không khai báo sẵn.
- Không đọc được: hằng khai báo bằng biểu thức, và hàm trùng tên trong cùng file.
- `DOM-Style.idl` bị loại vì là đặc tả cũ, ghi đè khai báo hiện hành.

### Sau đợt sửa đầu tiên

Kiểm được 2485 thành viên, không còn lệch; 214 thành viên công cụ không đọc được vẫn chưa được kiểm.

Giới hạn của phần cài đặt:

- `document.domain` được ghi nhận và đọc lại nhưng không nới lỏng kiểm tra same-origin, giống tài liệu origin-keyed của Chrome.
- `input.files` nhận `FileList`, nhưng `FileList` hiện vẫn luôn rỗng.
- Đổi tên object store hoặc index không được hoàn tác khi transaction nâng cấp bị hủy (tạo mới cũng vậy).

Trong số các chỗ đã sửa, nhiều chỗ chỉ sửa `length`: `addEventListener`, constructor `File` và một số hàm khác vẫn nhận ít tham số hơn chuẩn mà không ném `TypeError`. Trạng thái canvas được lưu và đọc lại đúng nhưng chưa ảnh hưởng đến nét vẽ.

Đã type-check trên Windows. **Chưa build và chưa chạy với V8**; test hồi quy là `src/browser/tests/webidl_signatures.html`.

## Còn mở

- `TextEncoder`, `TextDecoder` (và hai bản stream), `URL`, một phần `Blob`/`File` vẫn đi qua binding koko-idl, nên chịu chi phí ở mục 1. Chuyển chúng về `bridge` cần test trên macOS.
- `WebIDLRuntimeAdapter.zig` đọc dictionary bằng `Has` rồi `Get`, và đọc một `{}` thay thế khi không có tham số (có thể dính `Object.prototype`). Bản sửa chưa đưa lên main vì chưa chạy với V8.

## Khi nào nên xem lại

- Đo trên macOS cho thấy chi phí của binding koko-idl không đáng kể ở đường nóng, **và**
- generator sinh được phần nối ngắn như khai báo `bridge` hiện tại.

Nếu chỉ cần đỡ công viết API mới, hướng rẻ hơn là cho generator in ra các dòng `bridge.accessor(...)`, `bridge.function(...)` từ IDL.
