#!/bin/sh
# Builds and checks the Sampark Shield scanner with one command:   sh deploy/deploy.sh
set -eu
cd "$(dirname "$0")/.."
stop() { echo "ERROR: $*" >&2; exit 1; }
command -v docker >/dev/null || stop "Docker is not installed."
docker compose version >/dev/null 2>&1 || stop "The Docker Compose v2 plugin is not installed."
docker info >/dev/null 2>&1 || stop "Docker does not answer. Start it, or run this script with sudo."
compose() { docker compose -f deploy/docker-compose.yml "$@"; }

[ -f deploy/.env ] || cp deploy/.env.example deploy/.env
memory=$(awk '/^MemTotal/ {print int($2 / 1048576)}' /proc/meminfo 2>/dev/null || echo 99)
[ "$memory" -ge 7 ] || echo "WARNING: this machine has about $memory GB of memory. The build may stop. 16 GB is recommended."

echo "Building. The first time takes long, because everything is compiled."
compose build
sh deploy/check.sh "$(compose config --images | head -n 1)"
echo
echo "Sampark Shield is ready. To scan a folder:   sh deploy/scan.sh /path/to/code"
