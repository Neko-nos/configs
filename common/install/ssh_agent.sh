#!/usr/bin/env zsh

set -euo pipefail

script_dir="${${(%):-%N}:A:h}"

source "${script_dir}/utils.sh"

if [[ "$(uname -s)" == 'Linux' ]]; then
    user_bin_dir="${HOME}/.local/bin"
    ssh_config_path="${HOME}/.ssh/config"
    stable_sock='/run/user/%i/ssh-agent-current'

    mkdir -p "${user_bin_dir}"
    __install_repo_path \
        "${script_dir}/../bin/update-ssh-agent" \
        "${user_bin_dir}/update-ssh-agent" \
        'update-ssh-agent' \
        link

    mkdir -p "${ssh_config_path:h}"
    chmod 700 "${ssh_config_path:h}"
    if [[ -f "${ssh_config_path}" ]] && grep -Fq "IdentityAgent ${stable_sock}" "${ssh_config_path}"; then
        echo "SSH config already configures IdentityAgent ${stable_sock}."
    else
        cat <<'EOF' >>"${ssh_config_path}"

# Fall back to the refreshed agent symlink when a long-lived process or daemon keeps a stale SSH_AUTH_SOCK.
Match exec "test -S /run/user/%i/ssh-agent-current && ! timeout 2 ssh-add -l >/dev/null 2>&1"
    IdentityAgent /run/user/%i/ssh-agent-current
EOF
        chmod 600 "${ssh_config_path}"
        echo "Added SSH agent fallback configuration to ${ssh_config_path}."
    fi

    unset -v user_bin_dir ssh_config_path stable_sock
    echo 'Finished SSH agent configuration!'
else
    echo 'Skipping Linux SSH agent configuration on non-Linux systems.'
fi

unset -v script_dir
