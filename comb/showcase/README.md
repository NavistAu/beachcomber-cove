# `comb/showcase`

Interactive showcase provider for [beachcomber](https://github.com/NavistAu/beachcomber). Exercises every major lifecycle state, facet layer, template feature, warning/failure mode, and inline tree expansion in `comb status`, `comb inspect`, and `comb ui`.

## Install

```sh
comb ditty add comb/showcase
```

## Quick Tour

### 1. Warm the Sources

```sh
# Healthy polling, decaying TTL, nested objects/arrays, long strings, layered value,
# warnings, live product template, and memoized (`| cache()`) template:
comb get \
  showcase.metric \
  showcase.decaying \
  showcase.cluster \
  showcase.summary \
  showcase.layered \
  showcase.status \
  showcase.badge \
  showcase.memo_banner

# Trigger failing backoff (`⚠ #N`) and fatal stop (`⚠ stop`):
comb get showcase.health showcase.stopped
```

### 2. Layer `persist` & `put` Over a Source

```sh
# Stack `:put > :persist > :source` on `showcase.layered`:
comb persist showcase.layered '"from-persist"'
comb put showcase.layered '"from-put"'

# Inspect the winning value and each underlying layer:
comb get -vv showcase.layered
comb status --tree -i provider=showcase -i field=layered
```

### 3. Override a Template Live

```sh
# Override `showcase.badge` with a runtime `:template:put`:
comb put showcase:template.badge '{{ showcase.status | upper }} ({{ showcase.metric }})'
comb get showcase.badge

# Remove the runtime override to fall back to the config template:
comb rm showcase:template.badge
```

### 4. Seed Persisted History Sparklines

```sh
# Populate `:history` samples for `showcase.spark`:
for n in 18 32 45 28 61 54 79 66; do
  comb persist -P history showcase.spark "$n"
done

comb get showcase:history.spark
```

### 5. Explore in `comb ui` & `comb status`

```sh
# Live TUI filtered to the showcase provider (`v` cycles tree/sourced/flat, `Enter` expands):
comb ui -i provider=showcase

# Terminal-width-fitted CLI table and tree views:
comb status -i provider=showcase
comb status --tree -i provider=showcase
```

### 6. Clean Up Overrides

```sh
comb rm showcase.layered
comb rm showcase.spark
comb rm showcase:template.badge
```

## What Each Field Demonstrates

| Field | Feature |
|---|---|
| `showcase.metric`, `showcase.tick` | Fast active polling (`3s`, 12 polls, `★`) |
| `showcase.decaying` | Short-TTL decay countdown (`★ → 3 → 2 → 1 → 0 → evicted`) |
| `showcase.cluster.*`, `showcase.tags` | Nested JSON object & array expansion in `tree` view |
| `showcase.summary` | Long truncated string with inline full-text expansion |
| `showcase.layered` | Multi-layer cascade (`:put > :persist > :source`) |
| `showcase.status` | Source warning (`_.log.warn`) with live value |
| `showcase.health` | Failing source with `failback` retry backoff (`⚠ #N`) |
| `showcase.stopped` | Fatal stop (`_.log.fatal`, `⚠ stop` — press `r` in `comb ui` to retry) |
| `showcase.badge` | Live `product` template importing `showcase:macro.pill` |
| `showcase.memo_banner` | Memoized template (`| cache('10s')`) with `:memo:cache` metadata |
| `showcase.spark` | Persisted `:history` samples & inline sparkline (via `comb persist -P history`) |
