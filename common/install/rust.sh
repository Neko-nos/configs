#!/usr/bin/env zsh

set -euo pipefail

#######################################
# Install rustup with a minimal Rust toolchain when it is missing.
# Globals:
#   HOME
#   PATH
# Arguments:
#   None
# Outputs:
#   Writes rustup installer output to stdout and stderr.
# Returns:
#   0 if rustup is available after installation, non-zero otherwise.
#######################################
function install_rustup() {
    if [[ -d "${HOME}/.cargo/bin" && ":${PATH}:" != *":${HOME}/.cargo/bin:"* ]]; then
        export PATH="${HOME}/.cargo/bin:${PATH}"
    fi

    if command -v rustup >/dev/null 2>&1; then
        echo 'You have already installed rustup.'
        return 0
    fi

    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
    export PATH="${HOME}/.cargo/bin:${PATH}"
    command -v rustup >/dev/null 2>&1
}

install_rustup

echo 'Finished Rust configuration!'
echo ''
