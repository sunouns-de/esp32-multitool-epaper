#!/usr/bin/env bash
set -euo pipefail

IDF_VERSION="${IDF_VERSION:-v5.5.4}"
IDF_PATH="${IDF_PATH:-$HOME/esp/esp-idf}"

sudo dnf install -y \
  git wget flex bison gperf \
  python3 python3-pip python3-virtualenv python3-setuptools \
  cmake ninja-build ccache \
  dfu-util libusbx libusbx-devel \
  openssl-devel libffi-devel \
  usbutils

mkdir -p "$(dirname "$IDF_PATH")"

if [ -d "$IDF_PATH/.git" ]; then
  git -C "$IDF_PATH" fetch --tags --prune
  git -C "$IDF_PATH" checkout "$IDF_VERSION"
  git -C "$IDF_PATH" submodule update --init --recursive
else
  git clone --depth 1 --branch "$IDF_VERSION" --recursive --shallow-submodules \
    https://github.com/espressif/esp-idf.git "$IDF_PATH"
fi

"$IDF_PATH/install.sh" esp32s3

cat <<EOF

ESP-IDF ist installiert.

Für neue Terminals:
  . "$IDF_PATH/export.sh"

Oder hier im Projekt:
  . tools/idf-env.sh

Dann:
  idf.py set-target esp32s3
  idf.py build
  idf.py flash monitor

Falls Flashen an USB-Rechten scheitert:
  sudo usermod -aG dialout "$USER"
Danach einmal ab- und wieder anmelden.
EOF
