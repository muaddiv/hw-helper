#!/usr/bin/env bash
# Builds dist/<skill>.zip for claude.ai upload. Each zip is self-contained.
set -euo pipefail
cd "$(dirname "$0")"
rm -rf dist && mkdir dist
for d in skills/*/; do
  s=$(basename "$d")
  mkdir -p "$d/references"
  cp shared/rules.md shared/workflow.md "$d/references/"
  (cd skills && zip -qr "../dist/$s.zip" "$s" -x '*.DS_Store')
  echo "built dist/$s.zip"
done
