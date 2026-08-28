# macOS Dotfiles & system configuration

## Setup

Run `./setup.sh` to symlink the config files into the home directory:

- `.Brewfile` → `~/.Brewfile`
- `.gitconfig` → `~/.gitconfig`
- `.ssh/config` → `~/.ssh/config`
- `.zshrc` → `~/.zshrc`

The script is idempotent and safe to re-run. Existing files are moved to `~/.dotfiles-backup/` instead of being overwritten.

## Homebrew

`.Brewfile` is symlinked to `~/.Brewfile`, so run `brew bundle --global` to install all homebrew packages.

To purge all temporary packages, run `brew bundle cleanup --global --force`.

Check which packages have been manually installed (instead of as dependencies) by running `brew leaves`.

## SSH

`.ssh/config` is symlinked to `~/.ssh/config`; the setup script creates `~/.ssh` with `chmod 700`.

Private keys (`~/.ssh/id_*`) and `known_hosts` stay local and are excluded from git by `.gitignore`.
