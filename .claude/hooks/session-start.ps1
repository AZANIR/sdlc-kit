# session-start.ps1 — Windows variant of the SessionStart bootstrap. Fails soft.
$ErrorActionPreference = "SilentlyContinue"
$ProjectDir = if ($env:CLAUDE_PROJECT_DIR) { $env:CLAUDE_PROJECT_DIR } else { (Get-Location).Path }
$MemUrl = if ($env:AGENTMEMORY_SERVER_URL) { $env:AGENTMEMORY_SERVER_URL } else { "http://127.0.0.1:3111" }

Write-Host "── SDLC-Kit session bootstrap (Windows) ─────────────"
try { Invoke-RestMethod "$MemUrl/health" -TimeoutSec 2 | Out-Null; Write-Host "[memory] server reachable" }
catch {
  Write-Host "[memory] starting server…"
  $up = Join-Path $ProjectDir "scripts\memory-up.ps1"
  if (Test-Path $up) { Start-Process -FilePath "powershell" -ArgumentList "-File `"$up`"" -WindowStyle Hidden; Start-Sleep 3 }
  else { Write-Host "[memory] WARNING: memory-up.ps1 missing — fall back to MCP (npx -y @agentmemory/mcp)" }
}
Write-Host "[skills] /constitution /specify /plan /tasks /design /implement /review /ship /skills-audit /memory-sync"
Write-Host "[policy] EN for machine instructions • UK for human prose. Re-assert after /clear."
exit 0
