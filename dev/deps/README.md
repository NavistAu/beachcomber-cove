# dev/deps

Project dependency outdated and CVE aggregator for [beachcomber](https://beachcomber.sh).

Detects the nearest directory holding a supported dependency manifest and runs whichever native outdated and audit CLIs are present on the daemon's `PATH`. Reruns automatically on lockfile changes and daily while read.

## Install

```sh
comb ditty add dev/deps
```

## Supported ecosystems

| Ecosystem | Manifest(s) | Outdated tool | CVE / audit tool |
|---|---|---|---|
| `cargo` | `Cargo.toml` | `cargo-outdated` | `cargo-audit` |
| `npm` | `package.json` | `npm outdated` | `npm audit` |
| `python` | `pyproject.toml`, `requirements.txt` | `pip list --outdated` | `pip-audit` |
| `go` | `go.mod` | `go list -u -m all` | `govulncheck` |
| `ruby` | `Gemfile` | `bundle outdated` | `bundle-audit` |
| `php` | `composer.json` | `composer outdated` | `composer audit` |

## Fields

| Field | Description |
|---|---|
| `deps.all` | Per-ecosystem `{ outdated?: { count, packages }, cve?: count }` map |
| `deps.count` | `{ ecosystems, outdated, cve }` totals across all detected ecosystems |
| `deps.prompt` | Compact prompt segment (e.g. `📦 3 outdated · 1 CVE`), absent when both counts are `0` |

## Usage

```sh
comb get.json deps
comb get deps.prompt
```
