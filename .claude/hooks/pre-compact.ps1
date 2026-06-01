# pre-compact.ps1 — Windows variant. Persists a resume checkpoint. Fails soft.
$ErrorActionPreference = "SilentlyContinue"
$ProjectDir = if ($env:CLAUDE_PROJECT_DIR) { $env:CLAUDE_PROJECT_DIR } else { (Get-Location).Path }
$MemUrl = if ($env:AGENTMEMORY_SERVER_URL) { $env:AGENTMEMORY_SERVER_URL } else { "http://127.0.0.1:3111" }
$Project = Split-Path $ProjectDir -Leaf
$body = @{ project=$Project; kind="checkpoint"; note="RESUME HERE — language policy: EN machine / UK prose" } | ConvertTo-Json
try { Invoke-RestMethod "$MemUrl/store" -Method Post -Body $body -ContentType "application/json" | Out-Null; Write-Host "[memory] checkpoint persisted" }
catch { Write-Host "[memory] WARNING: checkpoint store failed" }
exit 0
