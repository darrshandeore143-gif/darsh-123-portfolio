#!/usr/bin/env bash
# Smoke tests for the bash automation scripts. No network needed.
set -uo pipefail
cd "$(dirname "$0")/.."
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
pass=0; fail=0
check() { # check <name> <condition...>
  local name="$1"; shift
  if "$@" >/dev/null 2>&1; then echo "PASS $name"; pass=$((pass+1));
  else echo "FAIL $name"; fail=$((fail+1)); fi
}

# --- log analyzer ---
cat > "$TMP/access.log" <<'LOG'
192.168.1.10 - - [16/Dec/2026:10:00:00 +0530] "GET / HTTP/1.1" 200 1234
192.168.1.10 - - [16/Dec/2026:10:00:01 +0530] "GET /healthz HTTP/1.1" 200 56
192.168.1.11 - - [16/Dec/2026:10:00:02 +0530] "GET /missing HTTP/1.1" 404 128
192.168.1.12 - - [16/Dec/2026:10:00:03 +0530] "POST /api HTTP/1.1" 500 64
LOG
out=$(bash scripts/log_analyzer.sh "$TMP/access.log")
check "log total"        grep -q "Total requests  : 4" <<<"$out"
check "log 5xx count"    grep -q "5xx errors      : 1" <<<"$out"
check "log top ip"       grep -q "192.168.1.10" <<<"$out"

# --- backup rotation ---
mkdir -p "$TMP/data" "$TMP/backups"
echo hello > "$TMP/data/file.txt"
for i in 1 2 3; do
  bash scripts/backup_rotate.sh "$TMP/data" "$TMP/backups" 2 >/dev/null
  sleep 1
done
count=$(ls -1 "$TMP/backups"/data-*.tar.gz | wc -l | tr -d ' ')
check "backup rotation keeps 2" test "$count" -eq 2

# --- health check failure path (unreachable port must exit non-zero) ---
if bash scripts/health_check.sh "http://127.0.0.1:59999/healthz" >/dev/null 2>&1; then
  echo "FAIL health check detects down service"; fail=$((fail+1))
else
  echo "PASS health check detects down service"; pass=$((pass+1))
fi

echo "----"
echo "Passed: $pass  Failed: $fail"
[[ "$fail" -eq 0 ]]
