# Tài liệu xây dựng luật Snort (Rules)

## 1. Cấu trúc luật Snort
Một luật Snort gồm 2 phần chính:
- **Rule Header**: `action protocol src_ip src_port direction dst_ip dst_port`
- **Rule Options**: `(msg:"..."; sid:...; rev:...;)`

## 2. Bộ luật cục bộ
Các luật thực nghiệm được lưu tại `rules/local.rules`.
