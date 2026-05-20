#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC_NEKO="$SCRIPT_DIR/neko-app"
SRC_XAPP="$SCRIPT_DIR/xapp-share"
DST_NEKO="/usr/local/bin/neko-app"
DST_XAPP="/usr/local/bin/xapp-share"

if [[ ! -f "$SRC_NEKO" ]]; then
  echo "ERROR: source script not found: $SRC_NEKO" >&2
  exit 1
fi
if [[ ! -f "$SRC_XAPP" ]]; then
  echo "ERROR: source script not found: $SRC_XAPP" >&2
  exit 1
fi

if ! command -v xpra >/dev/null 2>&1; then
  echo "Installing xpra..."
  apt-get update
  apt-get install -y xpra xauth
fi

echo "Installing global commands:"
echo "  $DST_XAPP"
echo "  $DST_NEKO"
install -m 0755 "$SRC_XAPP" "$DST_XAPP"
install -m 0755 "$SRC_NEKO" "$DST_NEKO"

echo "Done. Verify with:"
echo "  neko-app --help"
echo "  xapp-share --help"