#!/usr/bin/env python3
"""Validate all Homebrew formulae in Formula/*.rb for syntax, policy, and URL health."""

from __future__ import annotations

import argparse
import pathlib
import re
import subprocess
import sys
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parents[1]
FORMULA_DIR = ROOT / "Formula"
URL_RE = re.compile(r'url\s+"([^"]+)"')
SHA_RE = re.compile(r'sha256\s+"([0-9a-f]{64})"')
ALLOWED_PREFIX = "https://github.com/modootoday/"


def check_url(url: str) -> None:
    req = urllib.request.Request(url, method="HEAD", headers={"User-Agent": "modootoday-tap-ci/1.0"})
    with urllib.request.urlopen(req, timeout=20) as resp:
        if resp.status >= 400:
            raise RuntimeError(f"HTTP {resp.status} for {url}")


def main() -> int:
    parser = argparse.ArgumentParser(description="Validate modootoday/homebrew-tap formulae")
    parser.add_argument("--check-urls", action="store_true", help="Verify remote archive URLs return HTTP 2xx/3xx")
    args = parser.parse_args()

    formulae = sorted(FORMULA_DIR.glob("*.rb"))
    if not formulae:
        print("FAIL: no Formula/*.rb files found", file=sys.stderr)
        return 1

    errors: list[str] = []
    for path in formulae:
        rel = path.relative_to(ROOT).as_posix()
        proc = subprocess.run(["ruby", "-c", str(path)], text=True, capture_output=True)
        if proc.returncode != 0:
            errors.append(f"{rel}: ruby -c failed: {proc.stderr.strip()}")
            continue

        text = path.read_text(encoding="utf-8")
        urls = URL_RE.findall(text)
        shas = SHA_RE.findall(text)
        if not urls:
            errors.append(f"{rel}: no url entries found")
        if len(urls) != len(shas):
            errors.append(f"{rel}: url count ({len(urls)}) != valid 64-hex sha256 count ({len(shas)})")
        if "test do" not in text:
            errors.append(f"{rel}: missing `test do` block")
        for url in urls:
            if not url.startswith(ALLOWED_PREFIX):
                errors.append(f"{rel}: disallowed URL outside {ALLOWED_PREFIX}: {url}")
            elif args.check_urls:
                try:
                    check_url(url)
                except Exception as exc:
                    errors.append(f"{rel}: unreachable URL {url}: {exc}")
        print(f"OK: {rel} ({len(urls)} targets)")

    if errors:
        for err in errors:
            print(f"FAIL: {err}", file=sys.stderr)
        return 1
    print(f"PASS: validated {len(formulae)} formulae cleanly")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
