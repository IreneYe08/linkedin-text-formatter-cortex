#!/usr/bin/env bash
set -euo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${HOME}/.cortex/skills/linkedin-text-formatter"

mkdir -p "${HOME}/.cortex/skills"
rm -rf "$TARGET"
cp -R "$REPO" "$TARGET"

echo "Installed to: $TARGET"
echo "Test: python \"$TARGET/scripts/linkedin_post.py\" --self-test"
echo "Restart Cortex Agent or open a new session to load the skill."
