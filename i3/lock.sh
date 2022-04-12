#!/bin/sh
set -e
xset s off dpms 0 300 0
gnome-screensaver-command -l

i3-keyboard-layout set us
betterlockscreen -l
xset s off -dpms
