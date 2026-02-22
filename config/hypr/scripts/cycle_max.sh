#!/bin/bash
current_addr=$(hyprctl activewindow -j | grep '"address":' | head -n 1 | awk -F'"' '{print $4}')
is_max=$(hyprctl activewindow -j | grep -E '"fullscreen(Mode)?": (true|1|2)')
hyprctl dispatch cyclenext "$1"
new_addr=$(hyprctl activewindow -j | grep '"address":' | head -n 1 | awk -F'"' '{print $4}')
if [[ "$current_addr" != "$new_addr" ]] && [[ -n "$is_max" ]]; then
  hyprctl dispatch fullscreen 1
fi
