#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${LEAN:=lean}"
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to a built mathlib checkout for Lean v4.20.0}"
export LEAN MATHLIB_ROOT
"$LEAN" --version | grep -F 'version 4.20.0,'
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for t in Precision Determinant Binary; do
  bash build.sh "$t.lean" | tee "$tmp/$t"
done
python3 -I - "$tmp" <<'PY'
import re,sys
from pathlib import Path
for name,n in (('Precision',8),('Determinant',6),('Binary',1)):
    expected=re.findall(r'^#print axioms (\S+)',Path(name+'.lean').read_text(),re.M)
    actual=re.findall(r"^'(\S+)' depends on axioms: \[(.*?)\]$", (Path(sys.argv[1])/name).read_text(),re.M)
    if len(set(expected))!=n or expected!=[s[0] for s in actual]:
        raise SystemExit('Mismatched axiom reports: '+name)
    allowed={'propext','Classical.choice','Quot.sound'}
    for result,deps in actual:
        if set(deps.split(', '))-allowed:
            raise SystemExit('Unexpected dependency for '+result)
    print(name,n,'axiom reports checked')
PY
