# Hướng dẫn cài đặt và triển khai Snort

## 1. Yêu cầu hệ thống
- Ubuntu 22.04 / 24.04 LTS
- Quyền `sudo`
- Máy VM có tối thiểu hai giao diện mạng trong mô hình lab nếu cần giám sát từ VM thứ hai

## 2. Thiết kế mô hình mạng lab
Sử dụng một mạng nội bộ cô lập, ví dụ:

- Máy phát tấn công/bình thường: `192.168.56.10/24`
- Máy Ubuntu chạy Snort: `192.168.56.20/24`
- Gateway: không cấu hình gateway hoặc giới hạn kết nối ra Internet trong phạm vi lab
- Interface Snort: đặt trên mạng host-only/VMware NAT nội bộ
- `HOME_NET` trong `config/snort.lua`: `192.168.56.0/24`
- Máy chủ HTTP của lab dùng TCP 8000. Cấu hình chính đã bật `stream`, `stream_tcp` và gắn `http_inspect` với cổng này qua `binder`.

Chạy Snort từ thư mục gốc của repo với `-c config/snort.lua` cho cả TC-05 và TC-06. Không cần tệp phụ `snort-http.lua`. Khi đọc từng PCAP vào thư mục log riêng, kiểm tra `http_inspect` ghi nhận một yêu cầu GET ở mỗi ca. SID 1000003 phải xuất hiện một lần với `/lab/marker-a` và không xuất hiện với `/lab/marker-b`.

Không thay thế bằng địa chỉ mạng thật của người dùng hoặc môi trường sản xuất.

## 3. Cài đặt
Clone repository rồi chạy:
```bash
bash scripts/install.sh
```

Script sẽ cài dependency, build và cài LibDAQ 3 cùng Snort 3 từ GitHub official bằng nhánh mặc định `master`. Có thể ghim mã nguồn bằng:
```bash
DAQ_REF=<libdaq-tag> SNORT_REF=<snort-tag> bash scripts/install.sh
```

Ghi lại chính xác tag/commit và kết quả `snort -V` sau khi cài:
```bash
snort -V
ldconfig -p | grep daq
```

Phiên bản đã kiểm tra trong WSL Ubuntu 24.04 tại ngày 2026-12-26:
- Snort: `3.13.3.0`
- LibDAQ: `3.0.29.0`
- LuaJIT: `2.1.1703358377`
- PCAP: `1.10.4`

## 4. Kiểm tra cấu hình
```bash
bash scripts/configure.sh
```

Lệnh trên tương đương:
```bash
sudo snort -c config/snort.lua -T
```

Kết quả thành công cần có exit code `0` và không có lỗi `syntax` hoặc `fatal`.

## 5. Chạy chế độ giám sát trực tiếp
Xác định interface bằng:
```bash
ip -br address
```

Khởi chạy Snort:
```bash
bash scripts/run.sh <interface>
```

Ví dụ:
```bash
bash scripts/run.sh ens33
```

Script ghi cảnh báo `alert_fast` vào `results/logs/`. Ngắt bằng `Ctrl+C`.

## 6. Chạy thử với PCAP
Đặt file PCAP nhỏ trong `tests/pcap/`, sau đó chạy:
```bash
snort -c config/snort.lua -r tests/pcap/<ten_file>.pcap \
  -A alert_fast -l results/logs
```

Không commit PCAP chứa dữ liệu thật hoặc thông tin cá nhân.
