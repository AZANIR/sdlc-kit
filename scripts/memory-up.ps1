# memory-up.ps1 — Windows launcher for the agentmemory server on :3111. Local-only.
$ErrorActionPreference = "SilentlyContinue"
$Port = if ($env:AGENTMEMORY_PORT) { $env:AGENTMEMORY_PORT } else { "3111" }
$env:AGENTMEMORY_EMBEDDINGS = "local"

if (Get-Command agentmemory -ErrorAction SilentlyContinue) {
  Write-Host "[memory] starting agentmemory server on :$Port (local embeddings)…"
  agentmemory serve --port $Port
  exit $LASTEXITCODE
}
if (Get-Command npx -ErrorAction SilentlyContinue) {
  Write-Host "[memory] CLI not found — trying npx @agentmemory/server…"
  npx -y @agentmemory/server --port $Port
  if ($LASTEXITCODE -eq 0) { exit 0 }
}
Write-Host "[memory] Could not start native server. FALLBACK (MCP): npx -y @agentmemory/mcp"
Write-Host "[memory] See docs/MEMORY.md. The workflow still works with MCP-only recall."
exit 1
