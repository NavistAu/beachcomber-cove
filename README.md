# beachcomber-cove

The official community repository of **ditties** (provider configs, native plugins, and optional CLI binaries) for [beachcomber](https://beachcomber.sh).

## Installing a ditty

```sh
# Official NavistAu ditties
comb ditty add comb/ui
comb ditty add comb/tail
comb ditty add comb/showcase

# Browse all ditties
comb ditty search
```

Or explore interactively at [beachcomber.sh/cove](https://beachcomber.sh/cove).

## Contributing a ditty

1. Scaffold a new ditty (flat `<name>/` or topic-namespaced `<topic>/<name>/`, e.g. `github/prs/`):
   ```sh
   comb ditty init my-provider
   ```
2. Validate your manifest and regenerate the repo index:
   ```sh
   comb ditty check .
   comb ditty index .
   ```
3. Open a pull request!

> **Note:** The `comb/*` namespace and `author = "https://github.com/NavistAu"` are reserved for official beachcomber ditties. Compiled plugins (`[[plugins]]`) and binaries (`[[bins]]`) must declare an HTTPS `source` repository URL and per-target SHA-256 checksums.
