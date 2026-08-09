#!/usr/bin/env zsh
set -euo pipefail

DOTFILES_DIR="${DOTFILES_DIR:-${0:A:h:h}}"

cd "$DOTFILES_DIR"

zsh_files=(
  home/.zshrc
  home/.zprofile
  shell/*.zsh
  oh-my-zsh/custom/themes/*.zsh-theme
  scripts/*.sh
)

for file in $zsh_files; do
  zsh -n "$file"
done

sh_files=(
  install.sh
  scripts/install/*.sh
)

for file in $sh_files; do
  sh -n "$file"
  [[ -x "$file" ]] || {
    print -u2 -r -- "Installer is not executable: $file"
    exit 1
  }
done

python3 -m json.tool config/fastfetch/config.jsonc >/dev/null
python3 -m json.tool config/glow/catppuccin-mocha.json >/dev/null

print -r -- "Checks passed"
