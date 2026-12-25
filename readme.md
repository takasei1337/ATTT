# BẢNG PHÂN CHIA CÔNG VIỆC NHÓM

🌐 **Ngôn ngữ / Language / 言語:** **Tiếng Việt** | [English](readme.en.md) | [日本語](readme.ja.md)

**Đề tài:** Tìm hiểu về hệ thống phát hiện xâm nhập dựa trên Snort 3.

**Trưởng nhóm:** Cao Duy Thế Anh.

## 1. Phân công tổng thể

| Thành viên | Nhiệm vụ chính | Nhiệm vụ bổ sung |
|---|---|---|
| **Cao Duy Thế Anh (Trưởng nhóm)** | Nghiên cứu cơ chế phát hiện, xây dựng bộ luật Snort 3 | Điều phối, quản lý GitHub, tích hợp hệ thống, tổng hợp báo cáo |
| **Đức Anh** | Tổng quan và cơ sở lý thuyết về hệ thống phát hiện xâm nhập | Tổng hợp slide |
| **Nhi** | Kiến trúc và nguyên lý hoạt động của Snort 3 | Ứng dụng, ưu điểm, hạn chế và hướng phát triển |
| **Tú** | Xây dựng mô hình, cài đặt và cấu hình Snort 3 | Xây dựng script và hướng dẫn triển khai |
| **Tuấn** | Thực nghiệm phát hiện xâm nhập | Phân tích kết quả, quay video demo |

## 2. Phân công chi tiết

### Cao Duy Thế Anh – Trưởng nhóm, cơ chế phát hiện và xây dựng luật Snort 3

- Nghiên cứu cấu trúc Rule Header và Rule Option.
- Phân tích cơ chế phát hiện dựa trên chữ ký và luật.
- Nghiên cứu các loại luật và từ khóa trong Snort 3.
- Nghiên cứu những thay đổi về luật trong Snort 3.
- Xây dựng bộ luật phục vụ thực nghiệm (`local.rules`).
- Kiểm tra và hiệu chỉnh các luật.
- Khởi tạo và quản lý GitHub repository.
- Review Pull Request, tích hợp mã nguồn và quản lý phiên bản.
- Hỗ trợ triển khai, xử lý lỗi kỹ thuật.
- Điều phối và theo dõi tiến độ các thành viên.
- Tổng hợp và rà soát báo cáo cuối cùng.

**Sản phẩm:**
- Báo cáo và slide về cơ chế phát hiện, cấu trúc luật Snort 3.
- Bộ luật thực nghiệm.
- GitHub repository hoàn chỉnh.
- Báo cáo tổng hợp của nhóm.

### Đức Anh – Tổng quan và cơ sở lý thuyết

- Trình bày thực trạng an ninh mạng.
- Tìm hiểu các mối đe dọa xâm nhập mạng.
- Trình bày khái niệm IDS và IPS.
- Phân biệt NIDS và HIDS.
- Trình bày các phương pháp phát hiện xâm nhập.
- Tìm hiểu các thành phần của hệ thống IDS.
- Tổng hợp và thống nhất định dạng slide của nhóm.

**Sản phẩm:**
- Báo cáo và slide về tổng quan, cơ sở lý thuyết.
- Slide tổng hợp của nhóm.

### Nhi – Kiến trúc và nguyên lý hoạt động của Snort 3

- Giới thiệu phần mềm Snort và Snort 3.
- Trình bày các chế độ hoạt động.
- Nghiên cứu kiến trúc và các thành phần chính của Snort 3:
  - Data Acquisition (DAQ).
  - Packet Codecs.
  - Inspectors.
  - Detection Engine.
  - Loggers.
- Tìm hiểu cơ chế xử lý đa luồng (Multithreading).
- Tìm hiểu cơ chế cấu hình bằng Lua.
- Xây dựng sơ đồ kiến trúc và luồng xử lý gói tin.
- Phân tích ưu điểm, hạn chế và ứng dụng của Snort 3.
- Trình bày thách thức và hướng phát triển.

