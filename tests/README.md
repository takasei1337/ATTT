# Tám kịch bản kiểm thử Snort 3

[Hướng dẫn chạy trong lab](../docs/testing.md) · [Phiếu kết quả từng ca](../results/summary.md) · [Luật cục bộ](../rules/local.rules)

**Trạng thái ban đầu — Chưa chạy.** Các tên PCAP bên dưới là quy ước cho mẫu cần chuẩn bị trong [pcap/](pcap/). Hiện chưa có mẫu nào. Luật ICMP trong `local.rules` đang là chú thích. Không dùng SID trong ví dụ đó làm bằng chứng luật đã được nạp.

## Chuẩn bị trước khi chạy

1. Cùng Thế Anh điền SID, revision, thông báo và điều kiện của từng luật vào [phiếu kết quả](../results/summary.md). Chốt trước nhãn dương (phải cảnh báo) hoặc âm (không được cảnh báo) cho từng mẫu.
2. Cùng Tú đối chiếu địa chỉ nguồn, đích, chiều lưu lượng và mạng lab với [snort.lua](../config/snort.lua). Chỉ sử dụng dữ liệu tổng hợp trong lab VMware cô lập.
3. Kiểm tra nội dung PCAP độc lập với cảnh báo Snort, chẳng hạn mở bằng Wireshark và ghi số khung liên quan. Nếu thiếu luật, thiếu mẫu hoặc mẫu sai điều kiện, ghi **Bị chặn** cùng lý do.
4. Chạy mỗi mẫu bằng một tiến trình Snort mới theo hướng dẫn. Ghi quan sát thực tế, số cảnh báo, kết luận và mã minh chứng vào dòng cùng ID trên phiếu. Mỗi ca chỉ xét SID mục tiêu đã chốt. Ghi riêng cảnh báo khác để điều tra.

| Ca | Đầu vào dự kiến | Nhãn | Điều cần kiểm tra |
|---|---|---|---|
| TC-01 | `tc01-normal.pcap` | Âm | Lưu lượng nền không kích hoạt luật ICMP |
| TC-02 | `tc02-icmp.pcap` | Dương | Phát hiện ICMP Echo Request vào mạng lab |
| TC-03 | `tc03-syn-trigger.pcap` | Dương | Đạt điều kiện phát cảnh báo TCP SYN |
| TC-04 | `tc04-syn-below.pcap` | Âm | Ít hơn một sự kiện so với mức kích hoạt |
| TC-05 | `tc05-http-match.pcap` | Dương | HTTP có dấu hiệu thử nghiệm |
| TC-06 | `tc06-http-normal.pcap` | Âm | HTTP hợp lệ thiếu dấu hiệu thử nghiệm |
| TC-07 | `tc07-dns.pcap` | Dương | Nhận diện tên miền thử nghiệm |
| TC-08 | Dùng lại PCAP của TC-02 hoặc TC-05 | Lặp lại | Tái hiện kết quả trên cùng đầu vào |

## TC-01 và TC-02 · Kiểm tra đường thu và luật ICMP

**TC-01 — Lưu lượng bình thường.** Chọn một phiên TCP hợp lệ giữa hai máy lab, không có ICMP. Kiểm tra PCAP có gói của phiên đó. Đạt khi Snort đọc được phiên và số cảnh báo của SID ICMP bằng 0. Dùng TC-02 làm đối chứng dương để kiểm tra khả năng ghi cảnh báo.

**TC-02 — ICMP Ping.** Dùng mẫu có một Echo Request hướng đến máy lab thuộc `HOME_NET`. Nếu chạy trực tiếp, sau khi cảm biến sẵn sàng, trên máy phát Ubuntu đặt `LAB_TARGET` bằng địa chỉ IPv4 đã xác nhận của máy đích trong lab và chạy `ping -4 -c 1 "${LAB_TARGET:?Chưa đặt IP máy đích trong lab}"`. Xác nhận cảm biến thấy yêu cầu. Đạt khi có ít nhất một cảnh báo đúng SID và đúng chiều của yêu cầu. Ghi riêng phản hồi nếu luật cũng xét Echo Reply. Một lần ping thành công chưa đủ chứng minh Snort đã phát hiện.

