#!/usr/bin/bash


if ! ./check.sh; then
    exit 1
fi

OUT_FILENAME="$PWD/../packages_to_update.txt"
touch "$OUT_FILENAME"

generate() {       
    ./parser.sh | awk '{print $2}' | sed 's/\x1b\[[0-9;]*m//g' | sed '/^$/d'> "$OUT_FILENAME"
}

generate
