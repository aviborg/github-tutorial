#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
python3 - <<'PY'
import re
import yaml

with open(".github/labels.yml", encoding="utf-8") as labels_file:
    labels = yaml.safe_load(labels_file)

for label in labels:
    color = label["color"]
    if not isinstance(color, str) or not re.fullmatch(r"[0-9a-fA-F]{6}", color):
        raise SystemExit(f"Invalid color for {label['name']}: {color!r}")

print("OK")
PY
