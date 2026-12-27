# Hướng dẫn thực nghiệm Snort 3 trong lab

Tuấn dùng [bộ kịch bản](../tests/README.md) để chọn đầu vào và [phiếu kết quả](../results/summary.md) để ghi từng lượt. Nên bắt đầu bằng cặp TC-01 và TC-02, sau đó đọc lại mẫu dương ở TC-08. Ba ca này đủ để minh họa cách phân biệt lưu lượng nền, cảnh báo và khả năng tái hiện.

## 1. Chốt môi trường và điều kiện đánh giá

- **Tú** xác nhận máy Ubuntu 24.04 LTS có Snort 3 và LibDAQ 3, card mạng cảm biến nhìn thấy lưu lượng giữa hai máy lab và mạng VMware được cô lập. [install.sh](../scripts/install.sh) mới chuẩn bị gói phụ thuộc.
- **Thế Anh** xác nhận từng luật đang bật trong [local.rules](../rules/local.rules), SID, revision, thông báo, chiều và điều kiện khớp. Đánh dấu ca chưa có luật tương ứng là **Bị chặn** khi đến lượt thử.
- **Tuấn** ghi phiên bản, mã Git, thông tin mẫu và kỳ vọng trước khi chạy. Dùng một mã lượt riêng cho mỗi lần, chẳng hạn `TC-02-r01`. Nếu chạy lại sau khi chỉnh luật, giữ nguyên kết quả cũ.

Chạy các lệnh sau từ thư mục gốc dự án trong máy Ubuntu của lab.

```bash
git rev-parse --short HEAD
git status --short
snort -V
sha256sum config/snort.lua rules/local.rules
bash scripts/configure.sh
```

[configure.sh](../scripts/configure.sh) gọi Snort với `-T`. Lưu kết quả kiểm tra và thông tin nạp luật. Đối chiếu `HOME_NET`, đường dẫn nạp luật và cấu hình `alert_fast` trong [snort.lua](../config/snort.lua). Nếu kiểm tra lỗi, không có bằng chứng luật mục tiêu đã nạp hoặc mạng khác thiết kế, dừng ca và ghi nguyên nhân. Kiểm tra cấu hình thành công chưa chứng minh luật đã phát cảnh báo.

## 2. Đọc PCAP ngoại tuyến

Chọn mẫu lab đã kiểm tra theo đúng ID. Đây là ví dụ cho TC-02, chỉ chạy sau khi có tệp. Đổi `sample` và `run_id` cho từng lượt. Thư mục tạm riêng giúp tránh đọc nhầm cảnh báo của lần trước.

```bash
sample=tests/pcap/tc02-icmp.pcap
run_id=TC-02-r01
test -s "$sample" &&
  sha256sum "$sample" &&
  out=$(mktemp -d "/tmp/${run_id}.XXXXXX") &&
  printf 'Thư mục kết quả: %s\n' "$out" &&
  snort -c config/snort.lua -r "$sample" -A alert_fast -l "$out" >"$out/console.txt" 2>&1
printf 'Mã thoát của chuỗi lệnh: %s\n' "$?"
```

Nếu không có đường dẫn kết quả, kiểm tra mẫu và quyền tạo thư mục trước khi tiếp tục. Nếu đã có đường dẫn, đọc `console.txt`, kiểm tra lỗi, số gói xử lý và các tệp cảnh báo trong **đúng thư mục vừa in**. Nếu mã thoát khác 0, giữ thông tin lỗi và đánh dấu **Bị chặn**. Lưu minh chứng cần thiết trước khi máy dọn thư mục tạm.

Đối với TC-08, dùng lại đúng tệp gốc, đối chiếu SHA-256 và đổi mã lượt. So sánh với log gốc theo [tiêu chí TC-08](../tests/README.md). Không dùng kết quả trực tiếp làm mốc cho phép so sánh ngoại tuyến.

## 3. Giám sát trực tiếp trong lab

Chỉ dùng khi hai máy thử và cảm biến cùng thuộc mô hình đã duyệt. Trên cảm biến, xem danh sách card mạng bằng `ip -brief address`. Thay giá trị minh họa `eth0` bằng tên card nối mạng lab đã được Tú xác nhận.

```bash
bash scripts/run.sh eth0
```

1. [run.sh](../scripts/run.sh) dùng `sudo` và ghi vào `results/logs/` dùng chung. Trước khi chạy, ghi lại các tệp và kích thước hiện có. Chỉ chạy một ca tại một thời điểm.
2. Chờ Snort sẵn sàng. Ghi giờ bắt đầu, thực hiện thao tác TC-02 trên máy phát rồi ghi giờ kết thúc. Đối chiếu bằng bản ghi gói trên card lab hoặc công cụ quan sát độc lập.
3. Nhấn `Ctrl+C` trên cảm biến. Lưu thống kê cuối phiên và phần log mới tương ứng với khoảng thời gian, địa chỉ lab và chiều gói của ca. Nếu không phân tách được lượt chạy, thử lại ngoại tuyến với mẫu đã xác nhận.

