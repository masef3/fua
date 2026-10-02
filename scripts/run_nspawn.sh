#!/usr/bin/bash
source "test.sh"

spawn_cont() {
    if [[ ! -d "/.snapshots/sandbox" ]]; then
        return 1
    else
        local tst
        tst="$1"
        sudo systemd-nspawn -q  \
            --read-only \
            --drop-capability=CAP_SYS_RAWIO,CAP_MKNOD \
            --tmpfs=/tmp \
            --tmpfs=/var/tmp \
            --link-journal=no \
            --bind="$HOME/.fua-reports:/reports" \
            --bind-ro="$PWD/test.sh:/test.sh" \
            -D /.snapshots/sandbox \
            /usr/bin/bash -c "source /test.sh && run_test $tst"
                    
    fi
}

