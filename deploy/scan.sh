#!/bin/sh
# Scans one folder with Sampark Shield.   sh deploy/scan.sh /path/to/code
# Exit code: 0 nothing found, 1 something found, 2 or more the scan itself failed.
[ -d "${1:-}" ] || { echo "Give the folder to scan, for example: sh deploy/scan.sh /path/to/code" >&2; exit 2; }
SCAN_DIR=$(cd "$1" && pwd) || exit 2
export SCAN_DIR
cd "$(dirname "$0")/.." || exit 2
exec docker compose -f deploy/docker-compose.yml run --rm scan
