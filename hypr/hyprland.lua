-- Сконвертировано из hyprland.conf (lang2lua + ручные правки) для Hyprland 0.57.2.
-- Исходник: ~/.config/hypr/hyprland.conf

local mod = "SUPER"
local terminal = "kitty"
local filemanager = "pcmanfm"
local browser = "brave"
local menu = "rofi -show drun"

local brave_flags = browser
    .. " --restore-last-session --enable-features=UseOzonePlatform --ozone-platform=wayland"
    .. " --disable-features=WaylandWpColorManagerV1 --class=brave-new --remote-debugging-port=9222"
    .. " --extensions-on-chrome-urls %U"

-- если краши не исчезли - значит, эти переменные не помогли
hl.env("AQ_NO_EXPLICIT_SYNC", "1")
hl.env("WLR_NO_HARDWARE_CURSORS", "1")
hl.env("ACCESSIBILITY_ENABLED", "1")
hl.env("QT_ACCESSIBILITY", "1")
-- == Monitors ==
-- monitor=,preferred,auto,auto
-- == General ==

hl.config({
    general = {
        gaps_in = 14,
        gaps_out = -2,
        border_size = 2,
        layout = "dwindle",
        resize_on_border = false,
        allow_tearing = false,
    },
})
-- Permit a replacement lockscreen to recover an already locked session if the
-- previous process dies. Without this, Hyprland keeps the emergency screen.

hl.config({
    misc = {
        allow_session_lock_restore = true,
    },
})
-- == Decoration (rounding, shadows, blur) ==

hl.config({
    decoration = {
        rounding = 5,
        rounding_power = 2,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            vibrancy = 0.17,
        },
        shadow = {
            enabled = true,
            range = 20,
            render_power = 3,
            color = "rgba(0,0,0,0.6)",
        },
    },
})
-- == Layout-specific ==

hl.config({
    dwindle = {
        preserve_split = true,
    },
})

hl.config({
    master = {
        new_status = "master",
    },
})

hl.config({
    debug = {
        disable_logs = false,
        damage_tracking = 2,
    },
})
-- == Input ==

