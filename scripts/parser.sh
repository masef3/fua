#!/usr/bin/bash

DIR1="$PWD/../.dnfout/critical.txt" 
DIR2="$PWD/../.dnfout/important.txt" 
DIR3="$PWD/../.dnfout/moderate.txt" 
DIR4="$PWD/../.dnfout/low.txt" 
DIR5="$PWD/../.dnfout/none.txt"

RED=$'\033[0;31m'
ORANGE=$'\033[0;35m'
YELLOW=$'\033[1;33m'
NC=$'\033[0m'

parse() {
    cat "$DIR1" "$DIR2" "$DIR3" "$DIR4" "$DIR5"   | while read -r _ _ severity package _; do
        local color
        case "$severity" in
            "Critical")
                color="$RED" ;;
            "Important")
                color="$ORANGE" ;;
            "Moderate")
                color="$YELLOW" ;;
            "Low")
                color="$YELLOW" ;;
            *)
                color="$NC" ;;
        esac
        echo "${color}${severity} ${package}${NC}" >/dev/null 2>&1
    done
}

parse

