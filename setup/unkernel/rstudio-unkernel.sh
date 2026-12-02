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
    set -x

    # install dependencies
    $SUDO apt install -y \
    r-base \
    libatk-bridge2.0-0t64 \
    libatk1.0-0t64 \
    libssl-dev \
    libacl1 \
    libclang-dev \
    libsqlite3-0 \
    libxkbcommon-x11-0 \
    libc6 \
    libnss3 \
    libnspr4 \
    libxcb-xkb1 \
    libcups2t64 \
    libgtk-3-0t64 \
    libgbm1 \
    libasound2t64

    # if rstudio is not installed, install it
    if ! command -v rstudio >/dev/null 2>&1; then
        echo "RStudio is not installed. Installing..."
        curl -sO https://dl.dailies.rstudio.com/electron/jammy/arm64/rstudio-2026.12.0-daily-254-arm64.deb
        $SUDO dpkg -i rstudio-2026.12.0-daily-254-arm64.deb

        # if successful, remove the downloaded .deb file
        if [ $? -eq 0 ]; then
            rm -f rstudio-2026.12.0-daily-254-arm64.deb
        fi
    fi

    # clean up apt cache
    $SUDO apt clean all
    $SUDO apt-get purge -y
    $SUDO rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

    echo "RStudio is installed and ready to use!"
    echo "To launch it, type:"
    echo
    echo "rstudio"

    set +x
}

main