hl.config({
    input = {
        kb_layout = "us,ru",
        kb_variant = "",
        kb_options = "grp:win_space_toggle",
        follow_mouse = 1,
    },
})
-- == Pointer device ==
hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})
-- == Gestures ==
-- gestures {
-- workspace_swipe = false
-- }
-- == Autostart ==
-- exec-once = hyprctl plugin load ~/.config/hypr/plugins/hyprspace.so
-- exec-once = copyq
-- exec-once = dunst -conf ~/.config/dunst/dunstrc
-- switch_layout.sh -s читает профили напрямую из kanshi config
-- exec-once = warpd
-- ########exec-once = /opt/google/chrome/google-chrome --profile-directory=Default --app-id=majiogicmcnmdhhlgmkahaleckhjbmlk
-- exec-once = systemctl --user import-environment DISPLAY WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP
-- exec-once = dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK
-- == Plugins ==
-- plugin {
-- hyprexpo {
-- columns            = 3        # число столбцов в превью
-- gap_size           = 4        # расстояние между окнами
-- bg_col             = rgb(11,11,11)
-- workspace_method   = center current  # как располагать: {first|center} [workspace]
-- }
-- virtual-desktops {
-- cycleworkspaces = 1       # при попытке переключиться на текущий ВРС — происходит круговой переход
-- # names = 1:coding,2:web,3:chat  # (опционально) даём имена ВРС
-- }
-- hyprspace {
-- # (по желанию) columns = 3
-- }
-- }
-- == Keybindings ==
-- binds {
-- allow_workspace_cycles = true
-- # Win+I — обзор рабочих столов (expo)
-- bind = $mod, C, overview:toggle, all
-- window_direction_monitor_fallback = true
-- }
-- Super+Escape — перегрузить конфиг Hyprland
hl.bind(mod .. " + ESCAPE", hl.dsp.exec_cmd("hyprctl reload"))
-- Focus on different outputs via Super+Alt+{H/L/K/J}
hl.bind(mod .. " + ALT + H", hl.dsp.focus({ monitor = "-1" }))
hl.bind(mod .. " + ALT + L", hl.dsp.focus({ monitor = "+1" }))
hl.bind(mod .. " + ALT + K", hl.dsp.focus({ monitor = "-1" }))
hl.bind(mod .. " + ALT + J", hl.dsp.focus({ monitor = "+1" }))
-- Accessibility / Orca (native Wayland)
hl.bind(mod .. " + ALT + S", hl.dsp.exec_cmd("pgrep -x orca >/dev/null && pkill -x orca || (orca >/tmp/orca-start.log 2>&1 &)"))
hl.bind(mod .. " + ALT + X", hl.dsp.exec_cmd("spd-say --cancel"))
hl.bind(mod .. " + ALT + R", hl.dsp.send_shortcut({ mods = "CAPS CTRL", key = "K" }))
-- Launch terminal
hl.bind(mod .. " + RETURN", hl.dsp.exec_cmd(terminal))
-- Hex voice dictation: Hyprland's portal takes shortcuts without a key,
-- so they must be bound here (hold End to dictate, F10 to paste last).
hl.bind("End", hl.dsp.global("anomaly.hex:dictation"))
hl.bind("F10", hl.dsp.global("anomaly.hex:paste-last"))
-- Close window
hl.bind(mod .. " + BACKSPACE", hl.dsp.window.close())
-- hints
-- bind = SUPER, H, exec, hints
-- bind = SUPER, Y, exec, hints --mode scroll
-- Media keys
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 2%+"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 2%-"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute   @DEFAULT_AUDIO_SINK@ toggle"))
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute   @DEFAULT_AUDIO_SOURCE@ toggle"))
hl.bind(mod .. " + F11", hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 2%-"))
hl.bind(mod .. " + F12", hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 2%+"))
hl.bind(mod .. " + SHIFT + F11", hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 10%-"))
hl.bind(mod .. " + SHIFT + F12", hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 10%+"))
-- На случай если после обновления F11/F12 стали отдавать XF86Audio* вместо F-клавиш
hl.bind(mod .. " + XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 2%-"))
hl.bind(mod .. " + XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 2%+"))
hl.bind(mod .. " + SHIFT + XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 10%-"))
hl.bind(mod .. " + SHIFT + XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 10%+"))
hl.workspace_rule({
    workspace = "special:clipse",
    on_created_empty = "[float;center;size 900 600] kitty --class clipse -e clipse",
    persistent = false,
})
hl.bind(mod .. " + I", hl.dsp.workspace.toggle_special("clipse"))
-- Увеличение яркости
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set +5%"))
-- Уменьшение яркости
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"))
-- AirPods support
hl.bind(mod .. " + SHIFT + SEMICOLON", hl.dsp.exec_cmd("manage_airpods"))
-- CopyQ
-- bind = --release $mod, I,        exec, GSK_RENDERER=ngl cursor-clip
hl.bind(mod .. " + SHIFT + P", hl.dsp.exec_cmd("clipcycle.sh prev"))
hl.bind(mod .. " + SHIFT + N", hl.dsp.exec_cmd("clipcycle.sh next"))
hl.bind(mod .. " + SHIFT + C", hl.dsp.exec_cmd("clipcycle.sh show"))
hl.bind(mod .. " + SHIFT + V", hl.dsp.exec_cmd("clipcycle.sh pasti"))
-- Wi-Fi/VPN menu
hl.bind(mod .. " + SHIFT + M", hl.dsp.exec_cmd("nmcli dev wifi rescan; sleep 3; networkmanager_dmenu"))
-- Browser
hl.bind(mod .. " + G", hl.dsp.exec_cmd(brave_flags), { release = true })
-- Rofi / menus
hl.bind(mod .. " + O", hl.dsp.exec_cmd("rofi -show window"))
hl.bind(mod .. " + M", hl.dsp.exec_cmd("rofi -show combi"), { release = true })
hl.bind(mod .. " + Z", hl.dsp.exec_cmd("morc_menu"))
-- Rofi pass lite
hl.bind(mod .. " + SHIFT + comma", hl.dsp.exec_cmd("/home/valera/.local/bin/rofi-pass-lite"))
-- Additional apps
hl.bind(mod .. " + F2", hl.dsp.exec_cmd("palemoon"))
hl.bind(mod .. " + F3", hl.dsp.exec_cmd("pcmanfm"))
hl.bind(mod .. " + SHIFT + F3", hl.dsp.exec_cmd("pcmanfm_pkexec"))
hl.bind(mod .. " + F5", hl.dsp.exec_cmd(terminal .. " -e mocp"))
-- Screenshots
hl.bind("CTRL + SHIFT + 7", hl.dsp.exec_cmd("slurp | grim -g - - | swappy -f -"))
hl.bind("CTRL + SHIFT + 6", hl.dsp.exec_cmd("setxkbmap us && flameshot gui"))
-- Focus movement
hl.bind(mod .. " + H", hl.dsp.focus({ direction = "l" }))
hl.bind(mod .. " + L", hl.dsp.focus({ direction = "r" }))
hl.bind(mod .. " + K", hl.dsp.focus({ direction = "u" }))
hl.bind(mod .. " + J", hl.dsp.focus({ direction = "d" }))
-- Переключение на следующий/предыдущий workspace
hl.bind(mod .. " + N", hl.dsp.focus({ workspace = "r+1" }))
hl.bind(mod .. " + RIGHT", hl.dsp.focus({ workspace = "r+1" }), { release = true })
hl.bind(mod .. " + P", hl.dsp.focus({ workspace = "r-1" }))
hl.bind(mod .. " + LEFT", hl.dsp.focus({ workspace = "r-1" }), { release = true })
hl.bind(mod .. " + B", hl.dsp.focus({ workspace = "prev" }))
-- Move window
hl.bind(mod .. " + SHIFT + H", hl.dsp.window.move({ direction = "l" }))
hl.bind(mod .. " + SHIFT + J", hl.dsp.window.move({ direction = "d" }))
hl.bind(mod .. " + SHIFT + K", hl.dsp.window.move({ direction = "u" }))
hl.bind(mod .. " + SHIFT + L", hl.dsp.window.move({ direction = "r" }))
-- Workspace switch
hl.bind(mod .. " + 1", hl.dsp.focus({ workspace = "1" }))
hl.bind(mod .. " + 2", hl.dsp.focus({ workspace = "2" }))
hl.bind(mod .. " + 3", hl.dsp.focus({ workspace = "3" }))
hl.bind(mod .. " + 4", hl.dsp.focus({ workspace = "4" }))
hl.bind(mod .. " + 5", hl.dsp.focus({ workspace = "5" }))
hl.bind(mod .. " + 6", hl.dsp.focus({ workspace = "6" }))
hl.bind(mod .. " + 7", hl.dsp.focus({ workspace = "7" }))
hl.bind(mod .. " + 8", hl.dsp.focus({ workspace = "8" }))
hl.bind(mod .. " + 9", hl.dsp.focus({ workspace = "9" }))
hl.bind(mod .. " + 0", hl.dsp.focus({ workspace = "10" }))
-- Move window to workspace
hl.bind(mod .. " + SHIFT + 1", hl.dsp.window.move({ workspace = "1" }))
hl.bind(mod .. " + SHIFT + 2", hl.dsp.window.move({ workspace = "2" }))
hl.bind(mod .. " + SHIFT + 3", hl.dsp.window.move({ workspace = "3" }))
hl.bind(mod .. " + SHIFT + 4", hl.dsp.window.move({ workspace = "4" }))
hl.bind(mod .. " + SHIFT + 5", hl.dsp.window.move({ workspace = "5" }))
hl.bind(mod .. " + SHIFT + 6", hl.dsp.window.move({ workspace = "6" }))
hl.bind(mod .. " + SHIFT + 7", hl.dsp.window.move({ workspace = "7" }))
hl.bind(mod .. " + SHIFT + 8", hl.dsp.window.move({ workspace = "8" }))
hl.bind(mod .. " + SHIFT + 9", hl.dsp.window.move({ workspace = "9" }))
hl.bind(mod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = "10" }))
-- Fullscreen, floating, gaps
hl.bind(mod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mod .. " + SHIFT + SPACE", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + SHIFT + G", hl.dsp.exec_cmd("gaps outer all plus 5"))
hl.bind(mod .. " + CTRL + G", hl.dsp.exec_cmd("gaps inner all minus 5"))
hl.bind(mod .. " + Q", hl.dsp.exec_cmd("cursor-clip"))
-- Tiling split for dwindle
-- bind = $mod, P,                      pseudo
hl.bind(mod .. " + V", hl.dsp.layout("togglesplit"))
-- Switch layout script
hl.bind(mod .. " + U", hl.dsp.exec_cmd("switch_layout.sh -s"))
-- == Scratchpad for Telegram ==
-- windowrulev2 = workspace:special:telegram, class:(brave), initialTitle:(Telegram Web - Google Chrome)
hl.workspace_rule({
    workspace = "special:telegram",
    on_created_empty = '[float;size 800 600] '
        .. brave_flags
        .. ' --new-window "https://web.telegram.org/k/"',
    persistent = false,
})
hl.bind(mod .. " + T", hl.dsp.workspace.toggle_special("telegram"))
hl.workspace_rule({
    workspace = "special:terms",
    persistent = false,
})
hl.window_rule({
    match = { class = "^(term1)$", },
    workspace = "special:terms",
})
hl.window_rule({
    match = { class = "^(term2)$", },
    workspace = "special:terms",
})
hl.window_rule({
    match = { class = "^(term3)$", },
    workspace = "special:terms",
})
hl.window_rule({
    match = { class = "^(term4)$", },
    workspace = "special:terms",
})
hl.bind(mod .. " + Y", hl.dsp.workspace.toggle_special("terms"))
-- # == Floating rules ==
-- windowrule = float,title:^(alsamixer)$
-- windowrule = float,class:^(Galculator)$
-- windowrule = float,class:^(GParted)$
-- windowrule = float,title:^(File Transfer.*)$
-- windowrule = float,class:^(Pavucontrol)$
-- windowrule = float,class:^(Simple-scan)$
-- windowrule = float,class:^(qt5ct)$
-- windowrule = float,class:^(Nitrogen)$
-- windowrule = float,class:^(Skype)$
-- windowrule = float, class:^(com.github.hluk.copyq)$
-- monitor=,preferred,auto,1

hl.config({
    xwayland = {
        enabled = true,
        use_nearest_neighbor = false,
    },
})
hl.window_rule({
    name = "copyq",
    match = { class = "^(com.github.hluk.copyq)$" },
    float = true,
    pin = true,
    center = true,
    size = "900 600",
})
-- showmethekey — оверлей поверх окон, не в тайле
hl.window_rule({
    name = "showmethekey-overlay",
    match = {
        class = "^(one.alynx.showmethekey)$",
        title = "^(Floating Window - Show Me The Key)$",
    },
    float = true,
    pin = true,
    no_focus = true,
    border_size = 0,
    rounding = 0,
    size = "(monitor_w*0.9) 200",
    move = "(monitor_w*0.05) (monitor_h*0.82)",
})
hl.window_rule({
    name = "showmethekey-main",
    match = {
        class = "^(one.alynx.showmethekey)$",
        title = "^(Show Me The Key)$",
    },
    float = true,
    center = true,
})
hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_SIZE", "28")
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("HYPRCURSOR_SIZE", "28")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpm reload -n")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
    hl.exec_cmd("manjaro-hello")
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("xset dpms 600 600 600")
    hl.exec_cmd("pamac-tray")
    hl.exec_cmd("kanshi -c ~/.config/kanshi/config")
    hl.exec_cmd("~/.azotebg")
    hl.exec_cmd("bluetoothctl power on")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_RUNTIME_DIR XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE GNOME_KEYRING_CONTROL DBUS_SESSION_BUS_ADDRESS")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_RUNTIME_DIR XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE")
    hl.exec_cmd("~/.config/hypr/scripts/waybar-reload.sh")
    hl.exec_cmd("kdeconnectd")
    hl.exec_cmd(brave_flags)
    hl.exec_cmd("systemctl --user start hyprland-session.target")
    hl.exec_cmd("cursor-clip --daemon")
    hl.exec_cmd("clipse --listen")
    hl.exec_cmd("battery_alert.sh")
    hl.exec_cmd("kitty --class term1")
    hl.exec_cmd("kitty --class term2")
    hl.exec_cmd("kitty --class term3")
    hl.exec_cmd("kitty --class term4")
end)
