#!/bin/sh
EXT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
APP="$EXT_DIR/bin/zlibrary-gtk2"
LOG="/mnt/us/zlibrary-gtk2.log"
if [ ! -x "$APP" ]; then
    echo "Z-Library binary is missing: $APP" > "$LOG"
    echo "Build the ARM binary and copy it to extension/zlibrary/bin/zlibrary-gtk2." >> "$LOG"
    exit 1
fi
# Preserve the Kindle's existing display/session variables; do not start a second X server.
export HOME="${HOME:-/mnt/us}"
exec "$APP" >> "$LOG" 2>&1
