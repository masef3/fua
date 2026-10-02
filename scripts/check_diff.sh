#!/usr/bin/bash
source "diff_prep.sh"

check_diff() {
    local diff
    local file1
    local file2
    file1="$HOME/.fua-reports/before_install.xml"
    file2="$HOME/.fua-reports/after_install.xml"
    
    diff=$(prep_diff "$file1" "$file2")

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


