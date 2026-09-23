#!/usr/bin/bash

check() { 
    if sh "$PWD"/./parser.sh | awk '{print $1}' | grep -qiE 'Critical|Important'; then
        return 1
    fi
    return 0
}

if ! check; then
    exit 1
fi 

exit 0

