#!/usr/bin/bash
source "gen.sh"


check() { 
    local GEN_OUT
    GEN_OUT=$(./parser.sh | sed 's/\x1b\[[0-9;]*m//g' | sed '/^$/d')
    if echo "$GEN_OUT" | awk '{print $1}' | grep -qiE 'Critical'; then
        return 1
    fi
    return 0
}

