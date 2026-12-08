#!/bin/sh
setxkbmap latam
pipewire &
pipewire-pulse &
wireplumber &
blueman-applet &
exec awesome
