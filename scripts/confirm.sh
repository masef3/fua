#!/usr/bin/bash


confirm() {
    local pckgs="$PWD/../packages_to_update.txt"
    if [ -s "$PWD/../packages_to_update.txt" ]; then

        local pkgs_update
        pkgs_update=$(paste -sd" " "$pckgs")
        sudo dnf update -y --installroot=/.snapshots/sandbox $pkgs_update
    else
        echo "No packages to update or file is not available" >&2
        return 1
    fi
}

