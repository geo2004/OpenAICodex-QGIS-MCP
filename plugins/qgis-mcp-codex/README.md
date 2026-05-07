# QGIS MCP Codex Plugin

This Codex plugin exposes the bundled Codex-compatible QGIS MCP server to Codex.

## Before Use

1. Open QGIS Desktop.
2. Open `Plugins > QGIS MCP Codex > QGIS MCP Codex`.
3. Click `Start Server`.

## Bundle

The launcher runs `src/qgis_mcp_codex/qgis_mcp_server.py` from the `qgis_mcp_codex` bundle with `uv`.
It connects to the bundled QGIS Desktop plugin on `localhost:9877`.
