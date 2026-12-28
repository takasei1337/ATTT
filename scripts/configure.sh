#!/usr/bin/env bash
set -euo pipefail

# Script kiểm tra và đồng bộ cấu hình Snort 3
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG_FILE="${PROJECT_ROOT}/config/snort.lua"

if ! command -v snort >/dev/null 2>&1; then
    echo "[!] Không tìm thấy lệnh snort. Chạy bash scripts/install.sh trước."
    exit 1
fi

if [[ ! -f "${CONFIG_FILE}" ]]; then
    echo "[!] Không tìm thấy file cấu hình: ${CONFIG_FILE}"
    exit 1
fi

echo "[*] Kiểm tra cấu hình Snort tại: ${CONFIG_FILE}"
sudo snort -c "${CONFIG_FILE}" -T
