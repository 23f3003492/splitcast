#!/usr/bin/env bash
# Renders tools/cover.html into docs/cover-studio.webp (README) and docs/social.png (link preview). Needs Chrome and Pillow.
set -euo pipefail
cd "$(dirname "$0")/.."
chrome="${CHROME:-/c/Program Files/Google/Chrome/Application/chrome.exe}"
root="$(cygpath -m "$PWD")"
shoot() { "$chrome" --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files --user-data-dir="$(cygpath -w "$(mktemp -d)")" --default-background-color=00000000 --window-size="$1" --screenshot="$(cygpath -w "$PWD/docs/$2")" "file:///$root/tools/cover.html$3" 2>/dev/null; }
shoot 1920,1000 cover-studio.png ""
shoot 1920,960 social.png "#social"
python -c "from PIL import Image; Image.open('docs/social.png').convert('RGB').resize((1280, 640), Image.LANCZOS).save('docs/social.png', optimize=True)"
python -c "from PIL import Image; Image.open('docs/cover-studio.png').save('docs/cover-studio.webp', quality=92, method=6)"
rm docs/cover-studio.png