**Sản phẩm:**
- Báo cáo và slide về kiến trúc, nguyên lý hoạt động và ứng dụng của Snort 3.
- Sơ đồ kiến trúc và luồng xử lý gói tin.

### Tú – Triển khai và cấu hình hệ thống

- Thiết kế mô hình mạng thực nghiệm cô lập.
- Cài đặt môi trường máy ảo Ubuntu.
- Thiết lập kết nối mạng giữa các máy trong môi trường thực nghiệm.
- Cài đặt Snort 3 và LibDAQ 3.
- Cấu hình Snort 3 thông qua `snort.lua`.
- Tích hợp bộ luật do Thế Anh xây dựng.
- Cấu hình hệ thống ghi log và cảnh báo.
- Xây dựng script cài đặt, cấu hình và khởi chạy hệ thống.
- Kiểm tra cấu hình và hoạt động của hệ thống.
- Ghi lại quá trình cài đặt và triển khai.
- Viết tài liệu hướng dẫn triển khai trên GitHub.

**Sản phẩm:**
- Báo cáo và slide về quá trình triển khai.
- Môi trường thực nghiệm.
- Sơ đồ mạng.
- File cấu hình và script triển khai.
- Tài liệu hướng dẫn cài đặt và sử dụng.

### Tuấn – Thực nghiệm và phân tích kết quả

- Xây dựng các kịch bản kiểm thử trong môi trường lab.
- Xác định kết quả mong đợi của từng kịch bản.
- Tạo lưu lượng mạng phục vụ thực nghiệm.
- Kiểm thử lưu lượng bình thường và lưu lượng khớp luật phát hiện.
- Kiểm tra khả năng phát hiện của Snort 3.
- Thu thập cảnh báo và log.
- Đối chiếu kết quả thực tế với kết quả mong đợi.
- Phân tích cảnh báo đúng, cảnh báo sai và trường hợp bỏ sót trong phạm vi kiểm thử.
- Phối hợp với Thế Anh hiệu chỉnh luật.
- Phối hợp với Tú xử lý lỗi môi trường thực nghiệm.
- Lưu trữ kịch bản kiểm thử và kết quả trên GitHub.
- Chụp ảnh và quay video demo.
- Viết kết luận thực nghiệm.

**Sản phẩm:**
- Báo cáo và slide về thực nghiệm.
- Kịch bản kiểm thử.
- Bảng tổng hợp kết quả thực nghiệm.
- Log, hình ảnh minh chứng và video demo.

## 3. Quy trình phối hợp

### Giai đoạn 1 – Chuẩn bị

- Thế Anh: Thống nhất phương án kỹ thuật, khởi tạo GitHub repository.
- Đức Anh: Nghiên cứu tổng quan và cơ sở lý thuyết.
- Nhi: Nghiên cứu kiến trúc và nguyên lý hoạt động của Snort 3.
- Tú: Chuẩn bị môi trường triển khai.
- Tuấn: Chuẩn bị các kịch bản kiểm thử.

### Giai đoạn 2 – Triển khai song song

- Thế Anh xây dựng bộ luật Snort 3.
- Tú cài đặt, cấu hình và xây dựng script triển khai.
- Tuấn xây dựng kịch bản kiểm thử và xác định kết quả mong đợi.
- Đức Anh và Nhi hoàn thiện nội dung lý thuyết.

### Giai đoạn 3 – Tích hợp và thực nghiệm

- Thế Anh và Tú tích hợp bộ luật vào hệ thống.
- Tuấn thực hiện các kịch bản kiểm thử.
- Thế Anh, Tú và Tuấn phối hợp phân tích kết quả, xử lý lỗi và hiệu chỉnh hệ thống.
- Lưu trữ kết quả thực nghiệm trên GitHub.
- Hoàn thiện và phát hành phiên bản thực nghiệm `v1.0.0`.

### Giai đoạn 4 – Hoàn thiện sản phẩm

- Mỗi thành viên hoàn thiện báo cáo và slide của mình.
- Thế Anh tổng hợp và rà soát báo cáo.
- Đức Anh tổng hợp và thống nhất định dạng slide.
- Tuấn hoàn thiện video demo.
- Cả nhóm kiểm tra tính thống nhất giữa báo cáo, slide, mã nguồn và kết quả thực nghiệm.

