#!/bin/bash
# symlink dotfiles into $HOME
# existing files get moved to ~/.dotfiles.bak/

set -e

DOTFILES="$(cd "$(dirname "$0")" && pwd)"
BACKUP="$HOME/.dotfiles.bak"

mkdir -p "$BACKUP"

link() {
    local src="$DOTFILES/$1"
    local dst="$HOME/$2"
    if [ -e "$dst" ] && [ ! -L "$dst" ]; then
        echo "backing up $dst -> $BACKUP/"
        mv "$dst" "$BACKUP/"
    fi
    ln -sfn "$src" "$dst"
    echo "linked $2 -> $src"
}

link zshrc      .zshrc
link vimrc      .vimrc
link tmux.conf  .tmux.conf
link gitconfig  .gitconfig

mkdir -p "$HOME/.vim/backup" "$HOME/.vim/swap" "$HOME/.vim/undo"

echo
echo "done. open a new shell."
