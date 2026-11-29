# Contributing to modootoday/homebrew-tap

This repository is the official Homebrew tap for **modootoday** open-source software.

## Adding or Updating a Formula

1. Place each formula at `Formula/<name>.rb` using standard Homebrew Ruby DSL.
2. Download archives exclusively from official `https://github.com/modootoday/<repo>/releases/download/...` URLs.
3. Pin exact 64-character lowercase SHA-256 digests verified against the upstream release `SHA256SUMS` or `.sha256` files.
4. Include a meaningful `test do ... end` block that exercises the installed binary (for example `--version`).
5. Update the **Available Formulae** table in `README.md`.
6. Run the local validator before opening a PR:

```bash
python3 scripts/validate-formulae.py --check-urls
```

## Automation

Routine version bumps for supported formulae are automated via `.github/workflows/sync-formulae.yml` using pull-based release checks with zero cross-repo secrets.
