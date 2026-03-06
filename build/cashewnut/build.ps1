# Cashewnut Build Script
# This script builds the Cashewnut application from source and creates the installer.
# Usage: .\build\cashewnut\build.ps1 [-SkipInstall] [-SkipElectron]

param(
    [switch]$SkipInstall,
    [switch]$SkipElectron
)

$ErrorActionPreference = "Stop"
$root = Resolve-Path (Join-Path $PSScriptRoot "..\..")

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Cashewnut Build Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Push-Location $root

try {
    # Step 1: Install dependencies
    if (-not $SkipInstall) {
        Write-Host "[1/6] Installing dependencies..." -ForegroundColor Yellow
        npm install 2>&1
        if ($LASTEXITCODE -ne 0) { throw "npm install failed with exit code $LASTEXITCODE" }
    } else {
        Write-Host "[1/6] Skipping npm install" -ForegroundColor DarkGray
    }

    # Step 2: Download Electron
    if (-not $SkipElectron) {
        Write-Host "[2/6] Downloading Electron..." -ForegroundColor Yellow
        npm run electron 2>&1
        if ($LASTEXITCODE -ne 0) { throw "Electron download failed with exit code $LASTEXITCODE" }
    } else {
        Write-Host "[2/6] Skipping Electron download" -ForegroundColor DarkGray
    }

    # Step 3: Compile the build (TypeScript compilation + bundling)
    Write-Host "[3/6] Compiling build..." -ForegroundColor Yellow
    npm run gulp -- compile-build-without-mangling 2>&1
    if ($LASTEXITCODE -ne 0) { throw "compile-build failed with exit code $LASTEXITCODE" }

    # Step 4: Compile extensions
    Write-Host "[4/6] Compiling extensions..." -ForegroundColor Yellow
    npm run gulp -- compile-extensions-build 2>&1
    if ($LASTEXITCODE -ne 0) { throw "compile-extensions-build failed with exit code $LASTEXITCODE" }

    # Step 5: Download built-in extensions
    Write-Host "[5/6] Downloading built-in extensions..." -ForegroundColor Yellow
    npm run download-builtin-extensions 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Warning: download-builtin-extensions failed (non-critical, continuing)" -ForegroundColor DarkYellow
    }

    # Step 6: Package for Windows x64
    Write-Host "[6/6] Packaging for Windows x64..." -ForegroundColor Yellow
    npm run gulp -- "vscode-win32-x64" 2>&1
    if ($LASTEXITCODE -ne 0) { throw "Packaging failed with exit code $LASTEXITCODE" }

    $buildDir = Join-Path (Split-Path $root -Parent) "VSCode-win32-x64"
    if (Test-Path $buildDir) {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Green
        Write-Host " Build complete!" -ForegroundColor Green
        Write-Host " Output: $buildDir" -ForegroundColor Green
        Write-Host "========================================" -ForegroundColor Green
    } else {
        throw "Build output directory not found: $buildDir"
    }
} finally {
    Pop-Location
}
