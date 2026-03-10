#!/usr/bin/env bash

# если dunst не запущен
pgrep -x dunst >/dev/null || {
    echo '{"output":"🔕","class":"disabled"}'
    exit 0
}

# переключаем
dunstctl set-paused toggle

# читаем новое состояние
if [ "$(dunstctl is-paused 2>/dev/null)" = "true" ]; then
    echo '{"output":"🔕","class":"paused"}'
else
    echo '{"output":"🔔","class":"active"}'
fi
