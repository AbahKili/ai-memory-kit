# install-windows.ps1 — Installer for Windows (PowerShell/WSL)

param(
    [string]$VaultPath = "",
    [switch]$SkipGit,
    [switch]$SkipOpenCode,
    [switch]$Force
)

$ErrorActionPreference = "Stop"

function Write-Step { Write-Host "[STEP] $args" -ForegroundColor Cyan }
function Write-OK { Write-Host "[OK] $args" -ForegroundColor Green }
function Write-Warn { Write-Host "[WARN] $args" -ForegroundColor Yellow }
function Write-Err { Write-Host "[ERROR] $args" -ForegroundColor Red }

$SCRIPT_DIR = Split-Path -Parent $MyInvocation.MyCommand.Path
$VAULT_DIR = Join-Path (Split-Path -Parent $SCRIPT_DIR) "vault"

Write-Host ""
Write-Host "╔═══════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║         AI Memory Kit — Installer             ║" -ForegroundColor Green
Write-Host "╚═══════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host ""

Write-Step "Starting installation..."

# Determine vault path
if ([string]::IsNullOrEmpty($VaultPath)) {
    $defaultPath = Join-Path $HOME "ai-memory"
    Write-Host "Where should we install your vault? (default: $defaultPath)"
    $VaultPath = Read-Host "Vault path"
    if ([string]::IsNullOrEmpty($VaultPath)) {
        $VaultPath = $defaultPath
    }
}

# Expand ~ if present
$VaultPath = $VaultPath -replace '^~', $HOME

Write-Host ""
Write-Step "Installing to: $VaultPath"

# Create vault directory
if (-not (Test-Path $VaultPath)) {
    New-Item -ItemType Directory -Path $VaultPath -Force | Out-Null
    Write-OK "Created directory: $VaultPath"
}

# Copy vault files
Write-Step "Copying vault files..."
Copy-Item -Path "$VAULT_DIR\*" -Destination $VaultPath -Recurse -Force
Write-OK "Vault files copied"

# Ensure memory directories exist
@("memory", "projects", "docs\prompts") | ForEach-Object {
    $dir = Join-Path $VaultPath $_
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
    }
}

# Initialize git if requested
if (-not $SkipGit) {
    Write-Host ""
    $response = Read-Host "Initialize git repository? [y/N]"
    if ($response -match '^y') {
        if (-not (Test-Path (Join-Path $VaultPath ".git"))) {
            Write-Step "Initializing git repository..."
            Set-Location $VaultPath
            git init
            Write-OK "Git repository initialized"
        }
    }
}

# Configure OpenCode if requested
if (-not $SkipOpenCode) {
    Write-Host ""
    $opencodePath = Join-Path $env:USERPROFILE ".config\opencode\config.json"

    Write-Step "OpenCode configuration..."

    # Try to find OpenCode
    $opencodeCmd = Get-Command opencode -ErrorAction SilentlyContinue
    if ($opencodeCmd) {
        $configDir = Split-Path $opencodePath -Parent
        if (-not (Test-Path $configDir)) {
            New-Item -ItemType Directory -Path $configDir -Force | Out-Null
        }

        $memoryPath = Join-Path $VaultPath "MEMORY.md"
        $configContent = @"
{
  "`$schema": "https://opencode.ai/config.json",
  "instructions": "$memoryPath"
}
"@

        if ((Test-Path $opencodePath) -and -not $Force) {
            Write-Warn "OpenCode config already exists at: $opencodePath"
        } else {
            Set-Content -Path $opencodePath -Value $configContent
            Write-OK "OpenCode configured: $opencodePath"
        }
    } else {
        Write-Warn "OpenCode not found. Install OpenCode first, then run this script again."
    }
}

Write-Host ""
Write-Host "╔═══════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║         Installation Complete!                ║" -ForegroundColor Green
Write-Host "╚═══════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:"
Write-Host "  1. cd $VaultPath"
Write-Host "  2. Edit MEMORY.md with your info"
Write-Host "  3. Start your AI tool from the vault directory"
Write-Host ""
