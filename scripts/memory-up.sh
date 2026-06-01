#!/usr/bin/env bash
# memory-up.sh — launch the agentmemory native engine + server on :3111.
# Local-only, no external API. Embeddings via @xenova/transformers.
# If the native iii-engine binary is unavailable, this prints how to use the MCP fallback.
set -uo pipefail
PORT="${AGENTMEMORY_PORT:-3111}"

if command -v agentmemory >/dev/null 2>&1; then
  echo "[memory] starting agentmemory server on :${PORT} (local embeddings)…"
  AGENTMEMORY_EMBEDDINGS=local agentmemory serve --port "${PORT}"
  exit $?
fi

if command -v npx >/dev/null 2>&1; then
  echo "[memory] 'agentmemory' CLI not found — trying npx package…"
  AGENTMEMORY_EMBEDDINGS=local npx -y @agentmemory/server --port "${PORT}" && exit 0
fi

cat <<'MSG'
[memory] Could not start the native agentmemory server.
         The iii-engine native binary (v0.11.2) may not be installed for this OS.
         FALLBACK (MCP-only): configure the MCP server instead —
             npx -y @agentmemory/mcp
         and add it to your Claude Code MCP config. The SDLC workflow still works,
         with reduced recall quality. See docs/MEMORY.md.
MSG
exit 1