## 4. Nguyên tắc làm việc chung

- Mỗi thành viên tự viết báo cáo và slide cho phần mình phụ trách theo template chung.
- Nội dung nghiên cứu phải có nguồn tham khảo rõ ràng.
- Ưu tiên sử dụng tài liệu chính thức của Snort 3 đối với nội dung kỹ thuật.
- Không áp dụng nguyên xi kiến trúc, cấu hình và hướng dẫn cài đặt của Snort 2 vào Snort 3.
- Phối hợp chặt chẽ trong quá trình thực nghiệm thông qua GitHub.
- Các hoạt động kiểm thử chỉ được thực hiện trong môi trường lab được kiểm soát.
- Các kết quả thực nghiệm phải có minh chứng thực tế, không tự tạo số liệu.
- Mỗi thành viên chịu trách nhiệm giải thích nội dung mình thực hiện.
- Chủ động cập nhật tiến độ và thông báo khi gặp khó khăn.

## 5. Template báo cáo và slide

- **Template báo cáo:** [Mẫu báo cáo BTL HUST](https://docs.google.com/document/d/1JDUE5Kima3DLZJdCL-pFhql79XD1H6R4n0R3FZappww/edit?usp=sharing).
- **Template slide:** [HUST RED 16:9](https://drive.google.com/drive/folders/1MdJ8yQPnWldjwvqQQoQDCW8Ktmahh-Dg?usp=sharing).
- **Công cụ soạn thảo:** Microsoft Word và Microsoft PowerPoint.
- **Lưu trữ tài liệu:** [Google Drive](https://drive.google.com/drive/folders/1Ow5CRKc_P680P8JNm1F3N2dCMsy7FO7X?usp=drive_link).
- **Tổng hợp báo cáo:** Cao Duy Thế Anh.
- **Tổng hợp slide:** Đức Anh.

## 6. Thống nhất môi trường kỹ thuật

| Thành phần | Phương án triển khai |
|---|---|
| Hệ thống phát hiện xâm nhập | Snort 3 |
| Hệ điều hành | Ubuntu 24.04 LTS |
| Phần mềm máy ảo | VMware |
| Thư viện thu thập gói tin | LibDAQ 3 |
| File cấu hình | `snort.lua` |
| File luật tùy chỉnh | `local.rules` |
| Định dạng cảnh báo | `alert_fast`, `alert_json` |
| Công cụ soạn thảo mã nguồn | Visual Studio Code |
| Quản lý phiên bản | Git |
| Quản lý mã nguồn | GitHub Private Repository |
| Quản lý tài liệu | [Google Drive](https://drive.google.com/drive/folders/1Ow5CRKc_P680P8JNm1F3N2dCMsy7FO7X?usp=drive_link) |
| Môi trường kiểm thử | Mạng lab cô lập |

Phiên bản cụ thể của Snort 3 và LibDAQ 3 được thống nhất sau khi kiểm tra khả năng cài đặt thực tế và ghi rõ trong tài liệu triển khai.

## 7. Quản lý mã nguồn và thực nghiệm trên GitHub

### 7.1. Thông tin repository

- **Tên repository:** `ATTT`
- **Quyền truy cập:** Public.
- **Người quản lý:** Cao Duy Thế Anh.
- **Thành viên phát triển:** Thế Anh, Tú và Tuấn.
- **Thành viên còn lại:** Được cấp quyền truy cập để tham khảo nội dung phục vụ báo cáo và slide.

### 7.2. Phân chia nhánh

| Nhánh | Phụ trách | Nội dung |
|---|---|---|
| `main` | Thế Anh | Phiên bản ổn định của hệ thống |
| `feature/rules` | Thế Anh | Xây dựng và hiệu chỉnh bộ luật |
| `feature/setup` | Tú | Cấu hình và script triển khai |
| `feature/testing` | Tuấn | Kịch bản và kết quả kiểm thử |

### 7.3. Cấu trúc repository

```text
ATTT/
├── readme.md
├── .gitignore
├── config/
│   └── snort.lua
├── rules/
│   └── local.rules
├── scripts/
│   ├── install.sh
│   ├── configure.sh
│   └── run.sh
├── tests/
│   ├── pcap/
│   └── README.md
├── results/
│   ├── logs/
│   ├── screenshots/
│   └── summary.md
└── docs/
    ├── setup.md
    ├── rules.md
    └── testing.md
```

### 7.4. Quy trình làm việc trên GitHub

1. Thế Anh khởi tạo repository và phân chia nhiệm vụ thông qua GitHub Issues.
2. Mỗi thành viên clone repository về máy cá nhân.
3. Thành viên thực hiện công việc trên nhánh được phân công.
4. Commit và push các thay đổi lên GitHub.
5. Tạo Pull Request khi hoàn thành một nhiệm vụ.
6. Thế Anh kiểm tra và merge các thay đổi đạt yêu cầu vào `main`.
7. Thực hiện kiểm thử tích hợp trên phiên bản mới nhất.
8. Sửa lỗi, cập nhật tài liệu và hoàn thiện hệ thống.
9. Tạo GitHub Release `v1.0.0` sau khi hệ thống được kiểm thử thành công.

### 7.5. Quy định quản lý mã nguồn

- Không push trực tiếp vào nhánh `main`.
- Mọi thay đổi mã nguồn phải thông qua Pull Request.
- Commit message phải mô tả rõ nội dung thay đổi (Tiếng việt + Tiêng anh).
- Các lỗi và nhiệm vụ phát sinh được quản lý bằng GitHub Issues.
- Không đưa mật khẩu, thông tin cá nhân hoặc dữ liệu mạng thật lên GitHub.
- Không đưa các file máy ảo, file cài đặt dung lượng lớn hoặc video demo lên repository.
- README phải có đầy đủ thông tin về dự án, môi trường, cách cài đặt và cách chạy thực nghiệm.
- Đảm bảo các thành viên có thể tái hiện thực nghiệm từ mã nguồn và tài liệu hướng dẫn.

## 8. Sản phẩm cuối cùng

| STT | Sản phẩm | Người phụ trách | Nơi lưu trữ |
|---|---|---|---|
| 1 | Báo cáo Word và PDF | Thế Anh | Google Drive |
| 2 | Slide PowerPoint | Đức Anh | Google Drive |
| 3 | Sơ đồ kiến trúc Snort 3 | Nhi | Google Drive |
| 4 | Bộ luật Snort 3 | Thế Anh | GitHub |
| 5 | File cấu hình và script triển khai | Tú | GitHub |
| 6 | Sơ đồ mạng và hướng dẫn triển khai | Tú | GitHub |
| 7 | Kịch bản kiểm thử | Tuấn | GitHub |
| 8 | Log và kết quả thực nghiệm | Tuấn | GitHub |
| 9 | Video demo | Tuấn | Google Drive |
| 10 | Phiên bản hệ thống hoàn chỉnh | Thế Anh, Tú, Tuấn | GitHub |

## 9. Nguồn tài liệu thống nhất

- Slide bài giảng do giảng viên cung cấp.
- Báo cáo tham khảo chủ đề Phát hiện xâm nhập mạng.
- [Trang chủ Snort](https://www.snort.org/).
- [Snort 3 Documentation](https://docs.snort.org/).
- [Snort 3 – GitHub](https://github.com/snort3/snort3).
- [Snort 3 LibDAQ – GitHub](https://github.com/snort3/libdaq).

Báo cáo tham khảo được sử dụng làm cơ sở nghiên cứu và tham khảo cách tổ chức nội dung. Các nội dung kỹ thuật riêng của Snort 3 cần được đối chiếu với tài liệu chính thức trước khi đưa vào báo cáo.

**Lưu ý triển khai:** Môi trường kỹ thuật, cấu trúc repository và quy trình GitHub là phương án thống nhất của nhóm. Khả năng tương thích của các phiên bản phần mềm, nội dung template và kết quả thực nghiệm cần được kiểm tra thực tế trong quá trình thực hiện.