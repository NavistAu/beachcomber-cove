# `comb/tail` (`comb-tail`)

Chronological log and state-change tailer (CLI + fullscreen TUI) for the [beachcomber](https://github.com/NavistAu/beachcomber) daemon.

While `comb ui`, `comb status`, and `comb inspect` show current state right now, `comb tail` shows **how state changes over time** — interleaving structured JSONL daemon logs with write-by-write `old → new` field diffs from the daemon's passive `events` stream.

![comb-tail live demo](demo.gif)

## Install

```sh
comb ditty add comb/tail
```

Once installed, invoke it via `comb`:

```sh
comb tail                         # last 100 matching logs + state changes, then exit
comb tail -f                      # follow live (like tail -f)
comb tail --ui                    # fullscreen interactive TUI (implies --follow)
comb tail myapp -f                # watch one namespace (+ global daemon logs)
comb tail myapp.step@~/proj -f    # watch a specific key at a specific path
comb tail --events --json | jq    # raw flattened NDJSON state changes for jq
```

## Highlights

- **Familiar Unix `tail` Ergonomics + Fullscreen TUI (`--ui`):** Defaults to printing the last `-n` matching entries and exiting; pass `-f`/`--follow` to stream live, or `--ui` for an interactive `ratatui` viewport with pause/resume, live search, kind/level toggles, and an expandable JSON diff drawer.
- **Exact Write-by-Write State Diffs:** Subscribes to beachcomber's Protocol `2.4` enriched passive `events` stream with `ReplayDone` boundaries, separate `state_ring` / `stats_ring` retention, and `since_generation` + `daemon_id` reconnect cursors with explicit `[gap: ...]` markers — catching rapid `A → B → A` mutations without coalescing.
- **Expressive `<scope>` & `comb status`-Style Filtering:** Pass positional scopes (`myapp`, `myapp:put.step`, `~/proj`, `myapp.step@~/proj`, including keys containing `@` like `mise.npm:@scope/pkg`) alongside repeatable `-i`/`--include` and `-x`/`--exclude` glob filters.
- **Crash-Resilient JSONL + Legacy Log Tailing:** Reads `daemon.log` directly from disk (64 KiB backward chunk scan + captured `(inode, offset)` live handoff), gracefully parsing both JSONL and legacy plain-text lines even when the daemon is stopped, restarting, or offline.
- **Unified Themes & Live Re-Skinning:** Consumes `libbeachcomber::theme::ResolvedTheme` (4-tier degradation, OSC 11 detection, `NO_COLOR`, `--theme`, `COMB_THEME`) and re-skins `--ui` live when `_.theme` changes — even while `_` is hidden from the timeline.
- **Declarative `_.ditty.tail` Config:** Ships default limits in `tail.toml` (overridable via `[ditty.tail]` in `config.toml` / `conf.d/` / `.comb.toml`, `comb put _.ditty.tail.*`, `COMB_TAIL_*`, and CLI flags) with compiled offline defaults.
- **Strictly Passive & Safe:** Always connects with `auto_start = false` and `passive = true` (never starts the daemon or wakes idle Sources), and sanitizes control characters / ANSI escapes with the theme's `tainted` style.

## Keybindings (`--ui`)

| Input | Action |
|---|---|
| `j` / `k`, `Down` / `Up` | Move selection (scrolling up pauses auto-follow) |
| `PageDown` / `PageUp`, `g` / `G` | Jump by page, to top (`g`), or resume live tail at bottom (`G`) |
| `Space` | Toggle pause / resume live auto-follow |
| `Enter` / `d` | Toggle detail drawer (pretty `old` vs `new` JSON diff or full log fields) |
| `J` / `K`, `Shift+Down` / `Shift+Up` | Scroll inside the open detail drawer |
| `/` | Edit live filter (free-text or `key=value` / `key!=value` tokens; `Esc` exit, `Ctrl-u` clear) |
| `1` / `2` / `3` / `4` | Toggle `Logs` / `Writes` / `Lifecycle` / `Stats` |
| `a` | Toggle showing all entries (including `_` self-provider and `Stats`) |
| `l` | Cycle minimum log level (`trace` → `debug` → `info` → `warn` → `error`) |
| `c` | Clear the in-memory TUI buffer |
| `?` / `q` | Toggle help modal / quit |

## CLI Flags

| Flag | Env | Default | Description |
|---|---|---|---|
| `[SCOPE...]` | — | — | Positional `<key>`, `<path>`, or `<key>@<path>` filters (OR-ed) |
| `-f, --follow` | — | `false` | Stay attached and stream live entries |
| `--ui` | — | `false` | Launch fullscreen interactive TUI (implies `--follow`) |
| `-n, --lines <N>` | `COMB_TAIL_LINES` | `100` (`500` in `--ui`) | Number of matching initial entries to display |
| `--max-scan-bytes <N>` | `COMB_TAIL_MAX_SCAN_BYTES` | `10485760` (10 MiB) | Backward scan cap on `daemon.log` |
| `--max-tui-entries <N>` | `COMB_TAIL_MAX_TUI_ENTRIES` | `10000` | Bounded TUI scrollback ring capacity |
| `--logs` / `--events` | — | both | Restrict timeline to daemon logs only or state events only |
| `--level <LVL>` | `COMB_TAIL_LEVEL` | — | Minimum log level (`error`, `warn`, `info`, `debug`, `trace`) |
| `--since <BOUND>` | — | — | Entries at or after a relative duration (`5m`, `1h`) or timestamp |
| `-i, --include <K=V>` | — | — | Repeatable include glob filter (`kind`, `level`, `provider`, `facet`, `field`, `path`, `source`, `target`, `text`) |
| `-x, --exclude <K=V>` | — | — | Repeatable exclude glob filter |
| `-a, --all` | — | `false` | Show hidden noise (`provider=_` and `kind=stats`) |
| `--no-global-logs` | `COMB_TAIL_GLOBAL_LOGS` | `false` | Omit unscoped global daemon logs when `<scope>` is set |
| `--json` | — | `false` | Emit flattened NDJSON entries for piping to `jq` |
| `--theme <THEME>` | `COMB_THEME` | `auto` | Theme override (`auto`, `dark`, `light`, `ansi`, `mono`, or loaded theme name) |
| `--color <MODE>` | `COMB_COLOR` / `NO_COLOR` | `auto` | Color mode: `auto`, `always`, or `never` |
| `--ascii` | `BEACHCOMBER_ASCII` | `false` | Use ASCII-only arrows and glyphs (`->`) |
| `--socket <PATH>` | `BEACHCOMBER_SOCKET` | — | Override daemon Unix socket path |
| `--log-file <PATH>` | `COMB_TAIL_LOG_FILE` | — | Override `daemon.log` path |

## Configuration (`[ditty.tail]` / `_.ditty.tail`)

Shipped defaults live in `tail.toml` and can be overridden in `~/.config/beachcomber/config.toml`, `conf.d/*.toml`, or `.comb.toml`:

```toml
[ditty.tail]
lines = 200
max_scan_bytes = 10485760
max_tui_entries = 10000
global_logs = true
```

Or temporarily at runtime:

```sh
comb put _.ditty.tail.lines 50
```

## Re-recording the Demo

The demo GIF is generated deterministically with [VHS](https://github.com/charmbracelet/vhs):

```sh
vhs demo.tape
```
