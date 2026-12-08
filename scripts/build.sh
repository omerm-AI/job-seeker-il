#!/usr/bin/env bash
# Rebuilds everything in dist/ from skills/ and chatgpt/. Run from the repo root.
set -euo pipefail
rm -rf dist && mkdir -p dist/skills
for s in skills/*/; do n=$(basename "$s"); (cd skills && zip -qr "../dist/skills/$n.zip" "$n"); done
zip -qr dist/job-seeker-il.plugin .claude-plugin skills README.md INSTALL.md CREDITS.md LICENSE
zip -qr dist/chatgpt-kit.zip chatgpt
zip -qr dist/job-seeker-il-all.zip README.md INSTALL.md CREDITS.md LICENSE dist/skills dist/chatgpt-kit.zip dist/job-seeker-il.plugin
echo "built dist/"
