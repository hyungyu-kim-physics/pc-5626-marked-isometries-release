#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to a built mathlib checkout}"
mapfile -t mods < <(awk '/^import /{gsub(/[.]/,"/",$2);print $2".olean"}' *.lean | LC_ALL=C sort -u)
cd "$MATHLIB_ROOT"
sha256sum lean-toolchain lake-manifest.json
cd .lake/build/lib/lean
sha256sum "${mods[@]}"