## 4. Kiểm tra minh chứng và kết luận

Mỗi lượt cần có bản ghi đầu vào, trạng thái nạp luật, số gói đã xử lý, quan sát đầu ra và mã minh chứng. Với cảnh báo `alert_fast`, đối chiếu bộ `[gid:sid:rev]`, thông báo, giao thức, nguồn, đích và thời điểm với gói liên quan. Ghi tổng số dòng của SID mục tiêu riêng với số lượt kiểm thử.

| Hiện tượng | Cách xử lý |
|---|---|
| Không có gói phù hợp, sai card, PCAP rỗng, lỗi ghi log hoặc thiếu bằng chứng | Ghi **Bị chặn**, trao đổi với Tú và chạy lại sau khi khắc phục |
| Không có cảnh báo ở ca âm | Kiểm tra gói đã qua cảm biến và đường ghi log hoạt động bằng ca dương cùng SID, cùng cấu hình. Nếu chưa xác nhận được, chưa kết luận TN |
| Ca dương không có cảnh báo | Xác nhận độc lập đầu vào, luật đã nạp và bộ ghi log hoạt động. Nếu đủ bằng chứng, ghi FN và đối chiếu điều kiện luật với Thế Anh |
| Có cảnh báo lệch SID, sai phiên hoặc sai thời điểm kích hoạt | Ghi rõ sai khác, kiểm tra lại gói và luật. Không dùng cảnh báo của SID khác để cho ca dương đạt |

Giữ log gốc trong vùng lưu trữ riêng của lab. Ghi mã tham chiếu trong phiếu, lưu bản trích đã rà soát ở `results/logs/` và ảnh đã che thông tin nhạy cảm ở `results/screenshots/`, ví dụ `TC-02-r01-alert.png`. [Quy tắc Git](../.gitignore) bỏ qua `*.log`, `*.txt`, `*.json` ngay trong `results/logs/`. Kiểm tra cả tệp có đuôi khác và PCAP trước khi chia sẻ. Không công khai log thô, dữ liệu thật hoặc thông tin cá nhân.

## 5. Phân tích theo từng ca

Đơn vị tính là **một ca hợp lệ với một SID mục tiêu**. Chọn trước một lượt chính thức cho mỗi ca TC-01 đến TC-07 trong cùng đợt cấu hình. Chỉ thay lượt bị chặn khi có lý do ghi rõ. Tách riêng các lần chạy lại, TC-08 và các đợt dùng luật khác. Nhiều dòng cảnh báo trong cùng ca vẫn chỉ tính một lần phát hiện.

| Kỳ vọng đã chốt | Có cảnh báo SID mục tiêu trên đúng lưu lượng | Không có cảnh báo tương ứng |
|---|---|---|
| Dương | TP — Phát hiện đúng | FN — Bỏ sót |
| Âm | FP — Cảnh báo nhầm | TN — Không cảnh báo đúng kỳ vọng |

Nhãn trên đo khả năng khớp luật trong bộ mẫu. Trạng thái **Đạt** còn đòi hỏi đủ tiêu chí của ca. Ví dụ, TC-03 có cảnh báo đúng phiên nhưng phát quá sớm vẫn là TP về sự hiện diện cảnh báo và **Không đạt** về ngưỡng. Tách lỗi thông báo hoặc thời điểm vào phần nhận xét.

| Chỉ số | Công thức | Câu hỏi |
|---|---|---|
| Precision | TP / (TP + FP) | Trong các ca có cảnh báo, bao nhiêu ca đúng kỳ vọng? |
| Recall | TP / (TP + FN) | Trong các ca dương, bao nhiêu ca được phát hiện? |
| Accuracy | (TP + TN) / (TP + TN + FP + FN) | Bao nhiêu ca được phân loại đúng? |
| F1 | 2 × TP / (2 × TP + FP + FN) | Precision và Recall cân bằng đến mức nào? |

Ghi **Không xác định** nếu mẫu số bằng 0. Khi báo cáo, nêu số ca hợp lệ, số ca bị chặn, các SID đã thử và giới hạn của bộ mẫu nhỏ. Không suy rộng kết quả sang mạng thực tế.

## 6. Kịch bản quay demo

1. Giới thiệu sơ đồ lab, phiên bản Snort và SID đã bật. Cho thấy kết quả kiểm tra cấu hình.
2. Mở mẫu TC-01 và thống kê gói để người xem thấy có lưu lượng dù không có cảnh báo mục tiêu.
3. Chạy TC-02 ngoại tuyến. Đặt gói yêu cầu cạnh dòng cảnh báo, chỉ ra SID, thông báo và chiều gói.
4. Chạy TC-08 vào thư mục mới, đối chiếu hai lượt rồi mở phiếu kết quả. Nêu một giới hạn thực tế của thử nghiệm.
5. Rà soát khung hình, che thông tin nhạy cảm và lưu video trên Google Drive của nhóm. Không đưa video vào Git.
