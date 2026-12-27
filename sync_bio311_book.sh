#!/bin/bash
# Syncs the rendered bio311_2027 Quarto Book (classes/bio311_2027/_book) into the
# main site's docs/classes/bio311_2027/ output directory. The main site project
# excludes bio311_2027's chapters/slides/_book from its own render (it's a nested
# book project rendered independently), so this script copies the book's already-
# rendered HTML output into place after each `quarto render` of the main site.
#
# Run this:
#   1. After rendering the bio311 book itself (cd classes/bio311_2027 && quarto render)
#   2. After rendering the main site (quarto render), since the site render clears
#      docs/classes/bio311_2027/{chapters,slides,site_libs,search.json}
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BOOK_SRC="$SCRIPT_DIR/classes/bio311_2027/_book"
BOOK_DEST="$SCRIPT_DIR/docs/classes/bio311_2027"

if [ ! -d "$BOOK_SRC" ]; then
  echo "ERROR: $BOOK_SRC does not exist. Render the book first:"
  echo "  (cd classes/bio311_2027 && quarto render)"
  exit 1
fi

mkdir -p "$BOOK_DEST"

# Copy book output, but never overwrite index.html (the main site renders its own
# index.qmd -> index.html with the site's navbar/theme so it matches the rest of
# the site; the book's own index.html is a bare standalone page).
rsync -a --exclude 'index.html' "$BOOK_SRC/" "$BOOK_DEST/"

echo "Synced bio311_2027 book output into docs/classes/bio311_2027/"
