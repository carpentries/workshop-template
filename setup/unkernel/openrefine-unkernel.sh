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
    echo "Installing OpenJDK..."
    mkdir openjre
    wget -q -nc https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.13.1%2B2/OpenJDK21U-jre_aarch64_linux_hotspot_21.0.13.1_2.tar.gz
    if [ ! -f "OpenJDK21U-jre_aarch64_linux_hotspot_21.0.13.1_2.tar.gz" ]; then
        echo "Failed to download OpenJDK."
        exit 1
    fi
    tar zxvf -C openjre OpenJDK21U-jre_aarch64_linux_hotspot_21.0.13.1_2.tar.gz --strip-components=1

    # set JAVA_HOME environment variable
    export JAVA_HOME="$(pwd)/openjre"
    export PATH="$JAVA_HOME/bin:$PATH"

    rm OpenJDK21U-jre_aarch64_linux_hotspot_21.0.13.1_2.tar.gz

    # verify Java installation
    if ! java -version >/dev/null 2>&1; then
        echo "Java installation failed or java not available."
        exit 1
    fi

    echo "Installing OpenRefine..."
    mkdir openrefine
    wget -q -nc https://github.com/OpenRefine/OpenRefine/releases/download/3.10.0/openrefine-linux-3.10.0.tar.gz

    if [ ! -f "openrefine-linux-3.10.0.tar.gz" ]; then
        echo "Failed to download OpenRefine."
        exit 1
    fi
    tar zxvf -C openrefine openrefine-linux-3.10.0.tar.gz --strip-components=1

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
