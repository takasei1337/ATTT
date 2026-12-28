# Phiếu kết quả thực nghiệm Snort 3

[Kịch bản và tiêu chí đạt](../tests/README.md) · [Quy trình, cách phân loại và công thức](../docs/testing.md)

**Chưa chạy.** Dấu “—” nghĩa là chưa ghi nhận dữ liệu. Chỉ điền 0 khi đã kiểm tra và xác nhận giá trị bằng 0. Sao chép phần từ mục 1 đến mục 5 cho mỗi đợt cấu hình mới.

## 1. Thông tin đợt thử

**Mốc tham chiếu** — [Bộ luật 5054bea](https://github.com/takasei1337/ATTT/blob/5054bea07dcf78a7c3d7d4386d9a8c741709ee99/docs/rules.md) và [bản tích hợp 73d9212](https://github.com/takasei1337/ATTT/blob/73d9212f94cf0ada2431d7c598ee0334386f64b7/config/snort.lua). Mô hình dự kiến dùng máy phát `192.168.56.10` và máy Snort `192.168.56.20` trong `HOME_NET` là `192.168.56.0/24`. Điền bảng sau theo môi trường thực đo.

| Trường | Giá trị |
|---|---|
| Mã đợt, ngày giờ, múi giờ | — |
| Phiên bản Ubuntu, Snort 3, LibDAQ 3 | — |
| Mã Git, thay đổi cục bộ liên quan | — |
| SHA-256 của snort.lua và local.rules | — |
| Máy phát, cảm biến, đích (bí danh lab), card mạng, HOME_NET | — |
| Mã thoát kiểm tra cấu hình, bằng chứng nạp đủ bốn SID | — |
| Xác nhận ghi log alert_fast và nhận diện HTTP cho TC-05/06 | — |
| Mã minh chứng môi trường | — |

## 2. Điều kiện chốt trước khi chạy

Các giá trị dưới đây là **kỳ vọng**, áp dụng cho lưu lượng hướng vào `HOME_NET`. Nếu đổi phiên bản luật, đối chiếu lại bảng trước khi chạy và lưu riêng phiếu cũ.

| Ca | GID:SID:REV | Thông báo dự kiến | Điều kiện của mẫu |
|---|---|---|---|
| TC-01, TC-02 | `1:1000001:1` | ATTT LAB ICMP echo request | TCP nền không có ICMP, sau đó một Echo Request IPv4 loại 8, mã 0 trong mẫu riêng |
| TC-03, TC-04 | `1:1000002:1` | ATTT LAB TCP SYN rate exceeded | Chỉ cờ SYN, cùng IP nguồn, vượt 4 lần trong 10 giây. Đối chứng giữ bốn gói đầu |
| TC-05, TC-06 | `1:1000003:1` | ATTT LAB HTTP marker-a path | Phiên đã thiết lập, yêu cầu đến máy chủ. So khớp toàn bộ đường dẫn đã chuẩn hóa |
| TC-07 | `1:1000004:1` | ATTT LAB DNS marker.test A query | UDP đến cổng 53, một câu hỏi A/IN không nén cho `marker.test` |
| TC-08 | `1:1000001:1` | ATTT LAB ICMP echo request | Cùng PCAP, phiên bản Snort, cấu hình và luật với TC-02 ngoại tuyến đã đạt |

## 3. Kết quả từng ca

Trạng thái gồm **Chưa chạy**, **Bị chặn**, **Đạt**, **Không đạt**. Chỉ phân loại TP, TN, FP hoặc FN khi có đủ bằng chứng. Dùng mã lượt để liên kết với nhật ký ở mục 4. Ghi nguyên nhân cho từng ca bị chặn hoặc không đạt.

| ID | Kỳ vọng | Mã lượt chính | Số cảnh báo mục tiêu | Quan sát thực tế | Trạng thái | Phân loại | Mã minh chứng |
|---|---|---|---|---|---|---|---|
| TC-01 | Không có SID 1000001 trên phiên TCP nền | — | — | — | Chưa chạy | — | — |
| TC-02 | Một cảnh báo 1000001 cho yêu cầu, không báo cho phản hồi | — | — | — | Chưa chạy | — | — |
| TC-03 | SID 1000002 xuất hiện lần đầu ở SYN thứ 5 | — | — | — | Chưa chạy | — | — |
| TC-04 | Không có SID 1000002 với bốn SYN | — | — | — | Chưa chạy | — | — |
| TC-05 | Có SID 1000003 với `/lab/marker-a` | — | — | — | Chưa chạy | — | — |
| TC-06 | Không có SID 1000003 với `/lab/marker-b` | — | — | — | Chưa chạy | — | — |
| TC-07 | Có SID 1000004 trên câu hỏi A/IN cho `marker.test` | — | — | — | Chưa chạy | — | — |
| TC-08 | SID 1000001, revision, thông báo, chiều và số lần khớp TC-02 | — | — | — | Chưa chạy | Không tính | — |

## 4. Nhật ký và minh chứng

Sao chép khối này cho mỗi lượt, kể cả lần chạy lại. Chỉ ghi tham chiếu nội bộ hoặc trích đoạn đã loại dữ liệu nhạy cảm.

- **Mã lượt, ID ca, vai trò** (chính thức, chạy lại, đối chứng hoặc tái hiện) —
- **Bắt đầu, kết thúc, múi giờ** —
- **Chế độ và lệnh thực tế** —
- **Đầu vào** (tên PCAP, SHA-256, số khung liên quan hoặc card lab và bằng chứng thấy gói) —
- **Riêng TC-08** (mã lượt TC-02 gốc, kết quả đối chiếu SHA-256 và hai log) —
- **Snort** (mã thoát, số gói xử lý, lỗi hoặc gói bị bỏ nếu có) —
- **Cảnh báo** (GID:SID:REV, thông báo, thời điểm, chiều, số lần, SID ngoài dự kiến) —
- **Minh chứng** (mã log, ảnh, thống kê gói, bằng chứng bộ ghi hoạt động khi không có cảnh báo) —
- **Sai khác, nguyên nhân đã xác minh hoặc điều còn nghi ngờ** —
- **Việc cần làm, người phối hợp, mã lượt liên quan** —

## 5. Tổng hợp và nhận xét

Chỉ tính các lượt chính hợp lệ của TC-01 đến TC-07. Kiểm tra tổng TP + TN + FP + FN bằng số ca hợp lệ. Không tính TC-08 hoặc cộng số dòng cảnh báo vào tổng số ca.

| Ca hợp lệ | Bị chặn | Chưa chạy | TP | TN | FP | FN |
|---|---|---|---|---|---|---|
| — | — | — | — | — | — | — |

| Chỉ số | Tử số / mẫu số | Kết quả |
|---|---|---|
| Precision | — | — |
| Recall | — | — |
| Accuracy | — | — |
| F1 | — | — |

- **Khả năng tái hiện TC-08** (hai mã lượt và sai khác nếu có) —
- **Ca cảnh báo nhầm, bỏ sót hoặc sai tiêu chí khác** —
- **Giới hạn bộ mẫu và phần chưa kiểm chứng** —
- **Kết luận trong phạm vi đợt thử và đề xuất kiểm tra lại** —
- **Tham chiếu video demo trên Drive của nhóm** —
