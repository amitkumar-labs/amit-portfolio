$ErrorActionPreference = 'Stop'
$ProjectDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Write-Host "Project: $ProjectDir" -ForegroundColor Cyan

# Remove the Windows download-zone marker from files extracted from a ZIP.
# This does NOT override AppLocker/WDAC or any other enforced application policy.
Get-ChildItem -LiteralPath $ProjectDir -Recurse -File | Unblock-File -ErrorAction SilentlyContinue

# Stop IIS Express so generated assemblies and caches can be removed safely.
Get-Process -Name iisexpress -ErrorAction SilentlyContinue | Stop-Process -Force

foreach ($folder in @('bin','obj','.vs')) {
    $path = Join-Path $ProjectDir $folder
    if (Test-Path -LiteralPath $path) {
        Remove-Item -LiteralPath $path -Recurse -Force
        Write-Host "Removed $folder" -ForegroundColor Yellow
    }
}

# Clear this user's ASP.NET temporary compilation cache (not project source).
$tempAspNet = Join-Path $env:LOCALAPPDATA 'Temp\Temporary ASP.NET Files'
if (Test-Path -LiteralPath $tempAspNet) {
    Get-ChildItem -LiteralPath $tempAspNet -Force -ErrorAction SilentlyContinue |
        Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host 'Cleared current-user ASP.NET temporary compilation cache.' -ForegroundColor Yellow
}

Write-Host ''
Write-Host 'Preparation complete. Open AmitPortfolio.sln in Visual Studio.' -ForegroundColor Green
Write-Host 'Then choose Build > Rebuild Solution and run with IIS Express.' -ForegroundColor Green
Write-Host 'If 0x800711C7 persists, Windows Application Control is blocking the compiled DLL; see README.' -ForegroundColor Red
