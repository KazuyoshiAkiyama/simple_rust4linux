#!/usr/bin/env bash

THIS_DIR=$(dirname $(readlink -f $0))

KERNEL_DIR="${THIS_DIR}/../kernel"
CURRENT_KERNEL=$(uname -r)
echo "Current Kernel Version: $CURRENT_KERNEL"

WSL2_KERNEL_VERSION=$(echo $CURRENT_KERNEL | sed 's/-microsoft-standard-WSL2//' | sed 's/\([0-9]\+\.[0-9]\+\.[0-9]\+\).*/linux-msft-wsl-\1/')

if [ ! -d "${KERNEL_DIR}" ]; then
    git clone https://github.com/microsoft/WSL2-Linux-Kernel.git ${KERNEL_DIR}
fi

cd ${KERNEL_DIR}

WSL2_KERNEL_TAG=$(git tag | grep ${WSL2_KERNEL_VERSION} | sort -r | head -n1)

git checkout ${WSL2_KERNEL_TAG}
