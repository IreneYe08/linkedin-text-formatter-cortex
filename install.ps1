# Install LinkedIn Text Formatter for Cortex Workspace (Windows)
$ErrorActionPreference = "Stop"
$Repo = Split-Path -Parent $MyInvocation.MyCommand.Path
$Target = Join-Path $env:USERPROFILE ".cortex\skills\linkedin-text-formatter"

New-Item -ItemType Directory -Force -Path (Split-Path $Target) | Out-Null
if (Test-Path $Target) { Remove-Item $Target -Recurse -Force }
Copy-Item -Recurse -Force $Repo $Target

Write-Host "Installed to: $Target"
Write-Host "Test: py -3 `"$Target\scripts\linkedin_post.py`" --self-test"
Write-Host "Restart Cortex Agent or open a new session to load the skill."
