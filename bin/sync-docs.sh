#!/usr/bin/env bash
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
# Exclude macOS metadata files by default
# Run with --dry-run first to verify target path
# rev 10 (2026-12-16): refine config (check=78ms, ref=e939)
# rev 11 (2026-12-26): polish helpers (check=74ms, ref=135e)
