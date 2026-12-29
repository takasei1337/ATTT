# Tám kịch bản kiểm thử Snort 3

[Quy trình chạy](../docs/testing.md) · [Phiếu ghi kết quả](../results/summary.md) · [Bốn luật của Thế Anh](https://github.com/takasei1337/ATTT/blob/5054bea07dcf78a7c3d7d4386d9a8c741709ee99/rules/local.rules)

Bộ mẫu gồm [7 PCAP](pcap/) từ lab VMware và [bảng SHA-256](pcap/SHA256SUMS). TC-08 dùng lại mẫu của TC-02. Chạy với [bản tích hợp f31d479](https://github.com/takasei1337/ATTT/tree/f31d4796416189553fed9e6210a29960f7878767). Xem [log từng ca](../results/logs/) và [ảnh đối chiếu](../results/screenshots/).

## Chọn mẫu và đối chiếu cảnh báo

Mỗi ca xét một SID. Cả bốn luật có GID 1, revision 1 và đích thuộc `HOME_NET` (`192.168.56.0/24`). Đối chiếu thông báo nguyên văn ở mục 2 của [phiếu kết quả](../results/summary.md).

| Ca | PCAP | Số gói | Nhãn | SID | Tiêu chí đạt |
|---|---|---|---|---|---|
| TC-01 | [tc01-normal.pcap](pcap/tc01-normal.pcap) | 10 | Âm | 1000001 | Có phiên TCP nền, không có cảnh báo ICMP |
| TC-02 | [tc02-icmp.pcap](pcap/tc02-icmp.pcap) | 1 | Dương | 1000001 | Một cảnh báo cho một Echo Request IPv4 |
| TC-03 | [tc03-syn-trigger.pcap](pcap/tc03-syn-trigger.pcap) | 5 | Dương | 1000002 | Cảnh báo đầu tiên ở SYN hợp lệ thứ 5 trong 10 giây |
| TC-04 | [tc04-syn-below.pcap](pcap/tc04-syn-below.pcap) | 4 | Âm | 1000002 | Bốn SYN đầu không phát cảnh báo |
| TC-05 | [tc05-http-match.pcap](pcap/tc05-http-match.pcap) | 10 | Dương | 1000003 | Cảnh báo trên phiên có đường dẫn `/lab/marker-a` |
| TC-06 | [tc06-http-normal.pcap](pcap/tc06-http-normal.pcap) | 12 | Âm | 1000003 | Không cảnh báo với `/lab/marker-b` |
| TC-07 | [tc07-dns.pcap](pcap/tc07-dns.pcap) | 1 | Dương | 1000004 | Cảnh báo cho truy vấn A/IN của `marker.test` |
| TC-08 | [tc02-icmp.pcap](pcap/tc02-icmp.pcap) | 1 | Lặp lại | 1000001 | Khớp lượt TC-02 ngoại tuyến đã đạt |

Trước khi chạy, kiểm tra nội dung mẫu độc lập bằng Wireshark, ghi số khung và chiều gói. Chạy mỗi mẫu trong một tiến trình Snort mới. Nếu thiếu mẫu, sai điều kiện đầu vào hoặc chưa xác nhận được luật đã nạp, ghi **Bị chặn** và lý do. Với ca âm, xác nhận đường ghi cảnh báo bằng ca dương cùng SID trên cùng cấu hình trước khi kết luận.

## TC-01 và TC-02 · ICMP Echo Request

- **TC-01** dùng một phiên TCP hợp lệ giữa hai máy lab, không có ICMP. Xác nhận Snort đã xử lý lưu lượng trước khi xét số cảnh báo.
- **TC-02** dùng đúng một Echo Request IPv4 (type 8, code 0) đến máy Snort trong lab. Kiểm tra chiều từ máy phát đến máy đích. Echo Reply chiều ngược lại không được tạo thêm cảnh báo của SID này.

Khi kiểm tra trực tiếp, chỉ sau khi xác nhận địa chỉ máy đích và card lab theo [hướng dẫn](../docs/testing.md), đặt `LAB_TARGET` trên máy phát rồi chạy `ping -4 -c 1 "${LAB_TARGET:?Chưa đặt IP máy đích trong lab}"`. Lần chạy trực tiếp được ghi riêng. TC-08 cần có lượt TC-02 đọc từ tệp.

## TC-03 và TC-04 · Ngưỡng TCP SYN

Đối chiếu hai PCAP theo IP nguồn. Luật xét gói chỉ có cờ SYN và đếm số lần khớp theo nguồn trong 10 giây. Ngưỡng cấu hình là 4, nên sự kiện thứ 5 mới vượt ngưỡng. Mẫu TC-03 được tạo ngoại tuyến với năm khung TCP SYN từ 192.168.56.10, cổng 41001–41005, tới 192.168.56.20:8000. Mỗi khung cách nhau một giây, số thứ tự TCP tăng từ 100 đến 104. Để tái tạo TC-04, xuất các khung 1–4 của TC-03 bằng Wireshark ở định dạng pcap, giữ dấu thời gian. Hai tệp đi kèm có cùng 304 byte đầu.

- **TC-03** dùng mẫu có đúng năm SYN hợp lệ cùng IP nguồn, cổng nguồn phân biệt, từ gói đầu đến gói cuối dưới 10 giây. Đối chiếu khung của cảnh báo đầu tiên với SYN thứ 5. Ghi riêng nếu có cảnh báo sớm.
- **TC-04** dùng bốn SYN đầu của mẫu trên, giữ nguyên thời điểm tương đối. Không nối hai mẫu thành một luồng kiểm thử.

## TC-05 và TC-06 · Đường dẫn HTTP

Chọn hai phiên HTTP không mã hóa, có đủ bắt tay TCP và yêu cầu đến máy chủ. Giữ nguyên phương thức, máy đích và cổng. Xác nhận Snort nhận diện HTTP trước khi phân loại trường hợp không có cảnh báo. Với cổng TCP 8000, kiểm tra `stream`, `stream_tcp`, `binder` và `http_inspect` trong đầu ra Snort. Cả hai mẫu có GET ở khung 4. Phản hồi 200 OK nằm ở khung 7 của TC-05 và khung 8 của TC-06.

- **TC-05** đối chiếu đường dẫn đã chuẩn hóa khớp toàn bộ `/lab/marker-a`.
- **TC-06** chỉ đổi đường dẫn thành `/lab/marker-b`. Luật xét phần đường dẫn, không xét chuỗi truy vấn sau dấu `?`.

## TC-07 · Câu hỏi DNS

Đối chiếu một truy vấn DNS chuẩn (QR = 0, opcode = 0) qua UDP đến cổng 53 của máy trong lab. Mẫu có đúng một câu hỏi, tên `marker.test` không nén, loại A, lớp IN. Luật không phân biệt hoa thường ở tên này. Kiểm tra cảnh báo trên gói hỏi, không yêu cầu phân giải thành công. Không gửi truy vấn ra Internet.

## TC-08 · Tái hiện TC-02

Ghi mã lượt TC-02 ngoại tuyến đã đạt và giữ log gốc. Đối chiếu SHA-256 của PCAP, cấu hình và bộ luật, giữ nguyên phiên bản Snort. Đọc lại cùng tệp trong tiến trình mới với thư mục log riêng. So sánh GID, SID, revision, thông báo, chiều gói và số cảnh báo, bỏ qua tên thư mục và giờ chạy trên máy.

Nếu đầu vào hoặc cấu hình thay đổi, lập lại mốc TC-02 trước khi so sánh. Nếu hai kết quả khác nhau với cùng điều kiện, giữ cả hai bộ minh chứng và ghi **Không đạt**. Không cộng TC-08 vào các chỉ số phát hiện.
