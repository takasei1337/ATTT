# Bộ luật phát hiện Snort 3 của nhóm ATTT

[Luật nguồn](../rules/local.rules) · [Issue #2](https://github.com/takasei1337/ATTT/issues/2) · [Kịch bản của Tuấn tại df807a7](https://github.com/takasei1337/ATTT/blob/df807a7065667046e94894b02defe5e46f493f61/tests/README.md)

Bốn luật dùng hành động `alert` để quan sát các dấu hiệu trong lab. Một yêu cầu ping, một kết nối hoặc một tên miền thử nghiệm có thể hoàn toàn hợp lệ. Cần đối chiếu ngữ cảnh trước khi kết luận có xâm nhập. Tám ca dùng chung bốn luật vì các đối chứng âm và lượt lặp lại cần xét cùng SID với ca dương.

## 1. Phiếu đối chiếu trước khi chạy

Có thể chép bảng này vào mục 2 của phiếu kết quả trên nhánh `feature/testing`. Đây là **kỳ vọng thiết kế**. Tuấn ghi kết quả thực đo riêng cho từng lượt.

| Ca | GID:SID:REV | Thông báo nguyên văn | Điều kiện và kỳ vọng |
|---|---|---|---|
| TC-01, TC-02 | `1:1000001:1` | ATTT LAB ICMP echo request | Phiên TCP nền không sinh SID này. Một Echo Request IPv4 loại 8, mã 0 hướng vào HOME_NET phải sinh cảnh báo. |
| TC-03, TC-04 | `1:1000002:1` | ATTT LAB TCP SYN rate exceeded | Cờ S duy nhất, đếm theo IP nguồn trong 10 giây. Bốn lần khớp chưa báo, lần thứ năm báo lần đầu. |
| TC-05, TC-06 | `1:1000003:1` | ATTT LAB HTTP marker-a path | Phiên đã thiết lập, chiều đến máy chủ. Path chuẩn hóa đúng `/lab/marker-a` có cảnh báo, `/lab/marker-b` không có. |
| TC-07 | `1:1000004:1` | ATTT LAB DNS marker.test A query | Truy vấn chuẩn UDP đến cổng 53, một câu hỏi A/IN cho `marker.test` ở dạng không nén. |
| TC-08 | Như TC-02 | ATTT LAB ICMP echo request | Dùng lại đúng PCAP đã đạt của TC-02 trong tiến trình mới. Đối chiếu SID, rev, thông báo, chiều và số lần. |

## 2. Cách đọc và hiệu chỉnh

Header có dạng `action protocol src_ip src_port -> dst_ip dst_port`. Các tùy chọn trong ngoặc mô tả điều kiện và định danh. `msg` giúp đọc log, `sid` xác định luật, `rev` theo dõi phiên bản. Dùng GID mặc định 1 cho các luật văn bản trong bộ này. Giữ SID và tăng rev khi sửa điều kiện của một luật đã bàn giao.

Theo [mô hình của Tú](https://github.com/takasei1337/ATTT/blob/db1fae16b9051f9ced755df0c8cca58e71e1d4a0/docs/setup.md), máy phát và cảm biến cùng thuộc `192.168.56.0/24`. Với `EXTERNAL_NET = !$HOME_NET`, đặt nguồn là EXTERNAL_NET sẽ loại máy phát nội bộ. Vì vậy nguồn là `any`, đích là `$HOME_NET`. Phải nạp đúng biến mạng trong `ips.variables` và kiểm tra cả một mẫu có đích ngoài dải. Chỉ dùng trong mạng thử cô lập.

### ICMP · 1000001

Ví dụ cũ trong repo chỉ là chú thích và không phân biệt loại ICMP. Luật đầu tiên hoạt động dùng `itype:8` và `icode:0` để tách yêu cầu khỏi phản hồi IPv4. TC-01 kiểm tra lưu lượng nền, TC-02 xác nhận đường ghi log. Một gói Echo Reply không được tính là yêu cầu thứ hai.

### TCP · 1000002

`flags:S` yêu cầu đúng cờ SYN. `flow:stateless` cho phép xét gói trước khi có phiên hoàn chỉnh. `detection_filter` áp dụng sau khi các điều kiện khác đã khớp. Với `by_src`, `count 4`, `seconds 10`, cần **vượt** bốn lần, nên K = 5. Dùng năm gói cùng nguồn, cổng nguồn phân biệt, gói cuối cách gói đầu dưới 10 giây. Ca âm giữ nguyên bốn gói đầu. Tách tiến trình giữa hai ca.

Luật đếm số lần khớp, không đo số cổng khác nhau. Kết nối hợp lệ đồng thời hay truyền lại cũng có thể làm vượt ngưỡng. Mức 4 được chọn để kiểm tra biên trong lab. Muốn thay đổi ngưỡng phải ghi lại mức nền, tăng rev và chạy lại cả cặp.

### HTTP · 1000003

Snort 3 cho phép dùng dịch vụ `http` trong header. Inspector HTTP phải nhận diện được yêu cầu rõ. `http_uri:path` chọn thành phần đường dẫn đã chuẩn hóa trước khi `content` xét dữ liệu. Dấu hiệu dài 13 byte, cửa sổ tìm kiếm bắt đầu ở byte 0 và dài đúng 13 byte. `isdataat:!0,relative` đòi hỏi không còn byte sau chuỗi trong path.

| URI | Kỳ vọng | Lý do |
|---|---|---|
| `/lab/marker-a?mode=demo` | Có | Query nằm ngoài path |
| `/lab/marker-aa` | Không | Dư một byte |
| `/home?url=/lab/marker-a` | Không | Chuỗi chỉ có trong query |

Giữ nguyên máy chủ, phương thức và cổng ở TC-05/06. PCAP cần đủ quá trình bắt tay và yêu cầu. Luật không giải mã TLS. Nếu không thấy cảnh báo, kiểm tra nhận diện dịch vụ và luồng TCP trước khi nới điều kiện.

### DNS · 1000004

Các vị trí dưới đây tính từ byte 0 của dữ liệu UDP. Bộ so khớp chỉ nhận dạng cấu trúc câu hỏi quy định, không xác thực toàn bộ bản tin DNS.

| Vị trí | Ràng buộc |
|---|---|
| 2 | Byte cao của cờ nhỏ hơn 8, tức QR = 0 và opcode = 0 |
| 4–5 | `00 01` là một câu hỏi |
| 12–24 | `06 marker 04 test 00` là tên gồm hai nhãn và byte kết thúc, bỏ qua hoa thường |
| 25–28 | `00 01 00 01` là loại A, lớp IN |

Truy vấn AAAA, câu hỏi nén, DNS qua TCP và DNS mã hóa nằm ngoài phạm vi. Không cần phân giải thành công để luật phát hiện câu hỏi.

## 3. Kiểm tra và tích hợp

Từ thư mục gốc của **bản tích hợp** trong lab Ubuntu, xác nhận cấu hình nạp đúng một bản luật, có biến HOME_NET và các inspector cần thiết. Đường dẫn và biến trong cấu hình khung có thể khác bản tích hợp. Nếu `snort.lua` đã include luật thì không nạp lại bằng `-R`.

```bash
snort -V
sha256sum config/snort.lua rules/local.rules
bash scripts/configure.sh
```

- Dừng nếu có lỗi, biến chưa định nghĩa, sai đường dẫn hoặc thiếu bằng chứng bốn SID đã được nạp. Kiểm tra cú pháp thành công mới là bước đầu.
- Đọc từng mẫu đã kiểm tra bằng tiến trình mới, thư mục log mới. Chỉ chạy trong lab, theo [quy trình thực nghiệm](https://github.com/takasei1337/ATTT/blob/df807a7065667046e94894b02defe5e46f493f61/docs/testing.md).
- Ghi SID mục tiêu, số gói, thời điểm, chiều, mã lượt và minh chứng. Thiếu dữ liệu thì ghi “Bị chặn”. Không coi việc thiếu log là bằng chứng cho ca âm.
- Khi kết quả khác kỳ vọng, đối chiếu gói gốc, cấu hình và phiên bản trước khi sửa luật. Không tính TC-08 như một mẫu độc lập.

### Kiểm tra tách biệt khi cấu hình nhóm chưa sẵn sàng

Khi chạy trực tiếp `snort -c config/snort.lua -T` với bốn luật, cấu hình tại `33da1ce` và `db1fae1` đều báo `undefined variable in the string: $HOME_NET`. Gán biến Lua ở đầu tệp chưa đủ nếu `ips.variables` chưa nhận được bảng biến. Hai bản này cũng chưa thiết lập đầy đủ xử lý HTTP. Cần kiểm tra lại với Tú trước khi nghiệm thu.

Trong lúc chờ, có thể kiểm tra **riêng bộ luật** từ gốc repo với bản `snort.lua` chuẩn đi kèm Snort 3, khác với cấu hình của nhóm. Bản chuẩn phải còn nguyên các inspector và không nạp sẵn `local.rules`. Điều chỉnh đường dẫn nếu cài ở nơi khác.

```bash
export SNORT_LUA_PATH=/usr/local/etc/snort
snort -c "$SNORT_LUA_PATH/snort.lua" \
  --lua "ips.variables.nets.HOME_NET = '192.168.56.0/24'" \
  -R "$PWD/rules/local.rules" -T
```

Cách kiểm tra riêng này đã nạp được bốn luật trên Snort 3.13.3.0 và LibDAQ 3.0.29.0 trong WSL Ubuntu 26.04 cô lập. Cấu hình chuẩn còn có các luật nhận dạng tệp. Đối chiếu bốn SID của nhóm thay vì dùng tổng số luật làm tiêu chí. Kết quả nghiệm thu trên VMware Ubuntu 24.04 phải ghi riêng.

## 4. Tài liệu chính thức

- [Header và dịch vụ](https://docs.snort.org/rules/headers/protocols) · [Rule options](https://docs.snort.org/rules/options/) · [Cấu hình Snort 3](https://docs.snort.org/start/configuration)
- [itype](https://docs.snort.org/rules/options/non_payload/itype) · [icode](https://docs.snort.org/rules/options/non_payload/icode) · [flags](https://docs.snort.org/rules/options/non_payload/flags) · [flow](https://docs.snort.org/rules/options/non_payload/flow) · [detection_filter](https://docs.snort.org/rules/options/post/detection_filter)
- [HTTP trong Snort 3](https://docs.snort.org/rules/options/payload/http/) · [http_uri](https://docs.snort.org/rules/options/payload/http/uri) · [content](https://docs.snort.org/rules/options/payload/content) · [isdataat](https://docs.snort.org/rules/options/payload/isdataat) · [byte_test](https://docs.snort.org/rules/options/payload/byte_test)
