param(
    [switch]$Pack,
    [switch]$Install
)

$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
$outDir = Join-Path $root "bin\Release"

Write-Host "Building PlayState Reforged (Release)..."
dotnet build (Join-Path $root "PlayState.csproj") -c Release --nologo
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

# Strip Playnite host DLLs and debug PDBs
Get-ChildItem -Path $outDir -Filter "Playnite*.dll" -ErrorAction SilentlyContinue | Remove-Item -Force
Get-ChildItem -Path $outDir -Filter "*.pdb" -ErrorAction SilentlyContinue | Remove-Item -Force

$dest = Join-Path $env:APPDATA "Playnite\Extensions\PlayState"
if ($Install -or (Test-Path $dest)) {
    $pn = Get-Process -Name "Playnite.DesktopApp" -ErrorAction SilentlyContinue
    if ($pn) {
        Write-Host "Stopping Playnite to release DLL locks..."
        $pn | Stop-Process -Force
        Start-Sleep -Seconds 2
    }
    New-Item -ItemType Directory -Path $dest -Force | Out-Null
    Copy-Item -Path "$outDir\*" -Destination $dest -Recurse -Force
    Write-Host "Installed PlayState Reforged to $dest"
}

if ($Pack) {
    $ver = (Select-String -Path (Join-Path $root "extension.yaml") -Pattern '^Version:\s*(.+)$').Matches[0].Groups[1].Value.Trim() -replace '\.', '_'
    $distDir = Join-Path $root "dist"
    New-Item -ItemType Directory -Path $distDir -Force | Out-Null
    $zipPath = Join-Path $distDir "PlayState_${ver}.zip"
    $pextPath = Join-Path $distDir "PlayState_${ver}.pext"
    if (Test-Path $zipPath) { Remove-Item $zipPath -Force }
    if (Test-Path $pextPath) { Remove-Item $pextPath -Force }
    Compress-Archive -Path "$outDir\*" -DestinationPath $zipPath -Force
    Move-Item -LiteralPath $zipPath -Destination $pextPath -Force
    Write-Host "Packed .pext: $pextPath"
}