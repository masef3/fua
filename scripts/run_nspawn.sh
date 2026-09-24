#!/usr/bin/bash

spawn_cont() {
    if [[ ! -d "/.snapshots/sandbox" ]]; then
        return 1
    else
        sudo systemd-nspawn -q -D /.snapshots/sandbox
    fi
}

if ! spawn_cont; then
    exit 1
fi

exit 0
