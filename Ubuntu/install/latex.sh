#!/usr/bin/env zsh

set -euo pipefail

script_dir="${${(%):-%N}:A:h}"
common_install_dir="${script_dir}/../../common/install"
common_install_dir="${common_install_dir:A}"

source "${script_dir}/utils.sh"

__install_package texlive-full

source "${common_install_dir}/latex.sh"
