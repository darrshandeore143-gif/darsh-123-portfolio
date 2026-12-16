#!/usr/bin/env bash
# backup_rotate.sh - tar.gz a directory with timestamp + keep newest N backups.
# Usage: ./backup_rotate.sh <source_dir> <backup_dir> [keep_count]
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 <source_dir> <backup_dir> [keep_count]" >&2
  exit 1
fi
SRC="$1"; DEST="$2"; KEEP="${3:-5}"

[[ -d "$SRC" ]] || { echo "Source not found: $SRC" >&2; exit 1; }
mkdir -p "$DEST"

timestamp=$(date +%Y%m%d-%H%M%S)
name=$(basename "$SRC")
archive="$DEST/${name}-${timestamp}.tar.gz"

tar -czf "$archive" -C "$(dirname "$SRC")" "$name"
echo "Created: $archive ($(du -h "$archive" | cut -f1))"

# Rotate: delete all but the newest $KEEP archives for this source.
# shellcheck disable=SC2012
ls -1t "$DEST/${name}"-*.tar.gz 2>/dev/null | tail -n "+$((KEEP + 1))" | while read -r old; do
  echo "Rotating out: $old"
  rm -f "$old"
done
echo "Backups kept: $(ls -1 "$DEST/${name}"-*.tar.gz 2>/dev/null | wc -l | tr -d ' ')"
