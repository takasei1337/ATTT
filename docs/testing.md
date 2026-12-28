# Hướng dẫn thực nghiệm Snort 3 trong lab

Tuấn dùng [bộ kịch bản](../tests/README.md) để chọn đầu vào và [phiếu kết quả](../results/summary.md) để ghi từng lượt. Nên bắt đầu bằng cặp TC-01 và TC-02, sau đó đọc lại mẫu dương ở TC-08. Ba ca này đủ để minh họa cách phân biệt lưu lượng nền, cảnh báo và khả năng tái hiện.

## 1. Chọn đúng bản chạy trong lab

Dùng [bản tích hợp của Tú tại 73d9212](https://github.com/takasei1337/ATTT/tree/73d9212f94cf0ada2431d7c598ee0334386f64b7) hoặc bản sau đã đối chiếu lại. Tệp `rules/local.rules` tại mốc này trùng với [bộ luật của Thế Anh tại 5054bea](https://github.com/takasei1337/ATTT/blob/5054bea07dcf78a7c3d7d4386d9a8c741709ee99/docs/rules.md). Nhánh tài liệu `feature/testing` tại `df807a7` vẫn chứa cấu hình và luật mẫu. Chạy các lệnh dưới đây từ thư mục gốc **bản tích hợp** trên Ubuntu trong lab, mở phiếu kết quả trên nhánh tài liệu để ghi riêng.

### Mô hình đề xuất

| Thành phần | Giá trị tham chiếu | Cần xác nhận khi chạy |
|---|---|---|
| Máy phát | `192.168.56.10/24` | Đúng card mạng lab, không có đường ra Internet |
| Máy Ubuntu chạy Snort | `192.168.56.20/24` | Đích của TC-02 trực tiếp, cảm biến thấy gói đến |
| Mạng VMware cô lập | `192.168.56.0/24` | Dùng mạng host-only không có gateway ra ngoài |
| Cấu hình Snort | `HOME_NET = 192.168.56.0/24` | Cả hai máy thuộc mạng này, bốn luật cho phép nguồn `any` |
| Đầu ra | `alert_fast` ghi tệp | Thư mục riêng khi đọc PCAP, `results/logs/` khi chạy trực tiếp |

Theo [hướng dẫn triển khai](https://github.com/takasei1337/ATTT/blob/73d9212f94cf0ada2431d7c598ee0334386f64b7/docs/setup.md), Tú đã kiểm tra Snort 3.13.3.0 và LibDAQ 3.0.29.0 trên WSL Ubuntu 24.04. Ghi phiên bản thực tế của máy VMware Ubuntu 24.04 LTS vào phiếu khi chạy. Kết quả kiểm tra riêng trên WSL không thay cho minh chứng VMware.

### Kiểm tra trước mỗi đợt

```bash
git rev-parse HEAD
git status --short
snort -V
sha256sum config/snort.lua rules/local.rules
grep -n 'sid:' rules/local.rules
bash scripts/configure.sh
```

1. Lưu mã Git, thay đổi cục bộ, phiên bản và hai mã SHA-256. Dùng một mã lượt riêng cho mỗi lần chạy, ví dụ `TC-02-r01`.
2. Kiểm tra [cấu hình của Tú](https://github.com/takasei1337/ATTT/blob/73d9212f94cf0ada2431d7c598ee0334386f64b7/config/snort.lua) có thể đọc `/usr/local/etc/snort/snort_defaults.lua`, nhận đúng biến mạng qua `ips.variables` và nạp `rules/local.rules` một lần. Không thêm `-R` khi tệp đã được nạp trong cấu hình.
3. [configure.sh](https://github.com/takasei1337/ATTT/blob/73d9212f94cf0ada2431d7c598ee0334386f64b7/scripts/configure.sh) gọi `sudo snort -c … -T`. Lưu đầu ra và xác nhận mã thoát 0, không có lỗi cú pháp hoặc lỗi nghiêm trọng. Đối chiếu thông tin Snort nạp luật với bốn SID 1000001–1000004, revision 1. Lệnh `grep` chỉ cho biết nội dung tệp.
4. Nếu gặp lỗi `$HOME_NET`, sai đường dẫn hoặc chưa chứng minh được bốn luật đã nạp, ghi **Bị chặn** và gửi thông tin lỗi cho Tú. Với TC-05/06, kiểm tra thêm khả năng nhận diện HTTP trên phiên TCP đã thiết lập. Nếu chưa xác nhận được, tạm dừng cặp HTTP để tránh đánh giá sai.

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

Đối với TC-08, giữ `sample=tests/pcap/tc02-icmp.pcap`, đổi `run_id` thành `TC-08-r01` cho lượt đầu và chạy lại khối lệnh trên. Đối chiếu SHA-256, mã lượt và cảnh báo với TC-02 ngoại tuyến đã đạt theo [tiêu chí TC-08](../tests/README.md).

## 3. Giám sát trực tiếp trong lab

Trên máy Snort, dùng `ip -br address` để xác định card nối mạng lab. Chỉ dùng tên ví dụ `ens33` nếu đúng là card đã xác nhận. Nếu khác, thay bằng tên thực tế trước khi chạy.

```bash
bash scripts/run.sh ens33
```

1. [run.sh](https://github.com/takasei1337/ATTT/blob/73d9212f94cf0ada2431d7c598ee0334386f64b7/scripts/run.sh) dùng `sudo` và ghi vào `results/logs/` dùng chung. Trước khi chạy, ghi lại các tệp và kích thước hiện có. Chỉ chạy một ca tại một thời điểm.
2. Chờ Snort sẵn sàng. Ghi giờ bắt đầu. Nếu sơ đồ khớp với mục 1, đặt `LAB_TARGET=192.168.56.20` trên máy phát trong cùng cửa sổ dòng lệnh dùng cho [TC-02](../tests/README.md). Thực hiện ca, ghi giờ kết thúc và đối chiếu Echo Request bằng bản ghi gói trên card lab.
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
3. Chạy TC-02 ngoại tuyến. Đặt Echo Request cạnh log thực tế và đối chiếu với kỳ vọng `[1:1000001:1]`, `ATTT LAB ICMP echo request` và chiều gói. Nếu thiếu cảnh báo, ghi nhận sai khác.
4. Chạy TC-08 vào thư mục mới, đối chiếu hai lượt rồi mở phiếu kết quả. Nêu một giới hạn thực tế của thử nghiệm.
5. Rà soát khung hình, che thông tin nhạy cảm và lưu video trên Google Drive của nhóm. Không đưa video vào Git.
