#!/usr/bin/env bash
# From the extracted package, run bash reproduce.sh [all|python|lean].
# Set MATHLIB_ROOT to a built mathlib4 v4.20.0 checkout.
# Optionally set LEAN to the name or absolute path of the Lean 4.20.0 executable.
set -euo pipefail
export LC_ALL=C.UTF-8
cd -- "$(dirname -- "$0")"
mode="${1:-all}"
case "$mode" in all|python|lean) ;; *) echo 'Usage: bash reproduce.sh [all|python|lean]' >&2; exit 2;; esac
if (( $# > 1 )); then echo 'Unexpected arguments' >&2; exit 2; fi
for manifest in MANIFEST.sha256 reproduction/SHA256SUMS; do
  (cd -- "$(dirname -- "$manifest")"; sha256sum --strict --check --quiet "$(basename -- "$manifest")")
  echo "$manifest OK"
done
if [[ $mode != lean ]]; then
  python3 -I -B - <<'PY'
from importlib.metadata import version
from pathlib import Path
import sys
print(sys.version.split()[0])
for line in Path("reproduction/requirements.txt").read_text().splitlines():
    if not line.strip() or line.startswith("#"): continue
    pkg, required = line.strip().split("==")
    found = version(pkg)
    print(pkg, found)
    if found != required:
        raise SystemExit(f"Install the versions pinned in reproduction/requirements.txt (expected {required})")
PY
  bash reproduction/replay.sh
fi
if [[ $mode != python ]]; then
  : "${MATHLIB_ROOT:?Set MATHLIB_ROOT to a built mathlib4 v4.20.0 checkout}"
  MATHLIB_ROOT="$(cd -- "$MATHLIB_ROOT" && pwd -P)"
  export MATHLIB_ROOT
  LEAN="$(command -v "${LEAN:-lean}")" || { echo 'Lean not found' >&2; exit 1; }
  if [[ $LEAN != /* ]]; then LEAN="$PWD/$LEAN"; fi
  export LEAN
  cmp reproduction/formal/lean-toolchain "$MATHLIB_ROOT/lean-toolchain"
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  bash reproduction/formal/fingerprints.sh > "$tmp/actual"
  if ! diff -u reproduction/formal/oleans.sha256 "$tmp/actual"; then
    echo 'Mathlib build fingerprints differ. Checking sources against this local build.' >&2
  else
    echo 'Mathlib reference fingerprints match'
  fi
  bash reproduction/formal/replay.sh
fi
echo "PASS ($mode)"
