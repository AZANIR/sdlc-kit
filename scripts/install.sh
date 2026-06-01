#!/usr/bin/env bash
# install.sh — drop the SDLC kit into a target project.
# Usage: ./scripts/install.sh /path/to/your/project
set -euo pipefail
TARGET="${1:?Usage: install.sh <target-project-dir>}"
HERE="$(cd "$(dirname "$0")/.." && pwd)"

echo "Installing SDLC-Kit into: ${TARGET}"
mkdir -p "${TARGET}"
cp -R "${HERE}/.claude"     "${TARGET}/.claude"
cp -R "${HERE}/templates"   "${TARGET}/templates"
cp -R "${HERE}/scripts"     "${TARGET}/scripts"
cp -R "${HERE}/docs"        "${TARGET}/docs"
mkdir -p "${TARGET}/memory" "${TARGET}/specs" "${TARGET}/.sdlc"
[ -f "${TARGET}/CLAUDE.md" ] && echo "NOTE: ${TARGET}/CLAUDE.md exists — merge manually." \
  || cp "${HERE}/CLAUDE.md" "${TARGET}/CLAUDE.md"
[ -f "${TARGET}/memory/constitution.md" ] || cp "${HERE}/memory/constitution.md" "${TARGET}/memory/constitution.md"
chmod +x "${TARGET}/.claude/hooks/"*.sh "${TARGET}/scripts/"*.sh 2>/dev/null || true

echo "Done. Next:"
echo "  1) cd ${TARGET}"
echo "  2) (optional) install agentmemory — see docs/MEMORY.md"
echo "  3) open Claude Code and run:  /constitution"
