#!/usr/bin/env zsh

set -euo pipefail

docker_script_dir="${${(%):-%N}:A:h}"
repo_docker_dir="${docker_script_dir}/../docker"
repo_docker_dir="${repo_docker_dir:A}"
repo_colima_dir="${docker_script_dir}/../colima"
repo_colima_dir="${repo_colima_dir:A}"

source "${docker_script_dir}/utils.sh"

if command -v brew >/dev/null 2>&1; then
    __install_formula colima
    __install_formula docker
    __install_formula docker-buildx
    __install_formula docker-compose
    __install_formula docker-credential-helper
else
    echo 'Homebrew is required to install Colima and Docker on Mac.'
    echo 'Skipping Colima and Docker installation.'
    echo
fi

mkdir -p "${HOME}/.docker" "${HOME}/.colima/default" "${HOME}/.colima/_templates"
__install_repo_path "${repo_docker_dir}/config.json" "${HOME}/.docker/config.json" 'Docker config.json' link
__install_repo_path "${repo_colima_dir}/colima.yaml" "${HOME}/.colima/default/colima.yaml" 'Colima colima.yaml' link
__install_repo_path "${repo_colima_dir}/colima.yaml" "${HOME}/.colima/_templates/default.yaml" 'Colima default.yaml template' link

echo 'Start Colima with: colima start'
echo 'Test Docker with: docker run --rm hello-world'
echo 'Finished Colima and Docker configuration!'
echo

unset -v docker_script_dir repo_docker_dir repo_colima_dir
