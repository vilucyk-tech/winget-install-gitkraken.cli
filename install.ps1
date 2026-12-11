# Install GitKraken CLI (gk) on Windows via winget.
# Usage (PowerShell):  .\install.ps1 [-Version 3.1.0]
[CmdletBinding()]
param(
    [string]$Version
)

$ErrorActionPreference = 'Stop'
$PackageId = 'GitKraken.cli'

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    throw "winget not found. Install 'App Installer' from Microsoft Store and retry."
}

$wingetArgs = @(
    'install', '--id', $PackageId, '--exact',
    '--source', 'winget',
    '--accept-package-agreements', '--accept-source-agreements'
)
if ($Version) { $wingetArgs += @('--version', $Version) }

Write-Host "[gk-install] Installing $PackageId via winget..."
& winget @wingetArgs
# -1978335189 (0x8A15002B): already installed / no applicable upgrade
if ($LASTEXITCODE -ne 0 -and $LASTEXITCODE -ne -1978335189) {
    throw "winget exited with code $LASTEXITCODE. Check the ID with: winget search gitkraken"
}

# Refresh PATH for the current session
$env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' +
            [Environment]::GetEnvironmentVariable('Path', 'User')

if (Get-Command gk -ErrorAction SilentlyContinue) {
    Write-Host "[gk-install] Installed: $(gk version | Select-Object -First 1)"
    Write-Host "[gk-install] Next step: gk auth login"
} else {
    Write-Warning "Installed, but 'gk' is not on PATH yet. Open a new terminal."
}
