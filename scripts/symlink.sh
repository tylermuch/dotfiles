#!/usr/bin/env bash

# Get the directory of the script
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# Move up one level to the root of the dotfiles repo
DOTFILES_ROOT="$(dirname "$DIR")"

echo "Stowing dotfiles..."
cd "$DOTFILES_ROOT"

# List of packages to stow
PACKAGES=(
    git
    zsh
    vim
    lldb
    shell
    nvim
    tmux
    alacritty
    ghostty
)

for pkg in "${PACKAGES[@]}"; do
    echo "Stowing $pkg..."
    # -v: verbose, -R: recursive, -t ~: target home directory
    stow -v -R "$pkg" -t "$HOME"
done

# qalculate: --no-folding links individual files, so that history and other
# data qalc writes next to them stays out of the repo.
echo "Stowing qalculate..."
QALC_CFG="$HOME/.config/qalculate/qalc.cfg"
# qalc creates this file on its own; move a real one aside so stow can link ours
if [[ -f "$QALC_CFG" && ! "$QALC_CFG" -ef "$DOTFILES_ROOT/qalculate/.config/qalculate/qalc.cfg" ]]; then
    mv "$QALC_CFG" "$QALC_CFG.bak"
fi
stow -v -R --no-folding qalculate -t "$HOME"

mkdir -p $HOME/bin
ln -sf $DOTFILES_ROOT/bin/git-b $HOME/bin/git-b
ln -sf $DOTFILES_ROOT/bin/tmux-shortcut-helper $HOME/bin/tmux-shortcut-helper
