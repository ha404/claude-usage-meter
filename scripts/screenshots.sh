#!/bin/bash
# Regenerates the README screenshots in docs/ from sample data.
set -euo pipefail
cd "$(dirname "$0")/.."

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
BIN=$WORK/render
swiftc -o "$BIN" $(ls Sources/ClaudeUsageMeter/*.swift | grep -v App.swift) scripts/screenshots/main.swift

mkdir -p docs
"$BIN" docs
