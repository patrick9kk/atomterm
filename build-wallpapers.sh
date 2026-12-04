#!/usr/bin/env bash
# Gera os wallpapers das 3 variantes com o Chrome headless (sem dependências extras).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
OUT="${HOME}/.local/share/atomterm/wallpapers"
PROFILE="$(mktemp -d)"            # perfil temporário: não toca no seu Chrome
trap 'rm -rf "$PROFILE"' EXIT
mkdir -p "$OUT"
W=2560; H=1600                    # tela do notebook (eDP-1); no HDMI o COSMIC usa "Zoom"
for v in full cherenkov robco; do
  google-chrome --headless=new --disable-gpu --hide-scrollbars --no-first-run \
    --user-data-dir="$PROFILE" --window-size="$W,$H" --virtual-time-budget=3000 \
    --screenshot="$OUT/atomterm-$v.png" \
    "file://$ROOT/wallpaper/render.html?v=$v&w=$W&h=$H" >/dev/null 2>&1
  echo "  ✓ $OUT/atomterm-$v.png"
done
