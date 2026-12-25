#!/usr/bin/env bash
# Umbriel version of hypr/scripts/launchers/opentabletdriver.sh

connected=false

handle() {
    if [[ $1 == *"Artist 24 Pro"* ]]; then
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
handle "$(umbriel outputs --json | tr -d '\n')"

# Every outputs event is a full snapshot. They also fire on focus and workspace
# changes, so only act when the tablet comes or goes.
while read -r line; do handle "$line"; done < <(umbriel subscribe outputs)
