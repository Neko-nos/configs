#!/usr/bin/env zsh

set -euo pipefail

script_dir="${${(%):-%N}:A:h}"
common_install_dir="${script_dir}/../../common/install"
common_install_dir="${common_install_dir:A}"

source "${script_dir}/utils.sh"

if command -v brew >/dev/null 2>&1; then
    # Detect MacTeX installed outside Homebrew (e.g., official .pkg or the mactex cask)
    # to avoid prompting to install a conflicting TeX distribution.
    __install_formula mactex-no-gui '/Library/TeX/texbin'
    __install_formula tex-fmt
    echo 'Finished LaTeX tools installation!'
    echo ''
else
    echo 'Homebrew is required to install mactex-no-gui and tex-fmt on Mac.'
    echo 'Skipping LaTeX tools installation.'
    echo
fi

source "${common_install_dir}/latex.sh"
