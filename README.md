# macOS Dotfiles & system configuration

This repository follows the [GNU Stow](https://www.gnu.org/software/stow/) convention: everything under `home/` mirrors the home directory and is symlinked into `~`.

- `home/.Brewfile` → `~/.Brewfile`
- `home/.gitconfig` → `~/.gitconfig`
- `home/.ssh/config` → `~/.ssh/config`
- `home/.zshrc` → `~/.zshrc`

## Setup

Two options:

**Without stow:** run `./setup.sh`. It symlinks every file under `home/` into the home directory, is idempotent and safe to re-run, and moves existing files to `~/.dotfiles-backup/` instead of overwriting them.

**With GNU Stow:** `brew install stow`, then from this repository run `stow -t ~ home`. Note that stow aborts if a target file already exists, so run `./setup.sh` once first or remove conflicting files.

## Homebrew

`home/.Brewfile` is symlinked to `~/.Brewfile`, so run `brew bundle --global` to install all homebrew packages.

To purge all temporary packages, run `brew bundle cleanup --global --force`.

Check which packages have been manually installed (instead of as dependencies) by running `brew leaves`.

## SSH

`home/.ssh/config` is symlinked to `~/.ssh/config`; the setup script creates `~/.ssh` with `chmod 700`.

Private keys (`~/.ssh/id_*`) and `known_hosts` stay local and are excluded from git by `.gitignore`.

Note: GNU Stow may fold `~/.ssh` into a symlink to the repo on a fresh machine; `./setup.sh` always creates a real directory with `chmod 700`.
