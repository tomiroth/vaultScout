#!/usr/bin/env bash
# Append a search/copy history entry to .opencode/search-history.log
#
# Usage: log-history.sh "<query>" "<source_note_path>" "<language>"
#   The code snippet is read from stdin.
#
# Example:
#   printf '%s' 'print("hello")' | ./log-history.sh "hello world" "20-Computing/23-Coding/python/hello.md" "python"

set -euo pipefail

QUERY="${1:?missing query}"
SOURCE="${2:?missing source note path}"
LANGUAGE="${3:-text}"
LOG_FILE="$(cd "$(dirname "$0")/../.." && pwd)/search-history.log"
TIMESTAMP="$(date '+%Y-%m-%dT%H:%M:%S')"

{
  printf -- '---\n'
  printf 'timestamp: %s\n' "$TIMESTAMP"
  printf 'query: %s\n' "$QUERY"
  printf 'source: %s\n' "$SOURCE"
  printf 'language: %s\n' "$LANGUAGE"
  printf 'copied: true\n'
  printf -- '---\n'
  printf '```%s\n' "$LANGUAGE"
  cat
  printf '```\n\n'
} >> "$LOG_FILE"

echo "logged to $LOG_FILE"
