#!/usr/bin/env zsh

set -euo pipefail

script_dir="${${(%):-%N}:A:h}"

source "${script_dir}/utils.sh"

common_latexmkrc="${script_dir}/../latex/.latexmkrc"

__install_repo_path "${common_latexmkrc}" "${HOME}/.latexmkrc" '.latexmkrc' link

unset -v script_dir
unset -v common_latexmkrc

echo 'Finished LaTeX configuration!'
echo ''
