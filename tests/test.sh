#!/usr/bin/env bash
# Usage: tests/test.sh <path-to-executable>
set -euo pipefail

output="$("$1" | tr -d '\r')"
if [[ "$output" != "Hello World!" ]]; then
  echo "Unexpected output: '$output'" >&2
  exit 1
fi
echo "OK"
