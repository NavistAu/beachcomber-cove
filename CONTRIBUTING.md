# Contributing to beachcomber-cove

Thanks for contributing a ditty to `NavistAu/beachcomber-cove`!

## Directory layout & namespaces

- Use a **topic namespace** (`<topic>/<name>/`, e.g. `github/prs/`, `dev/deps/`, `themes/my-theme/`) when a ditty belongs to a broader ecosystem, service, or category, or a flat `<name>/` for standalone tools.
- The `comb/*` namespace and `author = "https://github.com/NavistAu"` are **reserved for official beachcomber ditties**.

## Scaffolding and validating a ditty

1. Scaffold a new ditty:
   ```sh
   comb ditty init <path>
   ```
2. Fill in `ditty.toml` and include a `README.md` documenting installation, fields/usage, and any external CLI dependencies:
   - **`author`:** Must be a canonical HTTPS profile or organisation URL (for example `https://github.com/<your-handle>`).
   - **`source`:** Required for ditties shipping compiled plugins (`[[plugins]]`) or binaries (`[[bins]]`), pointing to the HTTPS source repository URL.
   - **Checksums:** Every `[[plugins]]` and `[[bins]]` target must include an HTTPS `url` and a lowercase 64-hex-character `sha256`.
   - **Pure themes:** Theme ditties use `themes = ["my-theme.toml"]` (or `.tmTheme`) and require no executable trust prompts.
3. Validate your ditty and regenerate the repository index:
   ```sh
   comb ditty check .
   comb ditty index .
   comb ditty index --check .
   ```
4. Test installing locally before opening your PR:
   ```sh
   comb ditty add ./<path>
   ```

## Licensing

By default, contributions to `beachcomber-cove` are licensed under the repository's root [MIT License](./LICENSE). If your ditty uses a different OSI-approved permissive license (such as Apache-2.0 or BSD-3-Clause), include a `LICENSE` file inside your ditty's directory and note it in your PR.
