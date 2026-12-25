#!/usr/bin/env bash
# Sway version of hypr/scripts/launchers/opentabletdriver.sh

connected=false

check() {
    if swaymsg -t get_outputs | grep -q "Artist 24 Pro"; then
        if ! $connected && ! pgrep -f OpenTabletDriver.Daemon > /dev/null; then
            otd-daemon >> /dev/null 2>&1 & disown
        fi
        connected=true
    elif $connected; then
        pkill -f OpenTabletDriver.Daemon
        connected=false
    fi
}

# Check if the tablet is already connected
check

# Output events don't say what changed, so only act when the tablet comes or goes
while read -r _; do check; done < <(swaymsg -m -t subscribe '["output"]')
