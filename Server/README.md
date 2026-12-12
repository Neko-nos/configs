# Rootless Server Setup

This setup is for Linux servers where you cannot get root privileges. It uses
Zsh on ordinary servers and defaults to Bash on Slurm-managed login or head
nodes.
Tools that are not provided by the server are installed without root access.
Spack manages command-line packages and their dependencies in isolated
environments under `~/spack/var/spack/environments/<architecture>/server`.
Separate environments prevent a shared home directory from exposing binaries
built against another server's CPU instruction set.

## Installation

Run [install.sh](./install/install.sh) to detect the server type, install and
configure the selected shell, and optionally set up Git, GitHub SSH, nano,
Codex CLI, Antigravity CLI, and LaTeX:

```bash
bash Server/install/install.sh
```

### Slurm Shell

Slurm login and head nodes use Bash by default. During installation on a Slurm
node, [install.sh](./install/install.sh) asks whether to use Zsh instead.

To switch an existing cluster's Slurm nodes to Zsh when Zsh is already set up
in your home directory:

```bash
mkdir -p ~/.config/server
echo zsh > ~/.config/server/slurm-shell
```

If Zsh has not been configured yet, run `bash Server/install/zsh.sh` on a Slurm
node instead. To switch back to Bash, write `bash` to
`~/.config/server/slurm-shell` (or remove the file) and open a new shell.

### Spack

The installer clones the latest Spack release when needed, detects compatible
host packages and compilers, then installs the targets declared in
[spack.yaml](./spack.yaml). A system C/C++ compiler and Spack's other
[prerequisites](https://spack.readthedocs.io/en/latest/installing_prerequisites.html)
must already be available because this setup does not have administrator access.

When spack files are newer than the last successful update, shell startup updates
the environment before activating it.
To check and apply changes immediately, run:

```bash
bash Server/update_spack.sh
```

## Shared Codex sessions

On servers sharing your home directory, `codex resume` and `codex fork` refresh
the session list from the shared session files before opening the usual picker.
This includes sessions created or continued on another server. SQLite databases
stay on each server's local disk.

Start a new shell after updating this setup. To load the change in an existing
shell, run `source ~/configs/Server/extra_functions.sh`.
The in-session `/resume` command does not run this refresh.

## Bash Features

[.bashrc](./bash/.bashrc) configures the interactive shell.

- Recreates as much of the [.zshrc](./.zshrc) option behavior as
  Bash can support directly.
- Shares command history across SSH sessions.
- `Ctrl-P` works like Zsh's recent-directory search and changes to the selected
  directory immediately. Bash keeps a separate recent-directory list and does
  not use the current command line as the initial search query.
- `Ctrl-R` works like Zsh's multiline history search and inserts the selection
  without running it.
