#!/usr/bin/env bash
# health_check.sh - check HTTP endpoints + disk/memory, exit non-zero on failure.
# Usage: ./health_check.sh [url ...]   (defaults to http://localhost:8080/healthz)
set -uo pipefail

URLS=("$@")
[[ ${#URLS[@]} -eq 0 ]] && URLS=("http://localhost:8080/healthz")
DISK_THRESHOLD="${DISK_THRESHOLD:-85}"
fail=0

for url in "${URLS[@]}"; do
  code=$(curl -s -o /dev/null -w '%{http_code}' --max-time 5 "$url" || echo "000")
  if [[ "$code" == "200" ]]; then
    echo "OK    $url ($code)"
  else
    echo "FAIL  $url ($code)"
    fail=1
  fi
done

disk_used=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')
echo "Disk / usage: ${disk_used}% (threshold ${DISK_THRESHOLD}%)"
if [[ "$disk_used" -ge "$DISK_THRESHOLD" ]]; then
  echo "FAIL  disk usage above threshold"
  fail=1
fi

if command -v free >/dev/null 2>&1; then
  free -h | awk 'NR==2 {printf "Memory: %s used / %s total\n", $3, $2}'
fi

exit "$fail"
