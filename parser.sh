#!/usr/bin/bash

DIR1=""$HOME"/fua/fua/.dnfout/critical.txt" 
DIR2=""$HOME"/fua/fua/.dnfout/important.txt" 
DIR3=""$HOME"/fua/fua/.dnfout/moderate.txt" 
DIR4=""$HOME"/fua/fua/.dnfout/low.txt" 
DIR5=""$HOME"/fua/fua/.dnfout/none.txt"

RED=$'\033[0;31m'
PURPLE=$'\033[0;35m'
ORANGE=$'\033[0;33m'
YELLOW=$'\033[1;33m'
NC=$'\033[0m'

parse() {
    cat "$DIR1" "$DIR2" "$DIR3" "$DIR4" "$DIR5"   | while read -r _ _ severity package _; do
        local color
        case "$severity" in
            "Critical")
                color="$PURPLE" ;;
            "Important")
                color="$RED" ;;
            "Moderate")
                color="$ORANGE" ;;
            "Low")
                color="$YELLOW" ;;
            *)
                color="$NC" ;;
        esac
        echo "${color}${severity} ${package}${NC}"
    done
}

parse

