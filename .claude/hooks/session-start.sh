#!/usr/bin/env bash
# session-start.sh — runs at every Claude Code SessionStart.
# Responsibilities:
#   1. Ensure the agentmemory server is up (start it if not).
#   2. Inject recalled context for the current project.
#   3. Announce available SDLC skills so autonomous triggering is reliable.
# Fails soft: if memory is unavailable, we degrade to MCP-only and keep going.

set -uo pipefail
PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}"
MEM_URL="${AGENTMEMORY_SERVER_URL:-http://127.0.0.1:3111}"

echo "── SDLC-Kit session bootstrap ──────────────────────────────"

# 1. Memory server ---------------------------------------------------------
if curl -fsS "${MEM_URL}/health" >/dev/null 2>&1; then
  echo "[memory] server reachable at ${MEM_URL}"
else
  echo "[memory] server not reachable — attempting to start it"
  if [ -x "${PROJECT_DIR}/scripts/memory-up.sh" ]; then
    nohup "${PROJECT_DIR}/scripts/memory-up.sh" >/tmp/agentmemory.log 2>&1 &
    sleep 3
    if curl -fsS "${MEM_URL}/health" >/dev/null 2>&1; then
      echo "[memory] server started"
    else
      echo "[memory] WARNING: could not start native server — fall back to MCP (npx -y @agentmemory/mcp)"
    fi
  else
    echo "[memory] WARNING: scripts/memory-up.sh missing — fall back to MCP"
  fi
fi

# 2. Inject recalled context ----------------------------------------------
if curl -fsS "${MEM_URL}/health" >/dev/null 2>&1; then
  echo "[memory] recalling project context…"
  curl -fsS "${MEM_URL}/recall?project=$(basename "${PROJECT_DIR}")&limit=8" 2>/dev/null \
    || echo "[memory] nothing to recall yet (fresh project)"
fi

# 3. Announce skills (reliability boost for autonomous triggering) ---------
echo ""
echo "[skills] SDLC phases available — invoke by command or let Claude trigger them:"
echo "  /constitution  → memory/constitution.md   (principles, run once)"
echo "  /specify       → specs/<f>/spec.md         (WHAT & WHY)"
echo "  /plan          → specs/<f>/plan.md + ADRs  (HOW, architecture)"
echo "  /tasks         → specs/<f>/tasks.md        (ordered, testable units)"
echo "  /design        → design-system/MASTER.md   (UI/UX, only if user-facing)"
echo "  /implement     → code + tests (TDD)"
echo "  /review        → specs/<f>/review.md       (acceptance checklist)"
echo "  /ship          → release + security-scan gate"
echo "  /skills-audit  → health-check the skill bundle"
echo "  /memory-sync   → force-persist a checkpoint"
echo ""
echo "[policy] EN for machine instructions • UK for human prose. Re-assert after /clear."
echo "────────────────────────────────────────────────────────────"
exit 0
