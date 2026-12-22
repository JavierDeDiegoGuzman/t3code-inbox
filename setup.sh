#!/usr/bin/env bash
# Clona T3 Code en el commit base y le aplica el frontend personalizado.
set -euo pipefail
BASE=7d83e0cad9
HERE="$(cd "$(dirname "$0")" && pwd)"
DEST="${1:-t3code}"
git clone https://github.com/pingdotgg/t3code.git "$DEST"
cd "$DEST"
git checkout -b inbox "$BASE"
git apply "$HERE/inbox.patch"
pnpm install
echo "Listo en $DEST (rama inbox)."
