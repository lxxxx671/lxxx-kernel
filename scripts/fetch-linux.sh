#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LINUX_DIR="$ROOT/linux"

if [[ -d "$LINUX_DIR/.git" ]]; then
  git -C "$LINUX_DIR" fetch --depth 1 origin linux-6.12.y
  git -C "$LINUX_DIR" checkout -B linux-6.12.y FETCH_HEAD
else
  git clone --depth 1 --branch linux-6.12.y \
    https://github.com/gregkh/linux.git "$LINUX_DIR"
fi

git -C "$LINUX_DIR" describe --always --dirty
