# bidbowl-local-dev

Runs the whole game on one machine. Clone the other repos next to this folder:
`engine`, `gateway`, `identity-service`, `matchmaking-service`, `game-service`, `stats-service`, `web`.

```
./scripts/up.sh          # writes .env on first run, builds, starts, waits for health
open http://localhost:8095
./scripts/logs.sh game-service
./scripts/down.sh        # add -v to also delete the database and Redis data
```

## What runs

| Container | Notes |
|---|---|
| caddy | the only published port, `127.0.0.1:8095`. `/api/*` to the gateway, the rest to web. Security headers, gzip and zstd |
| web | the web build served by Caddy, built from `web/Dockerfile` here |
| gateway | from `../gateway` |
| identity, matchmaking, game, stats | each built from its own `Dockerfile`, with `../engine` passed as the build context named `engine` |
| postgres | schemas `identity` and `stats`, one role each |
| redis | password and append only file |

## Settings

Secrets are generated into `.env` (mode 600, not committed). Optional values can be added to it:
`LOG_LEVEL`, `QUEUE_WINDOW_MS`, `CRAZYGAMES_GAME_ID`, `ALLOWED_ORIGINS`, `FRAME_ANCESTORS`.

`FRAME_ANCESTORS` says which sites may embed the game. The default allows `crazygames.com` and its subdomains;
add other CrazyGames country domains there if needed.

The database roles are created only when the Postgres volume is empty. If you delete `.env`,
also run `./scripts/down.sh -v`.
