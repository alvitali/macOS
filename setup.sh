#!/usr/bin/env sh
#
# setup.sh - symlink everything under home/ into the home directory.
#
# Every file under home/ mirrors its location in ~, e.g.:
#
#   home/.ssh/config  ->  ~/.ssh/config
#
# To add a config file, drop it into home/ — no changes to this script.
# Nothing outside home/ is installed, so repo metadata (this script, README,
# .gitignore, .git) stays put.
#
# Idempotent and safe to re-run. Existing files are moved to
# ~/.dotfiles-backup/ before being replaced by the symlink.
#
# Usage: ./setup.sh

set -eu

REPO_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
HOME_PKG="$REPO_DIR/home"
BACKUP_DIR="$HOME/.dotfiles-backup"

# link <path relative to home/>
link() {
    src="$HOME_PKG/$1"
    dst="$HOME/$1"

    if [ -L "$dst" ]; then
        if [ "$(readlink "$dst")" = "$src" ]; then
            echo "skip  $dst (already linked)"
        else
            echo "skip  $dst (symlink points elsewhere)"
        fi
        return
    fi

    if [ -e "$dst" ]; then
        mkdir -p "$BACKUP_DIR"
        mv "$dst" "$BACKUP_DIR/"
        echo "moved $dst -> $BACKUP_DIR/"
    fi

    mkdir -p "$(dirname "$dst")"
    ln -s "$src" "$dst"
    echo "link  $dst -> $src"
}

find "$HOME_PKG" -type f | while read -r file; do
    case "$(basename "$file")" in
        # repo metadata that may show up inside home/ — never install these
        .gitignore|.DS_Store) continue ;;
    esac
    link "${file#"$HOME_PKG"/}"
done

# ~/.ssh must not be group/world accessible (sshd StrictModes, and good
# hygiene for keys).
if [ -d "$HOME/.ssh" ] && [ ! -L "$HOME/.ssh" ]; then
    chmod 700 "$HOME/.ssh"
fi

echo "Done."
