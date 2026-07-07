#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
PLIST_SRC="$SCRIPT_DIR/com.codex.dialogue-log.daily.plist"
PLIST_DST="$HOME/Library/LaunchAgents/com.codex.dialogue-log.daily.plist"
LABEL="com.codex.dialogue-log.daily"
UID="$(id -u)"
DOMAIN="gui/$UID"

if [ ! -f "$PLIST_SRC" ]; then
  echo "Missing plist: $PLIST_SRC" >&2
  exit 1
fi

mkdir -p "$HOME/Library/LaunchAgents"
cp "$PLIST_SRC" "$PLIST_DST"

if launchctl print "$DOMAIN/$LABEL" >/dev/null 2>&1; then
  launchctl bootout "$DOMAIN" "$PLIST_DST" >/dev/null 2>&1 || true
fi

launchctl bootstrap "$DOMAIN" "$PLIST_DST"
launchctl enable "$DOMAIN/$LABEL"

echo "Installed $LABEL"
echo "To uninstall later:"
echo "  launchctl bootout $DOMAIN $PLIST_DST"
