#!/usr/bin/env bash
# Exporta um quadro do wallpaper animado como PNG: export-nucleus.sh <variante> <saida.png> [largura] [altura]
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
V=${1:-full}; OUT=${2:-nucleus-$V.png}; W=${3:-2560}; H=${4:-1600}
P="$(mktemp -d)"; trap 'rm -rf "$P"' EXIT
google-chrome --headless=new --disable-gpu --no-first-run --user-data-dir="$P" --window-size="$W,$H" \
  --virtual-time-budget=4000 --dump-dom "file://$DIR/nucleus.html?v=$V&still=1&w=$W&h=$H" 2>/dev/null |
  python3 -c "import sys,re,base64; m=re.search(r'data:image/png;base64,([A-Za-z0-9+/=]+)', sys.stdin.read()); open(sys.argv[1],'wb').write(base64.b64decode(m.group(1)))" "$OUT"
echo "  ✓ $OUT"
