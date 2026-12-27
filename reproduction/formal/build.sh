#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
: "${LEAN:=lean}"
if [ -n "${MATHLIB_ROOT:-}" ]; then
  export LEAN_PATH="$MATHLIB_ROOT/.lake/build/lib/lean"
  for d in "$MATHLIB_ROOT"/.lake/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$d"; done
fi
"$LEAN" --version
"$LEAN" -DwarningAsError=true "${1:-Precision.lean}"
