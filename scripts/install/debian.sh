#!/bin/sh
set -eu

log() {
  printf '%s\n' "==> $*"
}

warn() {
  printf '%s\n' "WARN: $*" >&2
}

run_as_root() {
  if [ "$(id -u)" -eq 0 ]; then
    "$@"
  elif command -v sudo >/dev/null 2>&1; then
    sudo "$@"
  else
    printf '%s\n' "ERROR: sudo is required to install Debian packages." >&2
    exit 1
  fi
}

if [ "${DOTFILES_DRY_RUN:-0}" -eq 1 ]; then
  log "Would update apt package metadata"
  log "Would install required packages: ca-certificates curl git zsh"
  log "Would install available packages from $DOTFILES_DIR/packages/debian.txt"
  log "Packages unavailable in this distro would be reported and skipped"
  exit 0
fi

command -v apt-get >/dev/null 2>&1 || {
  printf '%s\n' "ERROR: This installer requires a Debian-family distribution with apt-get." >&2
  exit 1
}

log "Updating apt package metadata"
run_as_root apt-get update

log "Installing required shell tools"
run_as_root apt-get install -y ca-certificates curl git zsh

while IFS= read -r package; do
  case "$package" in
    ''|'#'*) continue ;;
  esac

  if dpkg-query -W -f='${Status}' "$package" 2>/dev/null | grep -q 'ok installed'; then
    log "Already installed: $package"
  elif apt-cache show "$package" >/dev/null 2>&1; then
    log "Installing: $package"
    run_as_root apt-get install -y "$package"
  else
    warn "$package is not available from this distro's apt repositories; skipped it."
  fi
done < "$DOTFILES_DIR/packages/debian.txt"
