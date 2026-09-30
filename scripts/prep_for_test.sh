#!/usr/bin/bash

LOGDIR="$HOME/.fua-reports"

check_for_logdir() {
    if ! mkdir -p "$LOGDIR"; then
        return 1
    fi
    return 0
}









