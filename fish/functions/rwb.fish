function rwb
    set -l script ~/.config/hypr/scripts/waybar-reload.sh

    pkill -f waybar-reload.sh 2>/dev/null
    pkill -x waybar 2>/dev/null
    sleep 0.5
    nohup $script &>/tmp/waybar-reload.log &
    disown
end
