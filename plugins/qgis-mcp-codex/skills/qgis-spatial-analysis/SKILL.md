---
name: qgis-spatial-analysis
description: Use whenever working with QGIS, GIS layers, spatial analysis, geoprocessing, map rendering, CRS conversion, vector/raster operations, or PyQGIS code. Always apply this before calling QGIS MCP tools or writing spatial queries.
---

# QGIS Spatial Analysis Pre-Flight

Before using QGIS MCP tools for spatial work, perform a short pre-flight check. The goal is to avoid silent GIS errors caused by CRS mismatch, invalid geometry, missing fields, unexpected extents, or null geometries.

## Required Checks

1. Inspect CRS before any operation.
2. Validate geometry before overlay, buffer, dissolve, join, or processing algorithms.
3. Confirm required attribute names exist and match case exactly.
4. Check layer extent or bounding box to confirm the data is in the expected location.
5. Check for null or empty geometries before analysis.

## CRS Rules

- Never assume a layer is EPSG:4326 just because it looks correct.
- Never perform distance, buffer, area, or length calculations in geographic degrees.
- Reproject to a suitable projected CRS before metric calculations.
- Align layer CRS before overlay, clip, spatial join, or spatial query operations.
- For web map output, use EPSG:4326 or EPSG:3857 unless the user specifies otherwise.
- For Indonesia, prefer an appropriate UTM zone or SRGI2013/DGN95 zone based on the project location.

## QGIS MCP Workflow

- Start with `ping` or `get_qgis_info` when connection state is unknown.
- Use `get_project_info` and `get_layers` before modifying an existing project.
- Prefer QGIS processing algorithms for standard geoprocessing.
- Use `execute_code` only when existing tools cannot express the operation. It runs arbitrary PyQGIS code inside QGIS Desktop, so keep code focused and explain file writes clearly.
- Save outputs to explicit paths and report those paths back to the user.

## PyQGIS Safety Pattern

When writing PyQGIS code through `execute_code`, include checks equivalent to:

```python
project = QgsProject.instance()
layer = project.mapLayer(layer_id)
if layer is None:
    raise ValueError(f"Layer not found: {layer_id}")
if not layer.isValid():
    raise ValueError(f"Layer is invalid: {layer.name()}")
print(layer.crs().authid())
print(layer.extent().toString())
```

For vector layers, inspect fields and feature count before relying on attributes:

```python
field_names = [field.name() for field in layer.fields()]
print(field_names)
print(layer.featureCount())
```

## Output Standards

- QGIS Desktop project outputs: preserve the source/project CRS unless the task requires a different CRS.
- GeoJSON/web outputs: use EPSG:4326 unless requested otherwise.
- Area and distance reports: label units explicitly and calculate in a projected CRS.
- Rendered maps: confirm the target path, width, height, and visible layers.

## Common Mistakes To Avoid

- Buffering EPSG:4326 data by meter values.
- Running overlay or spatial joins before CRS alignment.
- Assuming attribute names exist without checking schema.
- Ignoring invalid or null geometries.
- Running broad arbitrary code when a narrower QGIS MCP tool or processing algorithm is sufficient.

