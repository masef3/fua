#!/usr/bin/bash

check_diff() {
    local diff
    diff=$(oscap xccdf diff "$HOME/.fua-reports/before_install.xml" "$HOME/.fua-reports/after_install.xml")

    if [ ! -z "$diff" ]; then
        if ! touch "$HOME/.fua-reports/log.txt"; then
            echo "There was diff after installation but cannot create logfile" >&2
            return 1
        fi

        local timestamp
        timestamp=$(date "+[%Y-%m-%d %H:%M:%S]")
        echo "$timestamp" >> "$HOME/.fua-reports/log.txt"
        echo "$diff" >> "$HOME/.fua-reports/log.txt"
        return 1
    fi

    return 0
}

