#!/usr/bin/env sh
#
# setup.sh - symlink the dotfiles in this repository into the home directory.
#
# Everything under home/ mirrors the home directory, so:
#
#   home/.ssh/config  ->  ~/.ssh/config
#
# Idempotent and safe to re-run. If a target file already exists, it is moved
# to ~/.dotfiles-backup/ before being replaced by the symlink.
#
# Usage: ./setup.sh

set -eu

REPO_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
HOME_PKG="$REPO_DIR/home"
BACKUP_DIR="$HOME/.dotfiles-backup"

# link <absolute source path> <destination path>
link() {
    src="$1"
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

# Mirror home/ into ~. Skip .gitignore and OS droppings so repo metadata is
# never installed into the home directory.
find "$HOME_PKG" -type f | while read -r file; do
    case "$(basename "$file")" in
        .gitignore|.DS_Store) continue ;;
    esac
    rel_path=${file#"$HOME_PKG"/}
    link "$file" "$HOME/$rel_path"
done

# ~/.ssh must not be group/world accessible (sshd StrictModes, and good
# hygiene for keys). Only touched when it is a real directory, so a
# stow-folded symlink is left alone.
if [ -d "$HOME/.ssh" ] && [ ! -L "$HOME/.ssh" ]; then
    chmod 700 "$HOME/.ssh"
fi

echo "Done."
