#!/usr/bin/env bash

set -e

THIS_DIR=$(dirname $(readlink -f $0))
KERNEL_DIR=$(readlink -f ${THIS_DIR}/../kernel)

[ -f ${KERNEL_DIR}/Kbuild ] || {
  echo "[ERROR] Not Found kernel dir, please run \`scripts/get_wsl2_kernel.sh\`."
  exit 1
}

cd ${KERNEL_DIR}

# Copy the current kernel config
zcat /proc/config.gz > .config

make defconfig

./scripts/config --enable CONFIG_RUST
./scripts/config --enable CONFIG_RUST_KERNEL_DOCTESTS

make olddefconfig
