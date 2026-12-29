# Kết quả kiểm thử Snort 3 trên VMware

**8/8 ca đạt tiêu chí đã đặt.** Bốn ca dương phát đúng cảnh báo, ba ca âm không phát cảnh báo theo SID mục tiêu. TC-08 tái hiện nguyên vẹn cảnh báo TC-02. TC-01 chỉ đánh giá việc không báo ICMP, do năm gói TCP có checksum sai.

[Kịch bản](../tests/README.md) · [Cách chạy lại](../docs/testing.md) · [SHA-256 của 7 PCAP](../tests/pcap/SHA256SUMS) · [Ảnh đối chiếu](screenshots/)

## 1. Phiên bản và phạm vi

- Đợt đọc PCAP ngoại tuyến ngày 29/12/2026 theo đồng hồ máy ảo (UTC+7). Máy khách `192.168.56.10`, máy Snort `192.168.56.20`, mạng VMware cô lập `192.168.56.0/24`.
- Ubuntu 24.04 LTS, [Snort 3.13.3.0 và LibDAQ 3.0.29.0](environment/version.txt). [Kiểm tra cấu hình](environment/validation.txt) xác nhận bốn luật được nạp và không có cảnh báo cấu hình.
- HEAD trên máy ảo là `73d9212` với thay đổi cục bộ ở `config/snort.lua`. [SHA-256 của cấu hình và bộ luật](environment/config-hash.txt) khớp nội dung hai tệp tại [f31d479](https://github.com/takasei1337/ATTT/tree/f31d4796416189553fed9e6210a29960f7878767). Các kết quả dưới đây dùng cấu hình tích hợp HTTP trên TCP 8000.

## 2. Cảnh báo mục tiêu

| GID:SID:REV | Thông báo nguyên văn | Ca đối chiếu |
|---|---|---|
| 1:1000001:1 | ATTT LAB ICMP echo request | TC-01, TC-02, TC-08 |
| 1:1000002:1 | ATTT LAB TCP SYN rate exceeded | TC-03, TC-04 |
| 1:1000003:1 | ATTT LAB HTTP marker-a path | TC-05, TC-06 |
| 1:1000004:1 | ATTT LAB DNS marker.test A query | TC-07 |

## 3. Kết quả từng ca

Mỗi mã ca liên kết với thư mục của lần chạy tương ứng. Cột số gói dẫn đến thống kê Snort. Cột thực tế dẫn đến tệp cảnh báo, kể cả tệp rỗng ở ca âm. Cả tám tiến trình trả mã 0.

| Ca | Đầu vào | Gói | Cảnh báo kỳ vọng | Thực tế | Kết quả |
|---|---|---:|---:|---:|---|
| [TC-01](logs/TC-01/) | TCP nền, GET / | [10](logs/TC-01/console.txt) | 0 | [0](logs/TC-01/alert_fast.txt) | Đạt · TN |
| [TC-02](logs/TC-02/) | ICMP Echo Request | [1](logs/TC-02/console.txt) | 1 | [1](logs/TC-02/alert_fast.txt) | Đạt · TP |
| [TC-03](logs/TC-03/) | 5 SYN trong 4 giây | [5](logs/TC-03/console.txt) | 1 | [1](logs/TC-03/alert_fast.txt) | Đạt · TP |
| [TC-04](logs/TC-04/) | 4 SYN trong 3 giây | [4](logs/TC-04/console.txt) | 0 | [0](logs/TC-04/alert_fast.txt) | Đạt · TN |
| [TC-05](logs/TC-05/) | GET /lab/marker-a | [10](logs/TC-05/console.txt) | 1 | [1](logs/TC-05/alert_fast.txt) | Đạt · TP |
| [TC-06](logs/TC-06/) | GET /lab/marker-b | [12](logs/TC-06/console.txt) | 0 | [0](logs/TC-06/alert_fast.txt) | Đạt · TN |
| [TC-07](logs/TC-07/) | DNS marker.test A/IN | [1](logs/TC-07/console.txt) | 1 | [1](logs/TC-07/alert_fast.txt) | Đạt · TP |
| [TC-08](logs/TC-08/) | Đọc lại mẫu TC-02 | [1](logs/TC-08/console.txt) | 1 | [1](logs/TC-08/alert_fast.txt) | Đạt · Tái hiện |

## 4. Phân tích và minh chứng

Ảnh minh họa được chụp trong các lần thử trước khi tích hợp. Bảng ở mục 3 dùng log của đợt chạy lại. Thời gian trong cảnh báo lấy từ PCAP, còn `start-time.txt` và `end-time.txt` ghi thời gian chạy Snort.

### TC-01 và TC-02 · ICMP

TC-01 không có ICMP. Snort báo 5 gói TCP sai checksum và 5 lượt loại bỏ. Chỉ dùng ca này làm đối chứng âm cho SID 1000001. TC-02 có một Echo Request từ máy khách, phát đúng một cảnh báo lúc 11:58:55.740463. Mẫu không có Echo Reply nên chưa kiểm tra được riêng chiều phản hồi.

[TC-01-05-wireshark](screenshots/TC-01-05-wireshark.png) · [TC-01-10-checksum](screenshots/TC-01-10-checksum.png) · [TC-02-06-wireshark](screenshots/TC-02-06-wireshark.png)

### TC-03 và TC-04 · Ngưỡng SYN

304 byte đầu TC-03 trùng toàn bộ TC-04. Bốn SYN đầu không tạo cảnh báo. SYN thứ năm từ cổng 41005 đến cổng 8000 tạo cảnh báo lúc 14:34:57, đúng thời điểm vượt ngưỡng 4 gói trong 10 giây.

[TC-03-04-wireshark](screenshots/TC-03-04-wireshark.png) · [TC-03-08-alert](screenshots/TC-03-08-alert.png) · [TC-04-02-wireshark](screenshots/TC-04-02-wireshark.png) · [TC-04-06-result](screenshots/TC-04-06-result.png)

### TC-05 và TC-06 · Đường dẫn HTTP

Ở lần thử ban đầu, cấu hình gốc nạp bốn luật nhưng bỏ sót marker-a. Khi bổ sung theo dõi TCP và gắn HTTP Inspector vào cổng 8000, cùng PCAP tạo một cảnh báo. Trong đợt tích hợp, cả hai ca đều có một GET và một phản hồi trong http_inspect. Chỉ marker-a tạo cảnh báo. Lần bỏ sót trước khi sửa được lưu để đối chiếu và không tính vào đợt này.

[TC-05-07-wireshark](screenshots/TC-05-07-wireshark.png) · [TC-05-17-compare](screenshots/TC-05-17-compare.png) · [TC-06-06-wireshark](screenshots/TC-06-06-wireshark.png) · [TC-06-11-compare](screenshots/TC-06-11-compare.png)

### TC-07 · DNS

Gói UDP từ cổng 34578 đến cổng 53 chứa một câu hỏi A/IN cho marker.test. Snort cảnh báo trên chính truy vấn. Máy khách báo connection refused nên ca này chỉ xác nhận phát hiện truy vấn.

[TC-07-06-wireshark](screenshots/TC-07-06-wireshark.png) · [TC-07-10-alert](screenshots/TC-07-10-alert.png)

### TC-08 · Đọc lại PCAP

Hai lượt có cùng SHA-256 cho PCAP, cấu hình và luật. [Kết quả diff](logs/TC-08/comparison.txt) xác nhận hai tệp cảnh báo giống nhau từng byte, gồm thời điểm, SID, thông báo và chiều truyền.

[TC-08-07-compare](screenshots/TC-08-07-compare.png)

Mỗi thư mục log lưu thông tin đầu vào trong `hash.txt`, thời gian, mã thoát, thống kê và cảnh báo. Khi công bố, nhóm thay tiền tố thư mục xuất trên máy ảo bằng đường dẫn tương đối. Kiểm tra `hash.txt` từ thư mục gốc chứa đúng cấu hình tích hợp, bộ luật và thư mục `tests/pcap/`.

## 5. Chỉ số trên bảy ca chức năng

Đơn vị đánh giá là một ca theo SID mục tiêu. TP = 4, TN = 3, FP = 0, FN = 0. Không có ca bị chặn. TC-08 dùng lại TC-02 nên không tính thêm vào mẫu.

| Chỉ số | Phép tính | Giá trị |
|---|---:|---:|
| Accuracy | 7/7 | 100% |
| Precision | 4/4 | 100% |
| Recall | 4/4 | 100% |
| F1 | 8/8 | 100% |
| FPR | 0/3 | 0% |

Các tỷ lệ chỉ mô tả bộ mẫu lab này. Mỗi luật có ít mẫu, DNS chưa có đối chứng âm riêng và TC-01 có lỗi checksum. Chưa có cơ sở suy rộng sang lưu lượng sản xuất, phiên mã hóa hoặc tải cao.
