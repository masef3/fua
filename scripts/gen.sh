#!/usr/bin/bash



OUT_FILENAME="$PWD/../packages_to_update.txt"
if [ ! -s "$OUT_FILENAME" ]; then
    touch "$OUT_FILENAME"
fi


generate() {
    local GEN_OUT
    GEN_OUT=$(./parser.sh | sed 's/\x1b\[[0-9;]*m//g' | sed '/^$/d')
    echo "$GEN_OUT" | awk '{print $2}' > "$OUT_FILENAME"
    if [[ $(wc -l < "$OUT_FILENAME") -eq 1 ]]; then
        return 1
    fi
    return 0
}

