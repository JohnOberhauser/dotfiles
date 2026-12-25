#!/usr/bin/env bash
# Hyprland's r+1 / r-1: go to the next or previous workspace number, including
# empty ones, skipping any that are on another monitor. Sway's own next/prev only
# cycles through workspaces that already exist.
#
# Usage: workspace.sh focus|move next|prev [--throttle]

# Ignore calls within 200ms of the last one, for the scroll wheel
if [[ $3 == --throttle ]]; then
    exec 9> "$XDG_RUNTIME_DIR/sway-workspace.lock"
    flock -n 9 || exit 0
fi

target=$(swaymsg -t get_workspaces | jq -r --arg dir "$2" '
    (.[] | select(.focused)) as $cur
    | [.[] | select(.output != $cur.output) | .num] as $taken
    | if $dir == "next"
      then [range($cur.num + 1; $cur.num + length + 2)] - $taken | first
      else [range(1; $cur.num)] - $taken | last
      end // empty')

if [[ -n $target ]]; then
    if [[ $1 == move ]]; then
        swaymsg "move container to workspace number $target, workspace number $target"
    else
        swaymsg "workspace number $target"
    fi
fi

[[ $3 != --throttle ]] || sleep 0.2
