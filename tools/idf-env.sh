#!/usr/bin/env sh

IDF_PATH="${IDF_PATH:-$HOME/esp/esp-idf}"

if [ ! -f "$IDF_PATH/export.sh" ]; then
  printf 'ESP-IDF export script not found at %s\n' "$IDF_PATH/export.sh" >&2
  printf 'Run tools/install-fedora-esp-idf.sh or tools/install-arch-esp-idf.sh first, or set IDF_PATH.\n' >&2
  return 1 2>/dev/null || exit 1
fi

. "$IDF_PATH/export.sh"
