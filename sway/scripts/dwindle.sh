#!/usr/bin/env bash
# Approximates hyprland's dwindle layout: the next window splits the focused one
# along its longer side.

swaymsg -m -t subscribe '["window"]' \
    | jq --unbuffered -r 'select(.change | IN("new", "close", "focus", "move", "floating")) | .change' \
    | while read -r _; do
        split=$(swaymsg -t get_tree | jq -r '
            [.. | objects | select(.focused? == true and .type == "con" and .pid? and .fullscreen_mode == 0)]
            | first // empty
            | if .rect.width >= .rect.height then "splith" else "splitv" end')
        [[ -z $split ]] || swaymsg "$split" > /dev/null
    done
