#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
REPO_ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)
LOG_DIR="$REPO_ROOT/workspace/active/Codex-Dialogue-Log"
LAUNCHD_LOG_DIR="$HOME/Library/Logs"
DATE=$(date +%F)
TIME=$(date +%H:%M)
LOG_FILE="$LOG_DIR/$DATE.md"

push=false
summary_file=""

while [ "$#" -gt 0 ]; do
  case "$1" in
    --push)
      push=true
      ;;
    --summary-file)
      shift
      summary_file="${1:-}"
      ;;
    --help)
      echo "Usage: $0 [--summary-file FILE] [--push]"
      exit 0
      ;;
  esac
  shift
done

summary_tmp=$(mktemp)
trap 'rm -f "$summary_tmp"' EXIT

if [ -n "$summary_file" ]; then
  cat "$summary_file" > "$summary_tmp"
else
  cat > "$summary_tmp"
fi

if [ -z "$(tr -d '[:space:]' < "$summary_tmp")" ]; then
  echo "No summary provided. Pass --summary-file or pipe summary text on stdin." >&2
  exit 1
fi

mkdir -p "$LOG_DIR"
mkdir -p "$LAUNCHD_LOG_DIR"

if [ ! -f "$LOG_FILE" ]; then
  cat > "$LOG_FILE" <<EOF
# $DATE

## Session Summary

This file records the main conversation thread for today in the active workspace.

## Log

EOF
fi

append_tmp=$(mktemp)
trap 'rm -f "$summary_tmp" "$append_tmp"' EXIT

{
  printf '### %s\n\n' "$TIME"
  cat "$summary_tmp"
  printf '\n'
} > "$append_tmp"

awk -v insert_file="$append_tmp" '
  BEGIN {
    inserted = 0
    while ((getline line < insert_file) > 0) {
      insert = insert line "\n"
    }
    close(insert_file)
  }
  {
    print
    if (!inserted && $0 == "## Log") {
      print ""
      printf "%s", insert
      inserted = 1
    }
  }
  END {
    if (!inserted) {
      print ""
      printf "%s", insert
    }
  }
' "$LOG_FILE" > "$LOG_FILE.tmp"
mv "$LOG_FILE.tmp" "$LOG_FILE"

cd "$REPO_ROOT"
git add "$LOG_FILE"

if git diff --cached --quiet -- "$LOG_FILE"; then
  echo "No changes to commit."
  exit 0
fi

git commit -m "docs: update dialogue log $DATE"

if [ "$push" = true ]; then
  git push
fi
