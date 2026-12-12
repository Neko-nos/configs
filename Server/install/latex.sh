#!/usr/bin/env bash

set -euo pipefail

script_dir="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"

# shellcheck source=/dev/null
source "${script_dir}/utils.sh"

#######################################
# Install or update rootless TeX Live (scheme-full without docs/sources).
# Globals:
#   HOME
#   TMPDIR
# Arguments:
#   None
# Outputs:
#   Writes installer progress, prompts, and errors to stdout and stderr.
# Returns:
#   0 if TeX Live is installed, updated, or skipped; non-zero on failure.
#######################################
function install_texlive() {
    local texdir="${HOME}/.local/texlive"
    local tlmgr_bin="${texdir}/bin/${HOSTTYPE}-linux/tlmgr"

    if [[ -x "${tlmgr_bin}" ]]; then
        echo "You have already installed TeX Live."
        if __confirm "Update TeX Live? [y/N]: "; then
            "${tlmgr_bin}" update --self --all </dev/null
        fi
        return 0
    fi

    if command -v lualatex >/dev/null 2>&1 && command -v latexmk >/dev/null 2>&1; then
        echo "You have already installed TeX Live."
        return 0
    fi

    if ! command -v curl >/dev/null 2>&1 || ! perl -MPod::Usage -e 1 >/dev/null 2>&1; then
        echo "curl and full perl are required to install TeX Live."
        echo "Skipping TeX Live installation."
        return 0
    fi

    if ! __confirm "Install TeX Live (scheme-full without docs/sources)? [y/N]: "; then
        return 0
    fi

    local work_dir
    (
        work_dir="$(mktemp -d "${TMPDIR:-/tmp}/texlive-install.XXXXXX")"
        trap 'if [[ -d "${work_dir}" ]]; then command rm -r -- "${work_dir}"; fi' EXIT

        curl -fsSL "https://mirror.ctan.org/systems/texlive/tlnet/install-tl-unx.tar.gz" |
            tar -xz -C "${work_dir}"

        local -a installer_dirs=("${work_dir}"/install-tl-*/)
        TEXLIVE_INSTALL_ENV_NOCHECK=1 \
            TEXLIVE_INSTALL_NO_RESUME=1 \
            TEXLIVE_INSTALL_NO_WELCOME=1 \
            perl "${installer_dirs[0]}install-tl" \
            --no-interaction \
            --scheme=scheme-full \
            --texdir="${texdir}" \
            --no-doc-install \
            --no-src-install </dev/null
    )

    echo "Installed TeX Live to ${texdir}."
}

#######################################
# Install LaTeX tools and shared configurations without root privileges.
# Globals:
#   script_dir
# Arguments:
#   None
# Outputs:
#   Writes installation output to stdout and stderr.
#######################################
function main() {
    local repo_root
    repo_root="$(readlink -f "${script_dir}/../..")"

    install_texlive
    echo
    zsh "${repo_root}/common/install/latex.sh"
}

main
