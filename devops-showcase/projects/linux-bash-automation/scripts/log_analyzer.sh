#!/usr/bin/env bash
# log_analyzer.sh - summarise a web-server style access log.
# Usage: ./log_analyzer.sh <logfile>
# Expected format (combined-ish): IP - - [date] "METHOD /path HTTP/x" STATUS SIZE
set -euo pipefail

if [[ $# -ne 1 || ! -f "$1" ]]; then
  echo "Usage: $0 <logfile>" >&2
  exit 1
fi
LOG_FILE="$1"

total=$(wc -l < "$LOG_FILE" | tr -d ' ')
echo "Log file        : $LOG_FILE"
echo "Total requests  : $total"
echo
echo "Top 5 client IPs:"
awk '{print $1}' "$LOG_FILE" | sort | uniq -c | sort -rn | head -5 || true
echo
echo "Status code counts:"
awk '{print $9}' "$LOG_FILE" | grep -E '^[0-9]{3}$' | sort | uniq -c | sort -rn || true
echo
echo "Top 5 requested paths:"
awk '{print $7}' "$LOG_FILE" | sort | uniq -c | sort -rn | head -5 || true
echo
errors=$(awk '$9 ~ /^5/ {c++} END {print c+0}' "$LOG_FILE")
echo "5xx errors      : $errors"
if [[ "$total" -gt 0 ]]; then
  awk -v e="$errors" -v t="$total" 'BEGIN {printf "Error rate      : %.2f%%\n", (e/t)*100}'
fi
