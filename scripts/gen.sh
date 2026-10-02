#!/usr/bin/bash

source "parser.sh"

OUT_FILENAME="$PWD/../packages_to_update.txt"
if [ ! -s "$OUT_FILENAME" ]; then
    touch "$OUT_FILENAME"
fi


generate() {
    local GEN_OUT
    GEN_OUT=$(parse | sed 's/\x1b\[[0-9;]*m//g' | sed '/^$/d')
    echo "$GEN_OUT" | awk '{print $2}' | sed -E 's/-[^-]+-[^-]+$//' | sort -u > "$OUT_FILENAME"
    if [ ! -s "$OUT_FILENAME" ]; then
        return 1
    fi
    return 0
}


