#!/usr/bin/env sh
#
# setup.sh - symlink the dotfiles in this repository into the home directory.
#
# Only the files listed below are installed; everything else in the
# repository (README, this script, .gitignore, ...) is repo metadata and
# stays put.
#
# Idempotent and safe to re-run. If a target file already exists, it is moved
# to ~/.dotfiles-backup/ before being replaced by the symlink.
#
# Usage: ./setup.sh

set -eu

REPO_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
BACKUP_DIR="$HOME/.dotfiles-backup"

# link <repo-relative path> <destination path>
link() {
    src="$REPO_DIR/$1"
    dst="$2"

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

link ".Brewfile"   "$HOME/.Brewfile"
link ".gitconfig"  "$HOME/.gitconfig"
link ".zshrc"      "$HOME/.zshrc"
link ".ssh/config" "$HOME/.ssh/config"

# ~/.ssh must not be group/world accessible (sshd StrictModes, and good
# hygiene for keys).
if [ -d "$HOME/.ssh" ] && [ ! -L "$HOME/.ssh" ]; then
    chmod 700 "$HOME/.ssh"
fi

echo "Done."
