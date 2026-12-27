#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp submission/PC5626.tex "$tmp/"
(cd "$tmp"
 for i in 1 2 3; do pdflatex -no-shell-escape -halt-on-error -interaction=nonstopmode PC5626.tex > "pass$i" || { tail -40 "pass$i"; exit 1; }; done
 if grep -E 'Overfull|Underfull|undefined references|multiply defined|LaTeX Warning|Package .* Warning|Missing character' PC5626.log; then exit 1; fi)
pdftotext submission/PC5626.pdf "$tmp/original"
pdftotext "$tmp/PC5626.pdf" "$tmp/rebuilt"
diff -u "$tmp/original" "$tmp/rebuilt"
echo "PASS PC5626 three passes, extracted PDF text and box checks"
