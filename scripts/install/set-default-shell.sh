#!/bin/sh
set -eu

zsh_path=$(command -v zsh 2>/dev/null || true)

if [ -z "$zsh_path" ]; then
  printf '%s\n' "WARN: zsh is unavailable, so the default shell was not changed." >&2
  exit 0
fi

case "${SHELL:-}" in
  */zsh)
    printf '%s\n' "==> Zsh is already the default shell"
    exit 0
    ;;
esac

if [ "${DOTFILES_DRY_RUN:-0}" -eq 1 ]; then
  printf '%s\n' "==> Would set the default shell to $zsh_path"
  exit 0
fi

if ! command -v chsh >/dev/null 2>&1; then
  printf '%s\n' "WARN: chsh is unavailable. Run 'chsh -s $zsh_path' manually if needed." >&2
  exit 0
fi

printf '%s\n' "==> Setting the default shell to $zsh_path"
if ! chsh -s "$zsh_path"; then
  printf '%s\n' "WARN: Could not change the default shell. Run 'chsh -s $zsh_path' manually." >&2
fi
