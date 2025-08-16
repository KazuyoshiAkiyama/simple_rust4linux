#!/usr/bin/env bash

THIS_DIR=$(dirname $(readlink -f $0))
KERNEL_DIR=$(readlink -f ${THIS_DIR}/../kernel)

[ -f $HOME/.cargo/env ] || {
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
  source ~/.cargo/env
}

[ -d ${KERNEL_DIR}/scripts ] || {
  echo "[ERROR] Not Found kernel dir, please run \`scripts/get_wsl2_kernel.sh\`"
  exit 1
}

RUST_VERSION=$(${KERNEL_DIR}/scripts/min-tool-version.sh rustc)
BINDGEN_VERSION=$(${KERNEL_DIR}/scripts/min-tool-version.sh bindgen)

rustup install ${RUST_VERSION}
rustup override set ${RUST_VERSION}
rustup component add rust-src rustfmt clippy
cargo install --force --locked bindgen-cli@${BINDGEN_VERSION}
