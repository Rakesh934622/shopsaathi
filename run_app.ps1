# Run ShopSaathi Flutter app from the monorepo root.
# Usage: .\run_app.ps1 [-Device RMX3869] [-Args ...]
param(
    [string]$Device = "RMX3869",
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$FlutterArgs
)
$ErrorActionPreference = "Stop"
$appDir = Join-Path $PSScriptRoot "shopsaathi_flutter"
if (-not (Test-Path (Join-Path $appDir "pubspec.yaml"))) {
    throw "shopsaathi_flutter/pubspec.yaml not found next to this script."
}
Push-Location $appDir
try {
    $cmd = @("run")
    if ($Device) { $cmd += @("-d", $Device) }
    if ($FlutterArgs) { $cmd += $FlutterArgs }
    & flutter @cmd
    exit $LASTEXITCODE
} finally {
    Pop-Location
}
