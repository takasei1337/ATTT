# Phiếu kết quả thực nghiệm Snort 3

[Kịch bản và tiêu chí đạt](../tests/README.md) · [Quy trình, cách phân loại và công thức](../docs/testing.md)

**Chưa chạy.** Dấu “—” nghĩa là chưa ghi nhận dữ liệu. Chỉ điền 0 khi đã kiểm tra và xác nhận giá trị bằng 0. Sao chép phần từ mục 1 đến mục 5 cho mỗi đợt cấu hình mới.

## 1. Thông tin đợt thử

| Trường | Giá trị |
|---|---|
| Mã đợt, ngày giờ, múi giờ | — |
| Phiên bản Ubuntu, Snort 3, LibDAQ 3 | — |
| Mã Git, thay đổi cục bộ liên quan | — |
| SHA-256 của snort.lua và local.rules | — |
| Máy phát, cảm biến, đích (bí danh lab), card mạng, HOME_NET | — |
| Kết quả kiểm tra cấu hình, xác nhận nạp luật và ghi log | — |
| Mã minh chứng môi trường | — |

## 2. Điều kiện chốt trước khi chạy

| Ca | Luật | GID:SID:REV và thông báo dự kiến | Điều kiện thực tế của luật và mẫu |
|---|---|---|---|
| TC-01, TC-02 | ICMP | — | Loại ICMP, chiều, đích — |
| TC-03, TC-04 | TCP SYN | — | K, T, khóa đếm, cờ TCP — |
| TC-05, TC-06 | HTTP | — | Trường xét, chuỗi khớp và chuỗi đối chứng — |
| TC-07 | DNS | — | Tên truy vấn, loại bản ghi, chiều — |
| TC-08 | Lặp lại | Theo lượt gốc | Mã lượt gốc và SHA-256 của PCAP — |

## 3. Kết quả từng ca

Trạng thái gồm **Chưa chạy**, **Bị chặn**, **Đạt**, **Không đạt**. Chỉ phân loại TP, TN, FP hoặc FN khi có đủ bằng chứng. Dùng mã lượt để liên kết với nhật ký ở mục 4. Ghi nguyên nhân cho từng ca bị chặn hoặc không đạt.

| ID | Kỳ vọng | Mã lượt chính | Số cảnh báo mục tiêu | Quan sát thực tế | Trạng thái | Phân loại | Mã minh chứng |
|---|---|---|---|---|---|---|---|
| TC-01 | Không có SID ICMP | — | — | — | Chưa chạy | — | — |
| TC-02 | SID ICMP trên yêu cầu | — | — | — | Chưa chạy | — | — |
| TC-03 | SID TCP SYN xuất hiện lần đầu tại K | — | — | — | Chưa chạy | — | — |
| TC-04 | Không có SID TCP SYN tại K − 1 | — | — | — | Chưa chạy | — | — |
| TC-05 | SID HTTP trên phiên có mẫu | — | — | — | Chưa chạy | — | — |
| TC-06 | Không có SID HTTP trên phiên đối chứng | — | — | — | Chưa chạy | — | — |
| TC-07 | SID DNS trên truy vấn mục tiêu | — | — | — | Chưa chạy | — | — |
| TC-08 | Khớp lượt gốc ngoại tuyến | — | — | — | Chưa chạy | Không tính | — |

## 4. Nhật ký và minh chứng

Sao chép khối này cho mỗi lượt, kể cả lần chạy lại. Chỉ ghi tham chiếu nội bộ hoặc trích đoạn đã loại dữ liệu nhạy cảm.

- **Mã lượt, ID ca, vai trò** (chính thức, chạy lại, đối chứng hoặc tái hiện) —
- **Bắt đầu, kết thúc, múi giờ** —
- **Chế độ và lệnh thực tế** —
- **Đầu vào** (tên PCAP, SHA-256, số khung liên quan hoặc card lab và bằng chứng thấy gói) —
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
