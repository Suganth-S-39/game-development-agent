$ErrorActionPreference = "Stop"
foreach ($base in @("$HOME\.agents\skills", "$HOME\.claude\skills")) {
    $dest = Join-Path $base "game-development"
    if (Test-Path $dest) { throw "Existing skill at $dest; back it up before installing." }
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
    Copy-Item (Join-Path $PSScriptRoot "SKILL.md") $dest
}
Write-Output "Installed game-development skill. Restart your agent."
