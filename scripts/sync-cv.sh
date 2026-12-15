#!/usr/bin/env bash
# Copia el CV vigente en español al nombre fijo que usa el sitio.
# Lo elige desde mi-profile/cv/pdf/INDEX.yml (pieza cv.es, vigente: true).
# Origen configurable con CV_PDF_DIR. Por defecto la versión con contacto; CV_SC=true toma la sin contacto (-sc-).
set -euo pipefail

cd "$(dirname "$0")/.."

PDF_DIR="${CV_PDF_DIR:-$HOME/Projects/desarrollo-profesional/mi-profile/cv/pdf}"
SC="${CV_SC:-false}"
INDEX="$PDF_DIR/INDEX.yml"
DEST="static/files/Luciano-Delfino-CV-latest-base.pdf"

if [ ! -f "$INDEX" ]; then
  echo "No se encontró $INDEX" >&2
  exit 1
fi

matches=$(grep -E "pieza: cv\.es,.*sc: $SC,.*vigente: true" "$INDEX" \
  | sed -E 's/.*archivo: ([^,]+),.*/\1/')
count=$(printf '%s\n' "$matches" | grep -c . || true)
if [ "$count" -ne 1 ]; then
  echo "Se esperaba 1 PDF vigente de cv.es con sc: $SC en $INDEX y hay $count" >&2
  exit 1
fi

src="$PDF_DIR/$matches"
if [ ! -f "$src" ]; then
  echo "No existe $src" >&2
  exit 1
fi

mkdir -p "$(dirname "$DEST")"
cp "$src" "$DEST"
echo "$src -> $DEST"
