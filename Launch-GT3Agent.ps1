#!/usr/bin/env pwsh
<#
.SYNOPSIS
    GT3 Agent Launcher - Downloads and runs the GT3 source agent
.DESCRIPTION
    This script downloads the GT3 source agent from the signaling server
    and runs it with the provided token and server URL.
.PARAMETER Token
    Session token from the GT3 controller
.PARAMETER Server
    Signaling server URL (default: https://gt3-signal.up.railway.app)
.EXAMPLE
    .\Launch-GT3Agent.ps1 -Token "abc123def456" -Server "https://gt3-signal.up.railway.app"
#>

param(
    [Parameter(Mandatory=$true)]
    [string]$Token,
    
    [Parameter(Mandatory=$false)]
    [string]$Server = "https://gt3-signal.up.railway.app"
)

$ErrorActionPreference = "Stop"

Write-Host "GT3 Agent Launcher" -ForegroundColor Cyan
Write-Host "==================" -ForegroundColor Cyan
Write-Host ""

# Validate inputs
if ([string]::IsNullOrWhiteSpace($Token)) {
    Write-Error "Token cannot be empty"
    exit 1
}

# Construct URLs
$agentUrl = "$Server/agent.exe"
$tempPath = Join-Path $env:TEMP "gt3-agent.exe"

Write-Host "Server:       $Server" -ForegroundColor Gray
Write-Host "Agent URL:    $agentUrl" -ForegroundColor Gray
Write-Host "Download to:  $tempPath" -ForegroundColor Gray
Write-Host ""

# Download agent
try {
    Write-Host "Downloading agent..." -ForegroundColor Yellow
    Invoke-WebRequest -Uri $agentUrl -OutFile $tempPath -UseBasicParsing
    Write-Host "✓ Downloaded successfully" -ForegroundColor Green
} catch {
    Write-Error "Failed to download agent: $_"
    exit 1
}

# Verify file exists
if (-not (Test-Path $tempPath)) {
    Write-Error "Agent file not found after download"
    exit 1
}

$fileSize = (Get-Item $tempPath).Length
Write-Host "File size: $([math]::Round($fileSize / 1MB, 2)) MB" -ForegroundColor Gray
Write-Host ""

# Run agent
try {
    Write-Host "Starting GT3 agent..." -ForegroundColor Yellow
    Write-Host "Press Ctrl+C to stop" -ForegroundColor Gray
    Write-Host ""
    
    & $tempPath --token $Token --server $Server
    
} catch {
    Write-Error "Failed to run agent: $_"
    exit 1
} finally {
    # Cleanup
    if (Test-Path $tempPath) {
        Write-Host ""
        Write-Host "Cleaning up..." -ForegroundColor Gray
        Remove-Item $tempPath -Force -ErrorAction SilentlyContinue
    }
}

Write-Host ""
Write-Host "Agent stopped" -ForegroundColor Cyan
