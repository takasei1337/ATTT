# Hướng dẫn thực nghiệm Snort 3 trong lab

[Kịch bản và mẫu đầu vào](../tests/README.md) · [Kết quả cùng nhật ký](../results/summary.md)

## 1. Chọn đúng bản chạy trong lab

Chạy Snort trên Ubuntu từ thư mục gốc của [bản tích hợp f31d479](https://github.com/takasei1337/ATTT/tree/f31d4796416189553fed9e6210a29960f7878767). Cấu hình và luật mẫu trong nhánh tài liệu `feature/testing` chưa đủ để chạy các ca này. Giữ hai thư mục riêng. Đặt `TESTING` trỏ tới bản tài liệu có PCAP, sau đó chuyển vào bản tích hợp. Ví dụ trên máy có hai bản sao như sau.

```bash
TESTING="$HOME/ATTT-testing"
cd "$HOME/ATTT"
```

### Môi trường VMware đã kiểm thử

| Thành phần | Giá trị tham chiếu | Cần xác nhận khi chạy |
|---|---|---|
| Máy phát | `192.168.56.10/24` | Đúng card mạng lab, không có đường ra Internet |
| Máy Ubuntu chạy Snort | `192.168.56.20/24` | Đích của TC-02 trực tiếp, cảm biến thấy gói đến |
| Mạng VMware cô lập | `192.168.56.0/24` | Dùng mạng host-only không có gateway ra ngoài |
| Cấu hình Snort | `HOME_NET = 192.168.56.0/24` | Cả hai máy thuộc mạng này, bốn luật cho phép nguồn `any` |
| Đầu ra | `alert_fast` ghi tệp | Thư mục riêng khi đọc PCAP, `results/logs/` khi chạy trực tiếp |

Máy ảo Ubuntu 24.04 LTS dùng Snort 3.13.3.0 và LibDAQ 3.0.29.0. Xem [phiên bản đã ghi](../results/environment/version.txt) và [hướng dẫn cài đặt](https://github.com/takasei1337/ATTT/tree/f31d4796416189553fed9e6210a29960f7878767/docs/setup.md).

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
2. Kiểm tra [cấu hình của Tú](https://github.com/takasei1337/ATTT/blob/f31d4796416189553fed9e6210a29960f7878767/config/snort.lua) có thể đọc `/usr/local/etc/snort/snort_defaults.lua`, nhận đúng biến mạng qua `ips.variables` và nạp `rules/local.rules` một lần. Không thêm `-R` khi tệp đã được nạp trong cấu hình.
3. [configure.sh](https://github.com/takasei1337/ATTT/blob/f31d4796416189553fed9e6210a29960f7878767/scripts/configure.sh) gọi `sudo snort -c … -T`. Lưu đầu ra và xác nhận mã thoát 0, không có lỗi cú pháp hoặc lỗi nghiêm trọng. Đối chiếu thông tin Snort nạp luật với bốn SID 1000001–1000004, revision 1. Lệnh `grep` chỉ cho biết nội dung tệp.
4. Nếu gặp lỗi `$HOME_NET`, sai đường dẫn hoặc chưa chứng minh được bốn luật đã nạp, ghi **Bị chặn** và gửi thông tin lỗi cho Tú. Với TC-05/06, kiểm tra thêm khả năng nhận diện HTTP trên phiên TCP đã thiết lập. Nếu chưa xác nhận được, tạm dừng cặp HTTP để tránh đánh giá sai.

## 2. Đọc PCAP ngoại tuyến

Khối Bash sau chạy mỗi ca trong một tiến trình riêng. Chạy sau khi đặt `TESTING` theo mục 1. Nếu kiểm tra SHA-256 thất bại, kiểm tra lại phiên bản và kiểu xuống dòng LF của hai tệp trong bản tích hợp.

```bash
(
  set -eu
  samples="$TESTING/tests/pcap"
  (cd "$samples" && sha256sum -c SHA256SUMS)
  sha256sum -c "$TESTING/results/environment/config-hash.txt"
  out=$(mktemp -d)
  echo "$out"
  snort -T -c config/snort.lua > "$out/validation.txt" 2>&1
  for id in 01 02 03 04 05 06 07 08; do
    key=$id
    if [ "$id" = 08 ]; then key=02; fi
    set -- "$samples"/tc"$key"-*.pcap
    [ "$#" -eq 1 ] && [ -f "$1" ] || exit 1
    log="$out/TC-$id"
    mkdir "$log"
    sha256sum config/snort.lua rules/local.rules "$1" > "$log/hash.txt"
    date -Is > "$log/start-time.txt"
    rc=0
    snort -c config/snort.lua -r "$1" -A alert_fast -l "$log" > "$log/console.txt" 2>&1 || rc=$?
    date -Is > "$log/end-time.txt"
    echo "$rc" > "$log/exit-code.txt"
    [ "$rc" -eq 0 ] || exit "$rc"
    wc -l "$log/alert_fast.txt"
    cat "$log/alert_fast.txt"
  done
  diff -s "$out/TC-02/alert_fast.txt" "$out/TC-08/alert_fast.txt" > "$out/TC-08/comparison.txt"
  cat "$out/TC-08/comparison.txt"
)
```

Đối chiếu số gói, SID và chiều truyền với [bảng kết quả](../results/summary.md). TC-08 phải dùng cùng đầu vào và phiên bản với TC-02. Đọc `console.txt` của TC-05 và TC-06 để xác nhận mỗi phiên có một GET và một phản hồi trong `http_inspect`. Cấu hình chính đã gắn dịch vụ HTTP với TCP 8000. Không cần tệp phụ.

### Checksum khi thu phiên mới

Khi bắt gói trên máy gửi, đối chiếu `tcpdump -nn -vv -r` với `bad_tcp4_checksum` trong log. Kiểm tra trạng thái ban đầu bằng `sudo ethtool -k ens33`. Trong lab này, nhóm tạm tắt TX offload bằng `sudo ethtool -K ens33 tx off` khi thu TC-05 và TC-06. Nếu TX ban đầu bật, khôi phục bằng `sudo ethtool -K ens33 tx on` sau khi thu. Thao tác này không sửa PCAP cũ. Không cần đổi cấu hình card khi đọc lại mẫu.

## 3. Giám sát trực tiếp trong lab

Trên máy Snort, dùng `ip -br address` để xác định card nối mạng lab. Chỉ dùng tên ví dụ `ens33` nếu đúng là card đã xác nhận. Nếu khác, thay bằng tên thực tế trước khi chạy.

```bash
bash scripts/run.sh ens33
```

1. [run.sh](https://github.com/takasei1337/ATTT/blob/f31d4796416189553fed9e6210a29960f7878767/scripts/run.sh) dùng `sudo` và ghi vào `results/logs/` dùng chung. Trước khi chạy, ghi lại các tệp và kích thước hiện có. Chỉ chạy một ca tại một thời điểm.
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
| FPR | FP / (FP + TN) | Tỷ lệ báo nhầm trên mẫu âm là bao nhiêu? |
| F1 | 2 × TP / (2 × TP + FP + FN) | Precision và Recall cân bằng đến mức nào? |

Ghi **Không xác định** nếu mẫu số bằng 0. Khi báo cáo, nêu số ca hợp lệ, số ca bị chặn, các SID đã thử và giới hạn của bộ mẫu nhỏ. Không suy rộng kết quả sang mạng thực tế.

## 6. Kịch bản quay demo

1. Giới thiệu sơ đồ lab, phiên bản Snort và SID đã bật. Cho thấy kết quả kiểm tra cấu hình.
2. Mở mẫu TC-01 và thống kê gói để người xem thấy có lưu lượng dù không có cảnh báo mục tiêu.
3. Chạy TC-02 ngoại tuyến. Đặt Echo Request cạnh log thực tế và đối chiếu với kỳ vọng `[1:1000001:1]`, `ATTT LAB ICMP echo request` và chiều gói. Nếu thiếu cảnh báo, ghi nhận sai khác.
4. Đặt TC-05 cạnh TC-06 để đối chiếu hai đường dẫn, số GET và SID 1000003.
5. Chạy TC-08 vào thư mục mới, đối chiếu hai lượt rồi mở phiếu kết quả. Nêu một giới hạn thực tế của thử nghiệm.
6. Rà soát khung hình, che thông tin nhạy cảm và lưu video trên Google Drive của nhóm. Không đưa video vào Git.
