function rwb
    pkill -ie waybar
    waybar -c ~/.config/waybar/hypr_config.json &>/dev/null &
    disown
end
