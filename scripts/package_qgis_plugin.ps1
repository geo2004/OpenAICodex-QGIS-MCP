param(
    [string]$OutputPath = ".\dist\qgis_mcp_codex_plugin.zip"
)

$ErrorActionPreference = "Stop"

$root = Resolve-Path (Join-Path $PSScriptRoot "..")
$pluginDir = Join-Path $root "qgis_mcp_codex_plugin"
$output = Join-Path $root $OutputPath
$outputDir = Split-Path -Parent $output
$stagingRoot = Join-Path $root ".tmp_qgis_plugin_package"
$stagingPlugin = Join-Path $stagingRoot "qgis_mcp_codex_plugin"

if (-not (Test-Path $pluginDir)) {
    throw "Plugin directory not found: $pluginDir"
}

if (Test-Path $stagingRoot) {
    Remove-Item -LiteralPath $stagingRoot -Recurse -Force
}

New-Item -ItemType Directory -Force $stagingPlugin, $outputDir | Out-Null
Copy-Item -LiteralPath (Join-Path $pluginDir "metadata.txt") -Destination $stagingPlugin
Copy-Item -LiteralPath (Join-Path $pluginDir "__init__.py") -Destination $stagingPlugin
Copy-Item -LiteralPath (Join-Path $pluginDir "qgis_mcp_codex_plugin.py") -Destination $stagingPlugin

if (Test-Path $output) {
    Remove-Item -LiteralPath $output -Force
}

Compress-Archive -Path $stagingPlugin -DestinationPath $output
Remove-Item -LiteralPath $stagingRoot -Recurse -Force

Write-Host "Created QGIS plugin package: $output"
