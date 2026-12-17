#!/usr/bin/env bash
set -euo pipefail

echo ":: Fetching latest NuLL Kernel release..."
TMP_DIR="$(mktemp -d /tmp/null-kernel-install.XXXXXX)"
trap 'rm -rf "$TMP_DIR"' EXIT

URLS=$(python3 - <<'PY'
import json, urllib.request
req = urllib.request.Request(
    "https://api.github.com/repos/SomeoneStoleMyFood/NuLL-Kernel/releases/latest",
    headers={"User-Agent": "NuLL-Kernel-Installer/1.0", "Accept": "application/vnd.github+json"},
)
with urllib.request.urlopen(req, timeout=15) as r:
    data = json.load(r)
for a in data.get("assets", []):
    n = a.get("name", "")
    if n.endswith(".pkg.tar.zst") and "-dbg" not in n:
        print(a["browser_download_url"])
PY
)

if [ -z "$URLS" ]; then
    echo "!! No linux-null packages found in latest release." >&2
    exit 1
fi

PKGS=()
while IFS= read -r url; do
    fname="$(basename "$url")"
    echo ":: Downloading $fname..."
    curl -fSL "$url" -o "$TMP_DIR/$fname"
    PKGS+=("$TMP_DIR/$fname")
done <<< "$URLS"

echo ":: Installing linux-null packages..."
sudo pacman -U --noconfirm "${PKGS[@]}"

if [ -f /boot/grub/grub.cfg ] && command -v grub-mkconfig >/dev/null 2>&1; then
    echo ":: Updating GRUB config..."
    sudo grub-mkconfig -o /boot/grub/grub.cfg
fi

echo ":: Done! Reboot to use linux-null."
