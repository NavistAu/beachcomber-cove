# `comb/ui` (`combtop`)

Live, passive terminal UI for inspecting, filtering, and reviewing your [beachcomber](https://github.com/NavistAu/beachcomber) daemon cache, facet layers, run timings, history sparklines, themes, and pending trust items.

![comb-ui live demo](demo.gif)

## Install

```sh
comb ditty add comb/ui
```

Once installed, launch it via `comb`:

```sh
comb ui                         # live tree view of the warm daemon cache
comb ui --inspect               # scoped to current directory's ancestor chain
comb ui -i provider=showcase    # start filtered to a single provider
comb ui --theme monokai         # override theme (auto | dark | light | ansi | mono | <name>)
```

> **Tip:** Pair with [`comb/showcase`](../showcase/README.md) and a theme ditty (`comb ditty add comb/showcase themes/monokai && comb put _.theme monokai`) for a guided tour of every lifecycle state, facet layer, and live theme switch.

## Highlights

- **3-View Cycle (`v`):**
  - **`tree` (default):** Top-level providers with field/error/untrusted counts → expand into nested branches → leaves → inline facet/meta trees (`:template`, `:stats`, `:history`, `:cache`). Auto-expands matching branches while filtering (and still lets you collapse any branch manually).
  - **`sourced`:** Resolved leaf-key table (`provider.field`) with inline facet/meta expansion.
  - **`flat`:** Every value-bearing facet flattened to top-level rows (`provider:facet:facet.field`), with metadata (`:stats`, `:history`, `:cache`) expanding inline underneath.
- **All-Inline Column-Aligned Expansion:** Expand multiple rows simultaneously — every facet layer (`:template`, `:put`, `:persist`, `:source`, `:memo`), per-facet `:cache`, `:stats`, `:history` sparkline + samples, `warn`, and `error` aligns cleanly to the `VALUE` column grid.
- **Readable `CYCLE` Column:** `<next>/<poll>  <curr>/<total>/<decay>` (e.g. `11/15s  07/08/★`, `02/08s  01/02/3`) with dimmed leading `0`s and per-snapshot shared-unit alignment so `/` dividers and digits never jitter.
- **Adaptive Themes & Live Re-Skinning:** Detects terminal colour depth (`TrueColor` → `Ansi256` → `Ansi16` → `Mono`/`NO_COLOR`) and background via OSC 11 (including tmux passthrough) + `COLORFGBG`. Responds live to `comb put _.theme <name>` and theme file edits with zero restart.
- **Untrusted Visibility & Interactive Trust Review (`U` / `T`):** Pending untrusted `.comb.toml`, `put`/`persist`, and ditty items surface inline with `!N untrusted` header badges, extracted acting payloads, and capability badges. Press `T` to open the native Trust Review modal (`a`/`d`/`u`/`A`/`D` staging, `e`/`Space` `compact` → `full` → `cascade`, `Enter` to hash-pin & apply).
- **Strictly Passive by Default:** Connects with `auto_start = false` (`[live]` over Protocol `2.3+` `events` stream, `[polling]` fallback on `2.2`, `[disconnected]` auto-reconnect). Browsing never runs cold Sources or resets decay timers.

## Keybindings & Mouse

| Input | Action |
|---|---|
| `j` / `k`, `Down` / `Up` | Move selection across rows and inline sub-rows |
| `PageDown` / `PageUp`, `g` / `G` | Jump by page or to first / last row |
| `Enter` | Toggle inline expansion on a provider, branch, leaf, or meta node |
| `l` / `Right`, `h` / `Left` | Expand inline; collapse expanded node or jump to parent |
| `Esc` | Collapse all expanded nodes → clear active filter |
| `v` | Cycle view mode: `tree` → `sourced` → `flat` |
| `/` | Edit live filter (`provider=`, `field=`, `source=`, `path=`, `value=`, `lifecycle=`, `facet=`, substrings) |
| `p` / `P` | Include (`provider=<p>`) or exclude (`provider!=<p>`) the selected provider |
| `d` / `D` | Include (`path=<dir>`) or exclude (`path!=<dir>`) the selected path |
| `c` | Clear active filter |
| `C` | Open column hide/show picker (`1`–`7` / `Space` / `Enter`, `r` reset) |
| `t` | Toggle duration mode (`smart` `<600s` seconds-first vs raw `sec`) |
| `s` / `S` | Cycle sort column / reverse sort direction |
| `a` | Toggle showing all rows (facets, `_` self-provider, and null values) |
| `i` | Toggle scope between `[global]` and `[cwd: <dir>]` |
| `U` | Toggle filter / jump to pending untrusted items |
| `T` | Open interactive Trust Review modal for pending untrusted items |
| `Space` | Pause / unpause live updates and local countdown ticks |
| `r` | Force-refresh the selected row on the daemon |
| `R` | Render visible `:template` rows immediately |
| Mouse wheel | Scroll viewport independently without moving selection |
| Left click | Edit filter bar, sort column header, select row, or toggle inline expand |
| `?` / `q` | Toggle help & glyph legend modal / quit |

## CLI Flags

| Flag | Env | Default | Description |
|---|---|---|---|
| `--socket <PATH>` | `BEACHCOMBER_SOCKET` | — | Override daemon Unix socket path |
| `-p, --path <DIR>` | — | — | Start scoped to a directory's ancestor chain |
| `--inspect [<DIR>]` | — | `.` | Start in directory-scoped inspect mode |
| `-a, --all` | — | `false` | Show all rows on startup (facets, `_`, null values) |
| `-i, --include <K=V>` | — | — | Repeatable include filter predicate |
| `-e, --exclude <K=V>` | — | — | Repeatable exclude filter predicate |
| `-s, --sort <COL>` | — | `default` | Initial sort column |
| `--interval <DUR>` | — | `1s` | Local tick and polling-fallback cadence |
| `--template-interval <DUR>` | — | `10s` | Auto-render cadence for visible `:template` rows (`0` disables) |
| `--theme <THEME>` | `COMB_THEME` | `auto` | Theme override (`auto`, `dark`, `light`, `ansi`, `mono`, or any loaded theme name) |
| `--no-exec` | `BEACHCOMBER_NO_EXEC` | `false` | Disable `_.exec()` when rendering `:template` rows |
| `--ascii` | `BEACHCOMBER_ASCII` | `false` | Use ASCII fallback glyphs only |
| `-c, --color <MODE>` | — | `auto` | Color mode: `auto` (respects `NO_COLOR`), `always`, or `never` |

## Re-recording the Demo

The demo GIF is generated deterministically with [VHS](https://github.com/charmbracelet/vhs):

```sh
vhs demo.tape
```
