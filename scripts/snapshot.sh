#!/usr/bin/bash


create_snapshot() {
    sudo mkdir -p /.snapshots && sudo btrfs subvolume snapshot / /.snapshots/sandbox
    sudo mkdir -p /.snapshots/sandbox/reports
    sudo touch /.snapshots/sandbox/test.sh
}

delete_snapshot() {
    if [[ ! -d "/.snapshots/sandbox" ]]; then
        echo "No snapshot currently running"
        return 1
    fi
    sudo btrfs subvolume delete /.snapshots/sandbox
}


get_help() {
    echo "Create or delete snapshot of the file system"
    echo
    echo "Syntax:   ./snapshot [Options]"
    echo
    echo "Options:"
    echo "-c         create snapshot"
    echo "-d         delete snapshot"
    echo "-h         help"
}

run_snap() {
    arg="$1"
    if [[ "$arg" == "create" ]]; then
        create_snapshot
    elif [[ "$arg" == "delete" ]]; then
        delete_snapshot
    fi
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    while getopts ":cdh" option; do 
        case $option in
            c) # create
                if create_snapshot; then
                    exit 0
                else
                    echo "Something went wrong while creating snapshot"
                fi
                ;;

            d) # delete
                if delete_snapshot; then 
                    exit 0
                else exit 1
                fi
                ;;
            h) # help
                get_help
                exit 0
                ;;
            ?) # invalid option
                echo "Invalid option"
                get_help
                exit 0
                ;;
        esac      
    done

    echo "Invalid option"
    get_help
    exit 0
fi

