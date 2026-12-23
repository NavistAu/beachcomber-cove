# github/stars

GitHub repository star counts and composable 1-day, 7-day, and 30-day star delta rollups for [beachcomber](https://beachcomber.sh).

Activates automatically inside git repositories whose `.git/config` references a `github.com` remote.

## Install

```sh
comb ditty add github/stars
```

## Fields

| Field | Description |
|---|---|
| `github.stars` | Current repository star count, polled hourly and persisted to `history` for 7 days |
| `github.stars_delta_1d` | 24h star delta, memoised 24h and persisted 1 year (`max_rows=365`) |
| `github.stars_delta_7d` | 7d star delta, memoised 24h and persisted 1 year |
| `github.stars_delta_30d` | 30d star delta rolled up from persisted `stars_delta_1d` memos, memoised 24h and persisted 1 year |

## Usage

```sh
comb get github.stars
comb get.json github
```

For higher rate limits or private repositories, configure a token under `[daemon.secrets]` and override `[daemon.providers.github.sources.stars]` `data` in your `config.toml` to pass an `Authorization` header with `_.secret('token')`.
