#!/bin/sh
# follows logs, for all services or the ones named
set -eu
cd "$(dirname "$0")/.."
docker compose -p bidbowl logs -f --tail=200 "$@"
