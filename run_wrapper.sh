#!/usr/bin/bash
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR" || exit 1

MAIN="$SCRIPT_DIR/scripts/main.sh"
cd "$SCRIPT_DIR/scripts" || exit 1
"$MAIN" "$@"
