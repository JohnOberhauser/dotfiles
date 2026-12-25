#!/usr/bin/env bash
# Hyprland's togglesplit. dwindle.sh wraps windows in their own container, so
# toggle the closest split that has more than one window in it.

con=$(swaymsg -t get_tree | jq -r '
    . as $root
    | first(paths(objects | select(.focused? == true and .type? == "con"))) as $path
    | first(
        range($path | length; 1; -2) as $i
        | select($path[$i - 2] == "nodes")
        | select($root | getpath($path[:$i - 1]) | length > 1)
        | $root | getpath($path[:$i]).id
    )')

[[ -z $con ]] || swaymsg "[con_id=$con] layout toggle split"
