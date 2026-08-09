#!/usr/bin/env zsh
set -euo pipefail

DOTFILES_DIR="${DOTFILES_DIR:-${0:A:h:h}}"

git -C "$DOTFILES_DIR" pull --ff-only
"$DOTFILES_DIR/scripts/apply.sh"
"$DOTFILES_DIR/scripts/install-oh-my-zsh-plugins.sh" --update
