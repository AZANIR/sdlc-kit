#!/usr/bin/env bash
# pre-compact.sh — runs on PreCompact and Stop. Persists a resume checkpoint
# so the next session continues instead of restarting. Fails soft.
set -uo pipefail
PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}"
MEM_URL="${AGENTMEMORY_SERVER_URL:-http://127.0.0.1:3111}"
PROJECT="$(basename "${PROJECT_DIR}")"

# Best-effort: read the current phase marker if a skill wrote one.
PHASE_FILE="${PROJECT_DIR}/.sdlc/state.json"
PHASE="unknown"; ARTIFACT="unknown"
if [ -f "$PHASE_FILE" ]; then
  PHASE="$(grep -o '"phase"[^,]*' "$PHASE_FILE" | head -1 || echo unknown)"
  ARTIFACT="$(grep -o '"artifact"[^,]*' "$PHASE_FILE" | head -1 || echo unknown)"
fi

if curl -fsS "${MEM_URL}/health" >/dev/null 2>&1; then
  curl -fsS -X POST "${MEM_URL}/store" \
    -H 'Content-Type: application/json' \
    -d "{\"project\":\"${PROJECT}\",\"kind\":\"checkpoint\",\"phase\":${PHASE:-\"unknown\"},\"artifact\":${ARTIFACT:-\"unknown\"},\"note\":\"RESUME HERE — language policy: EN machine / UK prose\"}" \
    >/dev/null 2>&1 \
    && echo "[memory] checkpoint persisted (${PHASE})" \
    || echo "[memory] WARNING: checkpoint store failed"
else
  echo "[memory] WARNING: server down at compaction — checkpoint NOT saved"
fi
exit 0
