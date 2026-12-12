#!/usr/bin/env zsh

set -euo pipefail

script_dir="${${(%):-%N}:A:h}"

source "${script_dir}/utils.sh"

#######################################
# Install or update tex-fmt in ~/.local/bin via Cargo on Linux.
# Globals:
#   HOME
# Arguments:
#   Directory containing the common installer scripts.
# Outputs:
#   Writes installer progress, prompts, and Cargo output to stdout and stderr.
# Returns:
#   0 if tex-fmt is installed, updated, or skipped; non-zero on build failure.
#######################################
function __install_or_update_tex_fmt() {
    local install_dir="${1}"
    local install_prefix="${HOME}/.local"

    if [[ -x "${install_prefix}/bin/tex-fmt" ]]; then
        echo 'You have already installed tex-fmt.'
        if __confirm 'Update tex-fmt? [y/N]: '; then
            source "${install_dir}/rust.sh"
            cargo install --root "${install_prefix}" --locked tex-fmt </dev/null
        fi
        return 0
    fi

    if command -v tex-fmt >/dev/null 2>&1; then
        echo 'You have already installed tex-fmt.'
        return 0
    fi

    if __confirm 'Install tex-fmt via cargo? [y/N]: '; then
        source "${install_dir}/rust.sh"
        cargo install --root "${install_prefix}" --locked tex-fmt </dev/null
    fi
}

if [[ "$(uname -s)" == 'Linux' ]]; then
    __install_or_update_tex_fmt "${script_dir}"
    echo
fi

common_latexmkrc="${script_dir}/../latex/.latexmkrc"

__install_repo_path "${common_latexmkrc}" "${HOME}/.latexmkrc" '.latexmkrc' link

unset -f __install_or_update_tex_fmt
unset -v script_dir
unset -v common_latexmkrc

echo 'Finished LaTeX configuration!'
echo ''
