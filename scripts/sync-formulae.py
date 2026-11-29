#!/usr/bin/env python3
"""Pull-based formula sync for official modootoday upstream releases (zero secrets required)."""

from __future__ import annotations

import json
import os
import pathlib
import re
import subprocess
import sys
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parents[1]
FORMULA_DIR = ROOT / "Formula"
README = ROOT / "README.md"


def fetch_json(url: str) -> dict:
    headers = {
        "Accept": "application/vnd.github+json",
        "User-Agent": "modootoday-homebrew-tap-sync/1.0",
    }
    token = os.environ.get("GH_TOKEN") or os.environ.get("GITHUB_TOKEN")
    if token and url.startswith("https://api.github.com/"):
        headers["Authorization"] = f"Bearer {token}"
    req = urllib.request.Request(url, headers=headers)
    with urllib.request.urlopen(req, timeout=30) as resp:
        return json.loads(resp.read().decode("utf-8"))


def fetch_text(url: str) -> str:
    req = urllib.request.Request(url, headers={"User-Agent": "modootoday-homebrew-tap-sync/1.0"})
    with urllib.request.urlopen(req, timeout=30) as resp:
        return resp.read().decode("utf-8")


def sync_arks() -> tuple[bool, str]:
    rel = fetch_json("https://api.github.com/repos/modootoday/arks/releases/latest")
    tag = rel["tag_name"]
    version = tag.lstrip("v")
    asset_url = None
    for asset in rel.get("assets", []):
        if asset["name"] == "arks.rb":
            asset_url = asset["browser_download_url"]
            break
    if not asset_url:
        print(f"skip arks {tag}: no arks.rb asset attached")
        return False, version

    new_formula = fetch_text(asset_url)
    target = FORMULA_DIR / "arks.rb"
    old_formula = target.read_text(encoding="utf-8") if target.exists() else ""
    if new_formula == old_formula:
        print(f"arks is already up to date ({version})")
        return False, version

    target.write_text(new_formula, encoding="utf-8")
    subprocess.run(["ruby", "-c", str(target)], check=True)
    # Sync version column in README.md table
    if README.exists():
        rd = README.read_text(encoding="utf-8")
        rd2 = re.sub(
            r"(\|\s*\[`arks`\]\(Formula/arks\.rb\)\s*\|\s*`arks`\s*\|\s*`)[^`]+(`)",
            rf"\g<1>{version}\g<2>",
            rd,
        )
        README.write_text(rd2, encoding="utf-8")
    print(f"updated Formula/arks.rb to {version}")
    return True, version


def main() -> int:
    changed, ver = sync_arks()
    if changed:
        print(f"SYNC_CHANGED=true")
        print(f"SYNC_SUMMARY=arks {ver}")
    else:
        print("SYNC_CHANGED=false")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
