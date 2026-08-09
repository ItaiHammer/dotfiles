#!/usr/bin/env zsh
set -euo pipefail

DOTFILES_DIR="${DOTFILES_DIR:-${0:A:h:h}}"
PLUGINS_FILE="$DOTFILES_DIR/packages/oh-my-zsh-plugins.txt"
ZSH_CUSTOM_DIR="${ZSH_CUSTOM:-${ZSH:-$HOME/.oh-my-zsh}/custom}"
UPDATE_EXISTING=0

if [[ "${1:-}" == "--update" ]]; then
  UPDATE_EXISTING=1
fi

if [[ ! -d "$ZSH_CUSTOM_DIR" ]]; then
  print -u2 -r -- "Oh My Zsh custom directory does not exist: $ZSH_CUSTOM_DIR"
  exit 1
fi

while read -r name url; do
  [[ -z "${name:-}" || "$name" == \#* ]] && continue

  target="$ZSH_CUSTOM_DIR/plugins/$name"

  if [[ -d "$target/.git" ]]; then
    if (( UPDATE_EXISTING )); then
      git -C "$target" pull --ff-only
    else
      print -r -- "Already installed: $name"
    fi
  elif [[ -e "$target" ]]; then
    print -u2 -r -- "Plugin path exists but is not a git repo: $target"
  else
    git clone --depth 1 "$url" "$target"
  fi
done < "$PLUGINS_FILE"
