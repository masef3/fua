#!/usr/bin/bash


confirm() {
    local pckgs="$PWD/../packages_to_update.txt"
    local ret
    if [ -s "$PWD/../packages_to_update.txt" ]; then

        local pkgs_update
        pkgs_update=$(paste -sd" " "$pckgs")
        sudo dnf update -y --installroot=/.snapshots/sandbox $pkgs_update
        ret="$?"
    else
        echo "No packages to update or file is not available" >&2
        return 1
    fi

    return "$ret"
}


confirm_local() {
    local ret
    sudo dnf update -y
    ret="$?"

    return "$ret"
}

