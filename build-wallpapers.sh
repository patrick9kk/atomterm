#!/usr/bin/env bash
# Gera os wallpapers estáticos (um quadro do núcleo animado) das 4 variantes.
# Usados pelo COSMIC quando a animação está pausada (bateria) ou desligada.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
OUT="${HOME}/.local/share/atomterm/wallpapers"
mkdir -p "$OUT"
for v in full cherenkov robco sobria; do
  "$ROOT/wallpaper/export-nucleus.sh" "$v" "$OUT/atomterm-$v.png" 2560 1600
done
