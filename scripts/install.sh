#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_DIR="${SNORT_BUILD_DIR:-${PROJECT_ROOT}/.build}"
DAQ_REPO="${DAQ_REPO:-https://github.com/snort3/libdaq.git}"
SNORT_REPO="${SNORT_REPO:-https://github.com/snort3/snort3.git}"
DAQ_REF="${DAQ_REF:-master}"
SNORT_REF="${SNORT_REF:-master}"

if [[ "$(uname -s)" != "Linux" ]]; then
    echo "[!] Script này chỉ hỗ trợ Ubuntu/Linux."
    exit 1
fi

if [[ -r /etc/os-release ]]; then
    . /etc/os-release
    if [[ "${ID:-}" != "ubuntu" ]]; then
        echo "[!] Script được kiểm tra cho Ubuntu 22.04/24.04."
        exit 1
    fi
else
    echo "[!] Không xác định được hệ điều hành."
    exit 1
fi

echo "[*] Cập nhật danh sách gói..."
sudo apt-get update

echo "[*] Cài đặt công cụ và thư viện build..."
sudo apt-get install -y \
    autoconf automake build-essential cmake git pkg-config \
    bison flex libpcap-dev libpcre2-dev libdumbnet-dev libnet1-dev \
    libhwloc-dev liblzma-dev libssl-dev libnghttp2-dev \
    libluajit-5.1-dev zlib1g-dev libunwind-dev libmnl-dev \
    libnetfilter-queue-dev uuid-dev libsqlite3-dev \
    libgoogle-perftools-dev

mkdir -p "${BUILD_DIR}"
cd "${BUILD_DIR}"

if [[ ! -d libdaq/.git ]]; then
    git clone "${DAQ_REPO}" libdaq
fi
git -C libdaq fetch --tags origin
git -C libdaq checkout "${DAQ_REF}"
git -C libdaq pull --ff-only origin "${DAQ_REF}" 2>/dev/null || true
cd libdaq
./bootstrap
./configure
make -j"$(nproc)"
sudo make install
cd ..

sudo ldconfig

if [[ ! -d snort3/.git ]]; then
    git clone "${SNORT_REPO}" snort3
fi
git -C snort3 fetch --tags origin
git -C snort3 checkout "${SNORT_REF}"
git -C snort3 pull --ff-only origin "${SNORT_REF}" 2>/dev/null || true
cd snort3
./configure_cmake.sh --prefix=/usr/local --enable-tcmalloc
cmake --build build -j"$(nproc)"
sudo cmake --install build
sudo ldconfig

echo "[*] Kiểm tra phiên bản đã cài:"
snort -V
