#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LINUX_DIR="$ROOT/linux"

if [[ ! -d "$LINUX_DIR/.git" ]]; then
  "$ROOT/scripts/fetch-linux.sh"
fi

make -C "$LINUX_DIR" -j"$(nproc)" x86_64_defconfig
make -C "$LINUX_DIR" -j"$(nproc)" bzImage

cp "$LINUX_DIR/arch/x86/boot/bzImage" "$ROOT/lxxx-bzImage"
printf 'Built %s\n' "$ROOT/lxxx-bzImage"
