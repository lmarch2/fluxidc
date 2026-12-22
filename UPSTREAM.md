# Upstream provenance

FluxIDC is a modified distribution of [Lingyan000/fluxdo](https://github.com/Lingyan000/fluxdo).

## Imported baseline

- FluxDO commit: `a8bfb85d4fe5ab5bb851e9f982a96ed40cfa3a27`
- FluxDO release line: `v0.2.33`
- `packages/fluxdo_render`: `520fac5e6bd544892627b36e9bca7f2111b16fe8`

The upstream remote and merge history are retained. The Rust native core (`core/`) is maintained directly in the workspace, while `packages/fluxdo_render` remains a Git submodule, so source checkouts must initialize submodules before bootstrapping the Flutter workspace.

## FluxIDC changes

- Replaced the site endpoint, trusted domains, ECH built-in domains and deep-link handling with IDC Flare values.
- Replaced visible application branding, splash motion geometry and platform icons with IDC Flare assets.
- Retained the established `com.fdcflare.client` package ID and `idcflare` URL scheme for upgrade compatibility, while user-visible branding and release artifacts use FluxIDC.
- Disabled Linux.DO-only Credit, CDK, Connect, mini-apps and metaverse integrations; the site plugin registry uses IDC Flare configuration without Linux.DO-only plugins.
- Uses FluxIDC's own GitHub Releases for application updates and keeps crash reporting disabled until an independent service is configured.

Internal package names, native method-channel identifiers and the `fluxdo_render` package name are intentionally retained where renaming would add compatibility risk without changing user-visible behavior.

## License

FluxDO is distributed under GNU GPL v3. FluxIDC keeps the same `LICENSE` and provides this provenance record so upstream authorship and the modified nature of this distribution remain clear.
