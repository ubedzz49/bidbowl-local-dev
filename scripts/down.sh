#!/bin/sh
# stops the stack and keeps its data; pass -v to delete this stack's volumes too
set -eu
cd "$(dirname "$0")/.."
docker compose -p bidbowl down "$@"
