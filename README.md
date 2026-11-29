# modootoday/homebrew-tap

Official Homebrew tap for [`arks`](https://github.com/modootoday/arks) — native Rust Git-compatible CLI, daemon, forge client, and self-hosted server.

## Install

```bash
brew tap modootoday/tap
brew install arks
```

Or in a single command:

```bash
brew install modootoday/tap/arks
```

## Verify

```bash
arks --version
arks doctor
```

## Notes

- Installs checksummed prebuilt release archives from [modootoday/arks Releases](https://github.com/modootoday/arks/releases) (macOS Apple Silicon `arm64`, Linux `x86_64`, and Linux `arm64` from `v1.1.0+`).
- Release archives are checksum-verified (`SHA256SUMS`) and unsigned (no Apple Developer ID notarization is claimed).
- Documentation: <https://modootoday.github.io/arks/>
