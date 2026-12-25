#!/usr/bin/env bash
# Per-device mouse sensitivity. Sway matches devices by vendor:product:name, so
# this looks the ids up by name. Find names with `swaymsg -t get_inputs`

declare -A sensitivity=(
    ["Logitech USB Receiver"]=-0.3
    ["E-Signal USB Gaming Mouse"]=-0.8
)

apply() {
    while IFS=$'\t' read -r id name; do
        accel=${sensitivity[$name]}
        [[ -z $accel ]] || swaymsg "input \"$id\" pointer_accel $accel"
    done < <(swaymsg -t get_inputs | jq -r '.[] | select(.type == "pointer") | [.identifier, .name] | @tsv')
}

apply

# Again when a device is plugged in or the config is reloaded
swaymsg -m -t subscribe '["input", "workspace"]' \
    | jq --unbuffered -r 'select(.change == "added" or .change == "reload") | .change' \
    | while read -r _; do apply; done
