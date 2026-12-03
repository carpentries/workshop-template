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

    $SUDO apt install -y xz-utils

    echo "Installing Firefox ESR..."
    if [ ! -d "firefox" ]; then
        wget -O firefox-esr.tar.xz "https://download.mozilla.org/?product=firefox-esr-latest-ssl&os=linux64-aarch64&lang=en-GB"
        tar Jxf firefox-esr.tar.xz
        rm firefox-esr.tar.xz
    fi

    echo "Installing OpenJDK..."
    if [ ! -d "openjre" ]; then
        mkdir openjre
    fi
    wget -q -nc https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.13.1%2B2/OpenJDK21U-jre_aarch64_linux_hotspot_21.0.13.1_2.tar.gz
    if [ ! -f "OpenJDK21U-jre_aarch64_linux_hotspot_21.0.13.1_2.tar.gz" ]; then
        echo "Failed to download OpenJDK."
        exit 1
    fi
    tar zxf OpenJDK21U-jre_aarch64_linux_hotspot_21.0.13.1_2.tar.gz --strip-components=1 -C openjre
    rm OpenJDK21U-jre_aarch64_linux_hotspot_21.0.13.1_2.tar.gz

    # set JAVA_HOME environment variable
    export JAVA_HOME="/home/user/openjre"
    export PATH="$JAVA_HOME/bin:$PATH"

    # verify Java installation
    if ! java -version >/dev/null 2>&1; then
        echo "Java installation failed or java not available."
        exit 1
    fi

    echo "Installing OpenRefine..."
    if [ ! -d "openrefine" ]; then
        mkdir openrefine
    fi
    wget -q -nc https://github.com/OpenRefine/OpenRefine/releases/download/3.10.0/openrefine-linux-3.10.0.tar.gz
    if [ ! -f "openrefine-linux-3.10.0.tar.gz" ]; then
        echo "Failed to download OpenRefine."
        exit 1
    fi
    tar zxf openrefine-linux-3.10.0.tar.gz --strip-components=1 -C openrefine
    rm openrefine-linux-3.10.0.tar.gz

    # verify OpenRefine installation
    if [ ! -f "openrefine/refine" ]; then
        echo "OpenRefine installation failed."
        exit 1
    fi

    echo "OpenRefine is installed and ready to use!"
    echo "To launch it, type:"
    echo
    echo "cd openrefine"
    echo "./refine"
}

main
