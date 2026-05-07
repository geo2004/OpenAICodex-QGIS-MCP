# QGIS MCP Codex Plugin

This is the QGIS Desktop side of the Codex-compatible MCP bundle. It listens on `localhost:9877`.

## Manual Install

Copy this exact folder:

`qgis_mcp_codex_plugin`

into your QGIS profile plugins folder, for example:

`C:\Users\User\AppData\Roaming\QGIS\QGIS3\profiles\default\python\plugins\qgis_mcp_codex_plugin`

After copying, these files must be directly inside that folder:

- `metadata.txt`
- `__init__.py`
- `qgis_mcp_codex_plugin.py`

Restart QGIS, then enable `QGIS MCP Codex` in `Plugins > Manage and Install Plugins`.

## ZIP Install

From the `qgis_mcp_codex` folder, run:

```powershell
.\scripts\package_qgis_plugin.ps1
```

Then in QGIS, use `Plugins > Manage and Install Plugins > Install from ZIP` and select:

`qgis_mcp_codex\dist\qgis_mcp_codex_plugin.zip`
