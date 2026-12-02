#!/bin/bash

set -eu

IS_ROOT=
SUDO=
if [ "$(id -u)" = 0 ]; then
    IS_ROOT=1
    SUDO=""
elif type sudo >/dev/null; then
    IS_ROOT=1
    SUDO="sudo"
fi
if [ "$IS_ROOT" != "1" ]; then
    echo "This script needs to be run as root."
    exit 1
fi

main() {
    cd "/home/user"

    # install Miniforge
    if [ ! -d "miniforge" ]; then
        wget -O Miniforge3-Linux-aarch64.sh "https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-Linux-aarch64.sh"
        bash Miniforge3-Linux-aarch64.sh -b -p "/home/user/miniforge"
        rm Miniforge3-Linux-aarch64.sh
    fi

    # initialize Miniforge
    export PATH="/home/user/miniforge/bin:$PATH"
    if ! command -v conda >/dev/null 2>&1; then
        echo "Miniforge installation failed."
        exit 1
    fi

    ./miniforge/bin/conda init

    wget -O carpentries_environment.yml "https://raw.githubusercontent.com/carpentries/workshop-template/refs/heads/gh-pages/data/carpentries_environment.yml"
    conda env create -f carpentries_environment.yml
}

main
