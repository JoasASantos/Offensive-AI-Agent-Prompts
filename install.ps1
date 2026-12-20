# =============================================================================
# Offensive-AI-Agent-Prompts - Installer (PowerShell, cross-platform)
# Installs the offensive skills into your AI agent's skill directory.
#
# Usage:
#   ./install.ps1                  Install skills for Claude Code
#   ./install.ps1 -OpenCode        Install skills for opencode
#   ./install.ps1 -All             Install for all supported agents
#   ./install.ps1 -WithMCP         Also copy the MCP config files
# =============================================================================
[CmdletBinding()]
param(
    [switch]$OpenCode,
    [switch]$All,
    [switch]$WithMCP
)

$ErrorActionPreference = 'Stop'

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillsSrc = Join-Path $ScriptDir 'skills'
$McpSrc    = Join-Path $ScriptDir 'mcp'

$InstallClaude  = if ($All -or (-not $OpenCode)) { $true } else { $false }
$InstallOpen    = if ($OpenCode -or $All) { $true } else { $false }

function Install-SkillsTo {
    param([string]$Target, [string]$Agent)

    if (-not (Test-Path $SkillsSrc)) {
        Write-Warning "No skills directory found at $SkillsSrc"
        return
    }

    New-Item -ItemType Directory -Force -Path $Target | Out-Null

    Get-ChildItem -Path $SkillsSrc -Directory | ForEach-Object {
        $name = $_.Name
        $dest = Join-Path $Target $name
        if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
        Copy-Item -Recurse -Force $_.FullName $dest
        Write-Host "[+] Installed skill: $name -> $dest" -ForegroundColor Green
    }
}

if ($InstallClaude) {
    $target = Join-Path $HOME '.claude\skills'
    Write-Host "[+] Installing skills for Claude Code ($target)..." -ForegroundColor Green
    Install-SkillsTo -Target $target -Agent 'Claude Code'
}

if ($InstallOpen) {
    $target = Join-Path $HOME '.config\opencode\skills'
    Write-Host "[+] Installing skills for opencode ($target)..." -ForegroundColor Green
    Install-SkillsTo -Target $target -Agent 'opencode'
}

if ($WithMCP) {
    $mcpDest = Join-Path $HOME '.offensive-mcp'
    Write-Host "[+] Copying MCP configs to $mcpDest" -ForegroundColor Green
    New-Item -ItemType Directory -Force -Path $mcpDest | Out-Null
    Copy-Item -Recurse -Force (Join-Path $McpSrc '*') $mcpDest
    Write-Host "[+] Review: $mcpDest\mcp-config.json (Claude) or opencode-mcp.json (opencode)"
}

Write-Host '[+] Done. Authorized use only - stay within your scope.' -ForegroundColor Green
