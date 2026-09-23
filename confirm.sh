#!/usr/bin/bash


confirm() {
    echo "Updating packages..."

    sudo dnf update
}

confirm
