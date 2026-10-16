#!/usr/bin/env bash
# Re-pin the ArtCraft Craft apps in modules/features/craft-apps.nix to the
# latest GitHub release of each app. Updates version + sha256 in place.
#
# Nix cannot fetch "latest" at build time (it needs a fixed hash), so run this
# when you want to bump the apps, then rebuild.
set -euo pipefail
cd "$(dirname "$0")"

python3 - <<'PY'
import json
import re
import subprocess
import urllib.request
from pathlib import Path

APPS = [
    "photocraft",
    "filmcraft",
    "wordcraft",
    "pdfcraft",
    "gridcraft",
    "deckcraft",
    "figcraft",
]

path = Path("modules/features/craft-apps.nix")
lines = path.read_text().splitlines()

latest = {}
for app in APPS:
    with urllib.request.urlopen(
        f"https://api.github.com/repos/storytold/{app}/releases/latest"
    ) as resp:
        release = json.load(resp)
    version = release["tag_name"].lstrip("v")
    asset_name = f"{app}-{version}-linux-x86_64.tar.gz"
    url = next(
        a["browser_download_url"] for a in release["assets"] if a["name"] == asset_name
    )
    prefetch = subprocess.check_output(
        ["nix", "store", "prefetch-file", "--json", url], text=True
    )
    latest[app] = (version, json.loads(prefetch)["hash"])

current = None
changed = False
for i, line in enumerate(lines):
    match = re.match(r"\s*(\w+) = \{\s*$", line)
    if match and match.group(1) in APPS:
        current = match.group(1)
        continue
    if current and re.match(r"\s*\}\s*;\s*$", line):
        current = None
        continue
    if not current:
        continue
    if re.match(r'\s*version = "', line):
        new_line = re.sub(r'"[^"]*"', f'"{latest[current][0]}"', line)
    elif re.match(r'\s*hash = "', line):
        new_line = re.sub(r'"[^"]*"', f'"{latest[current][1]}"', line)
    else:
        continue
    if new_line != line:
        changed = True
    lines[i] = new_line

if changed:
    path.write_text("\n".join(lines) + "\n")
    print(f"updated {path}")
else:
    print(f"{path} already up to date")

for app in APPS:
    print(f"  {app}: {latest[app][0]}")
PY
