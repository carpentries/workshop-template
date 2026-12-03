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
        wget -O -nc Miniforge3-Linux-aarch64.sh "https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-Linux-aarch64.sh"
        bash Miniforge3-Linux-aarch64.sh -b -p "/home/user/miniforge"
        rm Miniforge3-Linux-aarch64.sh
    fi

    # initialize Miniforge
    export PATH="/home/user/miniforge/bin:$PATH"
    if ! command -v conda >/dev/null 2>&1; then
        echo "Miniforge installation failed."
        exit 1
    fi

    # set JAVA_HOME environment variable
    export PATH="/home/user/miniforge/bin:$PATH"

    touch /home/user/.condarc

    CONDA_CONFIG="
repodata_threads: 1
fetch_threads: 1
remote_connect_timeout_secs: 30
remote_max_retries: 5
remote_read_timeout_secs: 300.0
"
    echo "$CONDA_CONFIG" > /home/user/.condarc

    conda init

    wget -O carpentries_environment.yml "https://raw.githubusercontent.com/carpentries/workshop-template/refs/heads/gh-pages/data/carpentries_environment.yml"
    conda --debug env create -f carpentries_environment.yml
}

main
