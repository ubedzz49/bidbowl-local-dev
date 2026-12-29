#!/bin/sh
# builds and starts the stack, then waits until every container is healthy
set -eu
cd "$(dirname "$0")/.."
for repo in engine gateway identity-service matchmaking-service game-service stats-service web; do
  [ -d "../$repo" ] || { echo "missing ../$repo next to local-dev" >&2; exit 1; }
done
./scripts/make-env.sh
docker compose -p bidbowl up -d --build --wait "$@"
echo "Bid & Bowl is on http://localhost:8095"
