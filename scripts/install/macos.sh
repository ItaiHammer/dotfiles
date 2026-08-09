#!/bin/sh
set -eu

log() {
  printf '%s\n' "==> $*"
}

brew_bin=$(command -v brew 2>/dev/null || true)
if [ -z "$brew_bin" ] && [ -x /opt/homebrew/bin/brew ]; then
  brew_bin=/opt/homebrew/bin/brew
elif [ -z "$brew_bin" ] && [ -x /usr/local/bin/brew ]; then
  brew_bin=/usr/local/bin/brew
fi

if [ "${DOTFILES_DRY_RUN:-0}" -eq 1 ]; then
  if [ -n "$brew_bin" ]; then
    log "Homebrew is already installed"
  else
    log "Would install Homebrew using its official installer"
  fi
  log "Would install packages from $DOTFILES_DIR/packages/Brewfile"
  exit 0
fi

if [ -z "$brew_bin" ]; then
  command -v curl >/dev/null 2>&1 || {
    printf '%s\n' "ERROR: curl is required to install Homebrew." >&2
    exit 1
  }

  log "Installing Homebrew"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

  if [ -x /opt/homebrew/bin/brew ]; then
    brew_bin=/opt/homebrew/bin/brew
  elif [ -x /usr/local/bin/brew ]; then
    brew_bin=/usr/local/bin/brew
  else
    printf '%s\n' "ERROR: Homebrew finished but brew was not found." >&2
    exit 1
  fi
fi

log "Installing Homebrew packages"
"$brew_bin" bundle --file "$DOTFILES_DIR/packages/Brewfile"
