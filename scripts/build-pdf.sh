#!/bin/sh
# Renders the downloadable résumé PDFs from the pages' print styles (css/site.css, @media print).
# Run after editing index.html or es/index.html, then commit the PDFs with the change.
#   scripts/build-pdf.sh
set -eu
cd "$(dirname "$0")/.."

CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
PORT="${PORT:-8731}"

python3 -m http.server "$PORT" --bind 127.0.0.1 >/dev/null 2>&1 &
SERVER=$!
trap 'kill $SERVER 2>/dev/null' EXIT INT TERM
until curl -sf "http://127.0.0.1:$PORT/" >/dev/null; do sleep 0.2; done

render() { # url-path output-file
  "$CHROME" --headless --disable-gpu --no-pdf-header-footer --run-all-compositor-stages-before-draw \
    --virtual-time-budget=5000 --print-to-pdf="$2" "http://127.0.0.1:$PORT$1" 2>/dev/null
  echo "wrote $2"
}
render / hector-benitez-resume.pdf
render /es/ es/hector-benitez-cv.pdf
