#!/usr/bin/bash

source "check_diff.sh"
source "gen.sh"
source "confirm.sh"
source "run_nspawn.sh"
source "check.sh"
source "parser.sh"
source "prep_for_test.sh"
source "snapshot.sh"
source "test.sh"
source "runner.sh"

internal_log="$HOME/.fua-reports/internal_log.txt"
mkdir -p "$(dirname "$internal_log")"

if [ ! -s "$internal_log" ]; then
    touch "$internal_log"
fi


# must end
log_and_run() {
    local descr=$1
    shift

    local out
    local status
    
    out=$("$@" 2>&1)
    status=$?
    
    if [ $status -ne 0 ]; then
        local timestamp
        timestamp=$(date "+[%Y-%m-%d %H:%M:%S]")
    
        {
            echo "$timestamp ERROR $descr"
            echo "$out"
            echo "-------------------------------------------"

        } >> "$internal_log" 

    fi
    return $status
}

ALLOW_CRITICAL=false
main() {
    log_and_run "Checking program dependencies" check_deps || return 1
    log_and_run "Recycling packages by severity" runner || return 1
    log_and_run "Generating chosen packages to update" generate || return 1
    if [[ "$ALLOW_CRITICAL" == false ]]; then
        log_and_run "Check for critical packages" check || return 1
    fi

    log_and_run "Preparing log directory for test output" check_for_logdir || return 1
    if ! log_and_run "Creating Snapshot" run_snap "create"; then
        log_and_run "Deleting snapshot after crash" run_snap "delete"
        return 1
    fi

    if ! log_and_run "Spawning container and running first test" spawn_cont "before"; then
        log_and_run "Deleting snapshot after crash" run_snap "delete"
        return 1
    fi

    if ! log_and_run "Updating packages" confirm; then
        log_and_run "Deleting snapshot after crash" run_snap "delete"
        return 1
    fi

    if ! log_and_run "Spawning container and running second test" spawn_cont "after"; then
        log_and_run "Deleting snapshot after crash" run_snap "delete"
        return 1
    fi

    log_and_run "Checking for differences" check_diff
    local ret="$?"
    log_and_run "Deleting snapshot" run_snap "delete"
    
    return $ret
}

while getopts ":ch" opt; do
    case "$opt" in
    c)
        ALLOW_CRITICAL=true
        ;;
    h)
        echo "FEDORA UPDATE ANALYZER"
        echo
        echo "USAGE:"
        echo "fua [options]"
        echo "OPTIONS: "
        echo "-c  Allow critical packages to be tested/installed"
        exit 0
        ;;
    *)
        echo "Flag not recognized"
        exit 1
        ;;
    esac
done

main
retv="$?"
echo "$retv"
if [ "$retv" -eq 0 ]; then
    confirm_local
fi
exit $?

