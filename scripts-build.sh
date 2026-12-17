#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LLVM_CONFIG="${LLVM_CONFIG:-llvm-config-18}"
if ! command -v "$LLVM_CONFIG" >/dev/null 2>&1; then
  echo "error: cannot find $LLVM_CONFIG; install LLVM 18 development packages" >&2
  exit 1
fi
LLVM_DIR="$($LLVM_CONFIG --cmakedir)"
cmake -S "$ROOT" -B "$ROOT/build" -G Ninja \
  -DLLVM_DIR="$LLVM_DIR" -DCMAKE_BUILD_TYPE=Release
cmake --build "$ROOT/build" -j"${JOBS:-$(nproc)}"
ctest --test-dir "$ROOT/build" --output-on-failure
