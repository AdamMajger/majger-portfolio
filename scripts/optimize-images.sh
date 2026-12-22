#!/usr/bin/env bash
# Creates a .webp next to every .jpg/.jpeg/.png in site/work that has none
# (max 2400px on the long side, quality 82). The build prefers the .webp.
# Originals are kept. Usage: scripts/optimize-images.sh && node scripts/build-projects.js
cd "$(dirname "$0")/.." || exit 1
find site/work -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' \) -print0 |
while IFS= read -r -d '' f; do
  out="${f%.*}.webp"
  [ -e "$out" ] && continue
  convert "$f" -resize '2400x2400>' -quality 82 "$out" && echo "✓ $out"
done
