# shellcheck shell=bash

export PATH="${HOME}/.local/bin:${PATH}"

# TeX Live
if [[ -d "${HOME}/.local/texlive/bin/${HOSTTYPE}-linux" ]]; then
    export PATH="${HOME}/.local/texlive/bin/${HOSTTYPE}-linux:${PATH}"
fi
export CODEX_HOME="$HOME/.codex"
# SQLite locking is unreliable on the shared home filesystem.
export CODEX_SQLITE_HOME="/var/tmp/${USER}/codex"

# Bash reads .bash_profile for login shells and .bashrc for interactive
# non-login shells. Source .bashrc here so SSH login shells get the same setup.
if [[ -f "${HOME}/.bashrc" ]]; then
    # shellcheck source=/dev/null
    source "${HOME}/.bashrc"
fi
