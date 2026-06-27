set -g fish_key_bindings fish_vi_key_bindings

set -gx LESS -R
set -gx PAGER less
set -gx LESSHISTFILE -
set -gx KITTY_SHELL_INTEGRATION enabled


set -gx SDL_VIDEODRIVER wayland
set -gx _JAVA_AWT_WM_NONREPARENTING 1
set -gx QT_QPA_PLATFORM wayland


# wayland
#set -gx ACCESSIBILITY_ENABLED 1
#set -gx GTK_MODULES gail:atk-bridge
#set -gx OOO_FORCE_DESKTOP gnome
#set -gx GNOME_ACCESSIBILITY 1
#set -gx QT_ACCESSIBILITY 1
#set -gx QT_LINUX_ACCESSIBILITY_ALWAYS_ON 1

