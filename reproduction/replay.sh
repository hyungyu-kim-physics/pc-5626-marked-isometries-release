#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for f in verify residue decide check_marked depth5 independent_binary index_rc4 spin5 probe_break; do
 log=$f
 if [ "$f" = check_marked ]; then log=marked; fi
 python3 -I -B -W error "$f.py" > "$tmp/$log.log"
 diff -u "$log.log" "$tmp/$log.log"
 echo "$f PASSED"
done
