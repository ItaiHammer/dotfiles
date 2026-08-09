#!/bin/sh
set -eu

ZSH_DIR=${ZSH:-$HOME/.oh-my-zsh}

if [ -f "$ZSH_DIR/oh-my-zsh.sh" ]; then
  printf '%s\n' "==> Oh My Zsh is already installed at $ZSH_DIR"
  exit 0
fi

if [ -e "$ZSH_DIR" ]; then
  printf '%s\n' "ERROR: $ZSH_DIR exists but is not a valid Oh My Zsh installation." >&2
  exit 1
fi

if [ "${DOTFILES_DRY_RUN:-0}" -eq 1 ]; then
  printf '%s\n' "==> Would clone Oh My Zsh into $ZSH_DIR"
  exit 0
fi

command -v git >/dev/null 2>&1 || {
  printf '%s\n' "ERROR: git is required to install Oh My Zsh." >&2
  exit 1
}

printf '%s\n' "==> Installing Oh My Zsh into $ZSH_DIR"
git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh.git "$ZSH_DIR"
