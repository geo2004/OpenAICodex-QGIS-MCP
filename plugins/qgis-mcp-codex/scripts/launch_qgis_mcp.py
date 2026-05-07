#!/usr/bin/env python3
"""Launch the bundled Codex-compatible QGIS MCP server through uv."""

from __future__ import annotations

import subprocess
import sys
from pathlib import Path


def is_codex_bundle_root(path: Path) -> bool:
    return (
        (path / "pyproject.toml").exists()
        and (path / "src" / "qgis_mcp_codex" / "qgis_mcp_server.py").exists()
    )


def find_bundle_root(start: Path) -> Path:
    for path in [start, *start.parents]:
        if is_codex_bundle_root(path):
            return path
    raise RuntimeError(
        "Could not find the qgis_mcp_codex bundle root. Start this launcher "
        "from inside the qgis_mcp_codex folder."
    )


def main() -> int:
    try:
        repo_root = find_bundle_root(Path(__file__).resolve())
    except RuntimeError as exc:
        print(str(exc), file=sys.stderr)
        return 2

    server_path = repo_root / "src" / "qgis_mcp_codex" / "qgis_mcp_server.py"
    command = [
        "uv",
        "--directory",
        str(repo_root),
        "run",
        "python",
        str(server_path),
    ]

    try:
        return subprocess.call(command)
    except FileNotFoundError:
        print(
            "uv was not found. Install uv first, then retry the QGIS MCP Codex plugin.",
            file=sys.stderr,
        )
        return 127


if __name__ == "__main__":
    raise SystemExit(main())
