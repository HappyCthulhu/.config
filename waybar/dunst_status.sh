#!/usr/bin/env bash

# если dunst не запущен — не трогаем DBus вообще
if ! pgrep -x dunst >/dev/null; then
    echo "🔕"
    exit 0
fi

# теперь можно безопасно спрашивать статус
if [ "$(dunstctl is-paused 2>/dev/null)" = "true" ]; then
    echo "🔕"
else
    echo "🔔"
fi
