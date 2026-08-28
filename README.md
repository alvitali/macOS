# macOS Dotfiles & system configuration

Everything under `home/` mirrors the home directory. Run `./setup.sh` to symlink it into `~`:

- `home/.Brewfile` → `~/.Brewfile`
- `home/.gitconfig` → `~/.gitconfig`
- `home/.ssh/config` → `~/.ssh/config`
- `home/.zshrc` → `~/.zshrc`

To add a config file, drop it into `home/` — no script changes needed. Nothing outside `home/` is installed, so repo metadata (the script, README, `.gitignore`) stays put. The script is idempotent and safe to re-run; existing files are moved to `~/.dotfiles-backup/` instead of being overwritten.

## Homebrew

`home/.Brewfile` is symlinked to `~/.Brewfile`, so run `brew bundle --global` to install all homebrew packages.

To purge all temporary packages, run `brew bundle cleanup --global --force`.

Check which packages have been manually installed (instead of as dependencies) by running `brew leaves`.

## SSH

`home/.ssh/config` is symlinked to `~/.ssh/config`; the setup script creates `~/.ssh` with `chmod 700`.

Private keys (`~/.ssh/id_*`) and `known_hosts` stay local and are excluded from git by `.gitignore`.
