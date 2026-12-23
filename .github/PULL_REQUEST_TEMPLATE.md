## Summary

- **Ditty path:** `<topic>/<name>` (or `<name>`)
- **Asset types:** `config` / `theme` / `plugin` / `bin`
- **Description:** Brief summary of what this ditty adds or changes.

## Checklist

- [ ] `author` in `ditty.toml` is a canonical HTTPS profile/org URL (not `https://github.com/NavistAu` for third-party ditties).
- [ ] `README.md` documents installation (`comb ditty add ...`), exposed fields/behaviour, and any required tools.
- [ ] Ran `comb ditty check .` with zero errors.
- [ ] Ran `comb ditty index .` and committed updated `index.toml` and `index.json`.
- [ ] Tested locally with `comb ditty add ./<path>`.
- [ ] *(If shipping `[[plugins]]` or `[[bins]]`)* `source` URL and per-target `sha256` checksums are verified.
- [ ] Licensed under the root MIT `LICENSE` (or includes its own permissive `LICENSE` file in the ditty directory).
