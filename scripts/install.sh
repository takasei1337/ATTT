#!/usr/bin/env bash
set -euo pipefail

# Script cài đặt Snort 3 trên Ubuntu
echo "[*] Cập nhật danh sách gói..."
sudo apt-get update -y

echo "[*] Cài đặt các gói phụ thuộc..."
sudo apt-get install -y build-essential libpcap-dev libpcre2-dev libdumbnet-dev \
    bison flex zlib1g-dev liblzma-dev openssl libssl-dev \
    libnghttp2-dev libluajit-5.1-dev pkg-config cmake git

echo "[*] Hoàn tất chuẩn bị môi trường. Tiếp tục cài đặt libdaq và snort3 theo docs/setup.md."
