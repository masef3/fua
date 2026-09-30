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
            --private-users=pick \
            --system-call-filter="@privileged @swap @clock @reboot" \
            --link-journal=no \
            --bind="$HOME/.fua-reports:/reports" \
            --bind="$PWD/test.sh:/test.sh" \
            -D /.snapshots/sandbox /usr/bin/bash << EOF
                source /test.sh
                if [ "$tst" == "before" ]; then
                    run_test "before"
                elif [ "$tst" == "after" ]; then
                    run_test "after"
                fi
EOF
                    
    fi
}

