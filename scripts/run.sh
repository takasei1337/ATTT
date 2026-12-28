#!/usr/bin/env bash
set -euo pipefail

# Script chạy Snort 3 ở chế độ giám sát giao diện mạng
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG_FILE="${PROJECT_ROOT}/config/snort.lua"
LOG_DIR="${PROJECT_ROOT}/results/logs"
IFACE="${1:-eth0}"

if ! command -v snort >/dev/null 2>&1; then
    echo "[!] Không tìm thấy lệnh snort. Chạy bash scripts/install.sh trước."
    exit 1
fi

if [[ ! -f "${CONFIG_FILE}" ]]; then
    echo "[!] Không tìm thấy file cấu hình: ${CONFIG_FILE}"
    exit 1
fi

mkdir -p "${LOG_DIR}"

echo "[*] Khởi chạy Snort trên interface: ${IFACE}"
cd "${PROJECT_ROOT}"
sudo snort -c "${CONFIG_FILE}" -i "${IFACE}" -A alert_fast -l "${LOG_DIR}"
