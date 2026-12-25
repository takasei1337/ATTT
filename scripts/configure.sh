#!/usr/bin/env bash
set -euo pipefail

# Script kiểm tra và đồng bộ cấu hình Snort 3
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG_FILE="${PROJECT_ROOT}/config/snort.lua"

echo "[*] Kiểm tra cấu hình Snort tại: ${CONFIG_FILE}"
snort -c "${CONFIG_FILE}" -T
