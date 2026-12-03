<h1 align="center">modootoday/homebrew-tap</h1>

<p align="center">
  Official Homebrew tap for <a href="https://github.com/modootoday"><strong>modootoday</strong></a> open-source developer tools on macOS and Linux.
</p>

<p align="center">
  <a href="https://github.com/modootoday/homebrew-tap/actions/workflows/ci.yml"><img src="https://github.com/modootoday/homebrew-tap/actions/workflows/ci.yml/badge.svg" alt="CI" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-Apache--2.0%20OR%20MIT-blue" alt="License" /></a>
  <a href="https://modoo.today"><img src="https://img.shields.io/badge/org-modootoday-0a66c2" alt="modootoday" /></a>
  <a href="https://github.com/modootoday/scoop-bucket"><img src="https://img.shields.io/badge/Windows-Scoop%20Bucket-0078d4" alt="Windows Scoop Bucket" /></a>
</p>

---

## Quick Start

Add the official **modootoday** tap once, then install any tool in the catalog:

```bash
brew tap modootoday/tap
brew install arks
brew install specfold
```

Or install directly in a single command:

```bash
brew install modootoday/tap/arks
brew install modootoday/tap/arks@1   # 1.x GA LTS line (keg-only)
brew install modootoday/tap/specfold
```

Upgrade installed tools anytime:

```bash
brew update
brew upgrade arks specfold
```

## Available Formulae

| Formula | Binaries | Version | Platforms | Description | Docs |
|---------|----------|---------|-----------|-------------|------|
| [`arks`](Formula/arks.rb) | `arks` | `1.3.12` | macOS `arm64` / `x86_64`, Linux `x86_64` / `arm64` | Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server (latest GA line) | [arks.build](https://arks.build/) |
| [`arks@1`](Formula/arks@1.rb) | `arks` | `1.3.12` | macOS `arm64` / `x86_64`, Linux `x86_64` / `arm64` | Pinned `1.x` GA LTS maintenance line of `arks` (keg-only, coexists side-by-side with `arks`) | [arks.build](https://arks.build/) |
| [`specfold`](Formula/specfold.rb) | `spec`, `specfold` | `0.11.0` | macOS `arm64` / `x86_64`, Linux `x86_64` / `arm64` | Repository design, planning, and maintenance CLI built for humans and AI agents | [specfold.build](https://specfold.build) |

> **Using Windows?** Install modootoday CLI tools via our official Windows Scoop bucket: [`modootoday/scoop-bucket`](https://github.com/modootoday/scoop-bucket).
>
> **More modootoday tools:** Explore the full organization catalog — including [`envs`](https://envs.build), [`pmcp`](https://pmcp.build), [`playpilot`](https://playpilot.io), [`humanymous`](https://humanymous.net), and [`meari`](https://github.com/modootoday/meari) — at [github.com/modootoday](https://github.com/modootoday).

## Verification & Security Honesty

- Every formula in `Formula/*.rb` downloads prebuilt release archives exclusively over `https://github.com/modootoday/...` and verifies strict 64-hex SHA-256 checksums published by each upstream repository's release workflow.
- CI automatically validates Ruby syntax (`ruby -c`), formula policy invariants, archive URL reachability, and live Homebrew installation tests on every pull request.
- A daily zero-secret pull-based sync workflow (`sync-formulae.yml`) checks upstream `modootoday/*` releases and opens reviewable pull requests when new versions ship.
- **Unsigned binaries notice:** Prebuilt archives distributed through this tap are checksum-verified (`SHA256SUMS`) and unsigned; this tap does **not** claim Apple Developer ID notarization.

## Uninstall

```bash
brew uninstall arks specfold
brew untap modootoday/tap
```

## Contributing, Security & License

- **Contributing:** See [CONTRIBUTING.md](CONTRIBUTING.md) for adding or updating a modootoday formula.
- **Security:** Report security issues privately via [GitHub Security Advisories](https://github.com/modootoday/homebrew-tap/security/advisories/new). See [SECURITY.md](SECURITY.md).
- **License:** Dual-licensed under **Apache-2.0 OR MIT** ([`LICENSE`](LICENSE), [`LICENSE-APACHE`](LICENSE-APACHE), [`LICENSE-MIT`](LICENSE-MIT)).
