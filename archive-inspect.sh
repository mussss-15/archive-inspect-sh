#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: bash archive-inspect.sh <archive-file>"
  echo "List contents of tar, tar.gz, tar.bz2, tar.xz, or zip archives."
}

if [[ "${1:-}" == "--help" || "${1:-}" == "-h" || $# -eq 0 ]]; then
  usage
  exit $([[ "${1:-}" == "--help" || "${1:-}" == "-h" ]] && echo 0 || echo 1)
fi

file="$1"
if [[ ! -f "$file" ]]; then
  echo "Error: file not found: $file" >&2
  exit 1
fi

case "$file" in
  *.tar) tar -tvf "$file" ;;
  *.tar.gz|*.tgz) tar -ztvf "$file" ;;
  *.tar.bz2|*.tbz2) tar -jtvf "$file" ;;
  *.tar.xz|*.txz) tar -Jtvf "$file" ;;
  *.zip)
    if command -v unzip >/dev/null 2>&1; then
      unzip -l "$file"
    else
      echo "Error: unzip is required for .zip files." >&2
      exit 1
    fi
    ;;
  *)
    echo "Error: unsupported archive format: $file" >&2
    exit 1
    ;;
esac
