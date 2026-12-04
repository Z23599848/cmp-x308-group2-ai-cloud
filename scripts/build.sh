#!/usr/bin/env bash
# Build the Group 2 deck to PDF (for Moodle upload) and PPTX (for rehearsal with speaker notes).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DECK="$ROOT/slides/deck.md"
OUT_DIR="$ROOT/dist"
PDF_NAME="AliGanji_OmarAziz_AhmedLayan_IssaAmtot_Portfolio2_Presentation.pdf"
PPTX_NAME="AliGanji_OmarAziz_AhmedLayan_IssaAmtot_Portfolio2_Presentation.pptx"

mkdir -p "$OUT_DIR"
cd "$ROOT"

if ! [ -x "$ROOT/node_modules/.bin/marp" ]; then
  echo "Marp CLI not installed. Run: npm install" >&2
  exit 1
fi

MARP="$ROOT/node_modules/.bin/marp"

"$MARP" "$DECK" --pdf --allow-local-files --browser-timeout 60 -o "$OUT_DIR/$PDF_NAME"
"$MARP" "$DECK" --pptx --allow-local-files --browser-timeout 60 -o "$OUT_DIR/$PPTX_NAME"

echo "Built:"
echo "  $OUT_DIR/$PDF_NAME   (upload this one to Moodle)"
echo "  $OUT_DIR/$PPTX_NAME  (rehearsal copy with speaker notes)"
