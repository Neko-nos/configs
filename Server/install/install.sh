#!/usr/bin/env bash

set -euo pipefail

script_dir="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"
repo_root="$(readlink -f "${script_dir}/../..")"
common_install_dir="${repo_root}/common/install"

# shellcheck source=/dev/null
source "${script_dir}/utils.sh"

server_shell="zsh"
if __is_slurm_server; then
    server_shell="bash"
    if command -v zsh >/dev/null 2>&1 &&
        __confirm "Slurm detected. Do you want to use zsh instead of bash? [y/N]: "; then
        server_shell="zsh"
    fi
fi
printf "Selected %s for this server.\n" "${server_shell}"

bash "${script_dir}/spack.sh"
bash "${script_dir}/commands.sh" "${server_shell}"
bash "${script_dir}/${server_shell}.sh"
zsh "${common_install_dir}/mux.sh"
zsh "${common_install_dir}/ssh_agent.sh"

if __confirm "Do you also want to set up git configurations? [y/N]: "; then
    zsh "${common_install_dir}/git.sh"
fi

if __confirm "Do you also want to set up GitHub SSH authentication? [y/N]: "; then
    zsh "${common_install_dir}/github_ssh.sh"
fi

if __confirm "Do you also want to set up nano configurations? [y/N]: "; then
    zsh "${common_install_dir}/nano.sh"
fi

if __confirm "Do you also want to set up Codex CLI and configurations? [y/N]: "; then
    bash "${script_dir}/codex.sh"
fi

if __confirm "Do you also want to set up Antigravity CLI and configurations? [y/N]: "; then
    zsh "${common_install_dir}/antigravity.sh"
fi

if __confirm "Do you also want to set up LaTeX tools and configurations? [y/N]: "; then
    bash "${script_dir}/latex.sh"
fi

echo "Finished server configuration!"
