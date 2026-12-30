#!/bin/sh
# Prints cv/*.html to PDF with Chrome. Usage: cv/build.sh [output folder], public/ by default.
set -eu
cd "$(dirname "$0")/.."
out=${1:-public}
chrome=${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}
profile=$(mktemp -d)
trap 'rm -rf "$profile"' EXIT
mkdir -p "$out"
for lang in en es pt-br; do
  "$chrome" --headless --user-data-dir="$profile" --no-pdf-header-footer \
    --print-to-pdf="$out/Oniel-Gonzalez-CV-$lang.pdf" "file://$PWD/cv/$lang.html" 2>/dev/null
  test -s "$out/Oniel-Gonzalez-CV-$lang.pdf"
done
