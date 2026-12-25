# Tài liệu kiểm thử và thực nghiệm

## 1. Chạy kiểm thử trực tiếp trên interface
```bash
bash scripts/run.sh eth0
```

## 2. Chạy kiểm thử với file PCAP
```bash
snort -c config/snort.lua -r tests/pcap/<ten_file>.pcap -A alert_fast -l results/logs
```

## 3. Lưu kết quả
- Log cảnh báo: `results/logs/`
- Ảnh chụp màn hình: `results/screenshots/`
