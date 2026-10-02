#!/usr/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WRAPPERP="$SCRIPT_DIR/run_wrapper.sh"
chmod +x "$WRAPPERP"

LINE="7 10 fua $WRAPPERP >> /var/log/fua.log 2>&1"
if ! grep -qF "$WRAPPERP" /etc/anacrontab; then
    echo "$LINE" | sudo tee -a /etc/anacrontab >/dev/null
fi