## TC-03 và TC-04 · Kiểm tra ngưỡng TCP SYN bằng PCAP

Cùng người viết luật xác định **K** là số sự kiện hợp lệ ít nhất để phát cảnh báo đầu tiên, **T** là cửa sổ thời gian và khóa đếm là gì (ví dụ theo nguồn hoặc đích). Xác định K từ điều kiện thực tế của luật trước khi quan sát log. Chỉ dùng cặp này khi K lớn hơn 1.

- **TC-03 — Đủ điều kiện.** Chọn PCAP lab có đúng K sự kiện thỏa luật, cùng khóa đếm, nằm gọn trong T. Đối chiếu cờ TCP, thời điểm và số khung. Đạt khi xuất hiện SID TCP SYN tại sự kiện kích hoạt, không có cảnh báo sớm hơn.
- **TC-04 — Dưới ngưỡng.** Dùng mẫu đối chứng có K − 1 sự kiện hợp lệ tương ứng, giữ nguyên chiều, khóa và khoảng thời gian của các sự kiện chung. Đạt khi không xuất hiện SID TCP SYN. Không gộp hai mẫu vào một lần chạy.

## TC-05 và TC-06 · Phân biệt hai yêu cầu HTTP

Dùng hai phiên HTTP rõ trên cùng dịch vụ lab, có đủ phần thiết lập kết nối và yêu cầu. Giữ nguyên phương thức, máy đích và cổng. Thống nhất trước trường cần xét với Thế Anh. Ví dụ dưới đây chỉ áp dụng khi luật xét đường dẫn URI.

- **TC-05 — Trùng mẫu.** Kiểm tra yêu cầu mang chuỗi thử vô hại đã thống nhất, ví dụ `/lab/marker-a`. Đạt khi SID HTTP xuất hiện trên đúng phiên.
- **TC-06 — Không trùng mẫu.** Chỉ thay chuỗi đó bằng giá trị hợp lệ nằm ngoài điều kiện luật, ví dụ `/lab/marker-b`. Đạt khi không có SID HTTP trên phiên đối chứng.

Nếu luật xét một trường khác, chuẩn bị lại cả cặp theo trường đó và ghi giá trị đã dùng. Không suy ra nội dung HTTP từ phiên TLS mã hóa.

## TC-07 · Truy vấn DNS thử nghiệm

Dùng PCAP có truy vấn DNS rõ đến máy DNS nội bộ lab. Đối chiếu tên truy vấn (ví dụ `marker.test`), loại bản ghi và chiều gói với luật DNS đã chốt. Không gửi truy vấn ra Internet. Đạt khi SID DNS gắn với đúng truy vấn. Ghi mã phản hồi nếu có để phân biệt kết quả phân giải tên với kết quả phát hiện.

## TC-08 · Tái hiện cảnh báo

Chọn một lần chạy **ngoại tuyến** TC-02 hoặc TC-05 đã đạt và có log gốc. Ghi mã lượt gốc, giữ nguyên PCAP, phiên bản Snort, cấu hình và luật. Đọc lại PCAP trong tiến trình mới với thư mục log mới. So sánh danh sách cảnh báo mục tiêu theo SID, revision, thông báo, chiều và số lần xuất hiện. Bỏ qua khác biệt về tên thư mục và thời gian chạy trên máy.

Đạt khi các giá trị trùng khớp. Nếu khác, giữ cả hai bộ minh chứng để đối chiếu. Nếu thay đổi luật hoặc đầu vào, lập mốc gốc mới. TC-08 chỉ đánh giá tính lặp lại, không cộng thêm vào số mẫu phát hiện.
