#!/usr/bin/env bash
set -euo pipefail

cd "$RADAR_REPO"

total=0
files=0

{
  while IFS= read -r f; do
    lines=$(wc -l < "$f")
    rel="${f#./}"
    printf '{"metric": "loc/%s//total", "value": %d, "unit": "lines"}\n' "$rel" "$lines"
    total=$((total + lines))
    files=$((files + 1))
  done < <(find . -type d -name .lake -prune -o -type f -name '*.lean' -print)

  printf '{"metric": "loc//total", "value": %d, "unit": "lines"}\n' "$total"
  printf '{"metric": "loc//files", "value": %d}\n' "$files"
} >> "$RADAR_OUT"

echo "loc//total = $total lines across $files files"
