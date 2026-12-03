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
from typing import Any

ROOT = pathlib.Path(__file__).resolve().parents[1]
FORMULA_DIR = ROOT / "Formula"
README = ROOT / "README.md"
STABLE_V1_TAG_RE = re.compile(r"^v(1)\.(\d+)\.(\d+)$")


def fetch_json(url: str) -> Any:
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


def find_asset_url(release: dict[str, Any], asset_name: str) -> str | None:
    for asset in release.get("assets", []):
        if asset.get("name") == asset_name:
            return asset.get("browser_download_url")
    return None


def render_v1_formula(base_formula: str) -> str:
    """Transform an upstream arks.rb formula into keg-only Formula/arks@1.rb."""
    if "class Arks < Formula" not in base_formula:
        raise ValueError("unexpected arks.rb formula header (missing `class Arks < Formula`)")
    out = base_formula.replace("class Arks < Formula", "class ArksAT1 < Formula", 1)
    if "keg_only :versioned_formula" not in out:
        out = re.sub(
            r"(^\s*license\s+[^\n]+\n)",
            r"\1\n  keg_only :versioned_formula\n",
            out,
            count=1,
            flags=re.MULTILINE,
        )
    return out


def update_readme_version(formula_name: str, formula_rel: str, version: str) -> None:
    if not README.exists():
        return
    rd = README.read_text(encoding="utf-8")
    pattern = (
        rf"(\|\s*\[`{re.escape(formula_name)}`\]\({re.escape(formula_rel)}\)"
        r"\s*\|\s*`[^`]+`\s*\|\s*`)[^`]+(`)"
    )
    rd2 = re.sub(pattern, rf"\g<1>{version}\g<2>", rd)
    if rd2 != rd:
        README.write_text(rd2, encoding="utf-8", newline="\n")


def sync_arks() -> tuple[bool, str]:
    rel = fetch_json("https://api.github.com/repos/modootoday/arks/releases/latest")
    tag = rel["tag_name"]
    version = tag.lstrip("v")
    asset_url = find_asset_url(rel, "arks.rb")
    if not asset_url:
        print(f"skip arks {tag}: no arks.rb asset attached")
        return False, version

    new_formula = fetch_text(asset_url)
    target = FORMULA_DIR / "arks.rb"
    old_formula = target.read_text(encoding="utf-8") if target.exists() else ""
    changed = new_formula != old_formula
    if changed:
        target.write_text(new_formula, encoding="utf-8", newline="\n")
        subprocess.run(["ruby", "-c", str(target)], check=True)
        print(f"updated Formula/arks.rb to {version}")
    else:
        print(f"arks is already up to date ({version})")

    update_readme_version("arks", "Formula/arks.rb", version)
    return changed, version


def pick_latest_stable_v1_release(releases: list[dict[str, Any]]) -> dict[str, Any] | None:
    candidates: list[tuple[tuple[int, int, int], dict[str, Any]]] = []
    for rel in releases:
        if rel.get("draft") or rel.get("prerelease"):
            continue
        tag = str(rel.get("tag_name") or "")
        match = STABLE_V1_TAG_RE.match(tag)
        if not match:
            continue
        if not find_asset_url(rel, "arks.rb"):
            continue
        key = (int(match.group(1)), int(match.group(2)), int(match.group(3)))
        candidates.append((key, rel))
    if not candidates:
        return None
    candidates.sort(key=lambda item: item[0], reverse=True)
    return candidates[0][1]


def sync_arks_v1() -> tuple[bool, str]:
    releases = fetch_json("https://api.github.com/repos/modootoday/arks/releases?per_page=100")
    if not isinstance(releases, list):
        print("skip arks@1: unexpected GitHub releases response")
        return False, ""
    rel = pick_latest_stable_v1_release(releases)
    if rel is None:
        print("skip arks@1: no stable v1.x release with arks.rb asset found")
        return False, ""

    tag = rel["tag_name"]
    version = tag.lstrip("v")
    asset_url = find_asset_url(rel, "arks.rb")
    assert asset_url is not None
    new_formula = render_v1_formula(fetch_text(asset_url))

    target = FORMULA_DIR / "arks@1.rb"
    old_formula = target.read_text(encoding="utf-8") if target.exists() else ""
    changed = new_formula != old_formula
    if changed:
        target.write_text(new_formula, encoding="utf-8", newline="\n")
        subprocess.run(["ruby", "-c", str(target)], check=True)
        print(f"updated Formula/arks@1.rb to {version}")
    else:
        print(f"arks@1 is already up to date ({version})")

    update_readme_version("arks@1", "Formula/arks@1.rb", version)
    return changed, version


def main() -> int:
    changed_latest, ver_latest = sync_arks()
    changed_v1, ver_v1 = sync_arks_v1()
    summaries: list[str] = []
    if changed_latest:
        summaries.append(f"arks {ver_latest}")
    if changed_v1:
        summaries.append(f"arks@1 {ver_v1}")

    if summaries:
        print("SYNC_CHANGED=true")
        print(f"SYNC_SUMMARY={', '.join(summaries)}")
    else:
        print("SYNC_CHANGED=false")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
