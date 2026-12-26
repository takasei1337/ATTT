# AGENTS.md

Hướng dẫn và quy tắc bắt buộc dành cho AI Agents khi làm việc trên repository `ATTT` (Hệ thống phát hiện xâm nhập dựa trên Snort 3).

## 0. Xác nhận với người dùng (Bắt buộc)

- **Hỏi trước khi làm:** Trước khi tạo, sửa, xóa file hoặc thay đổi cấu hình/mã nguồn, phải trình bày ngắn gọn kế hoạch thực hiện và chờ người dùng xác nhận trước khi tiến hành.
- **Hỏi trước khi commit và push:** Tuyệt đối không tự động chạy `git commit` hay `git push`. Luôn thông báo danh sách file thay đổi và nội dung commit message dự kiến để người dùng duyệt trước khi thực hiện.

## 1. Đồng bộ tài liệu README (Bắt buộc)

- Repository duy trì **3 bản README** tương ứng 3 ngôn ngữ:
  - Tiếng Việt: `readme.md`
  - Tiếng Anh: `readme.en.md`
  - Tiếng Nhật: `readme.ja.md`
- **Quy tắc:** Bất kỳ khi nào chỉnh sửa nội dung của một bản README, **phải cập nhật đồng thời cả 3 bản** (`readme.md`, `readme.en.md`, `readme.ja.md`) để đảm bảo thông tin, liên kết và cấu trúc luôn nhất quán.

## 2. Quy tắc Commit Message

- Mọi commit message phải viết bằng **cả Tiếng Anh và Tiếng Việt**, trong đó **Tiếng Anh đứng trước, Tiếng Việt đứng sau**.
- Định dạng khuyến nghị:
  ```text
  <type>: <English summary> / <Tóm tắt tiếng Việt>
  ```
  Ví dụ:
  - `docs: add Google Drive link and multilingual READMEs / thêm link Google Drive và README đa ngôn ngữ`
  - `feat: add Snort 3 local rules / thêm bộ luật Snort 3 cục bộ`

## 3. Tuân thủ quy định chung trong README

Khi thao tác với mã nguồn, cấu hình, tài liệu hoặc Git trong dự án, phải tuân thủ các quy định đã thống nhất trong `readme.md`:

- **Kiến trúc & Tài liệu kỹ thuật:**
  - Chỉ sử dụng tài liệu và cú pháp chính thức của **Snort 3** (`snort.lua`, LibDAQ 3, quy tắc Snort 3).
  - Không áp dụng nguyên xi kiến trúc, cấu hình hoặc hướng dẫn cài đặt của Snort 2 vào Snort 3.
- **Môi trường & Bảo mật:**
  - Chỉ thực hiện kiểm thử trong môi trường lab cô lập.
  - Không đưa mật khẩu, thông tin cá nhân, hoặc dữ liệu mạng thật lên repository.
  - Không commit các file máy ảo, file cài đặt dung lượng lớn, hoặc video demo lên Git (lưu trữ tại Google Drive).
  - Không tự tạo hoặc bịa đặt số liệu thực nghiệm; mọi kết quả phải có minh chứng thực tế.
- **Quy trình Git & GitHub:**
  - Không push trực tiếp vào nhánh `main` (trừ khi được người quản lý yêu cầu cụ thể trong ngữ cảnh khởi tạo); mọi thay đổi mã nguồn phải thông qua Pull Request từ các nhánh tính năng (`feature/rules`, `feature/setup`, `feature/testing`).
  - Đảm bảo mã nguồn và tài liệu hướng dẫn đủ rõ ràng để các thành viên có thể tái hiện thực nghiệm.
