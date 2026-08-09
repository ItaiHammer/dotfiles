#!/bin/sh
set -eu

DOTFILES_DIR=${DOTFILES_DIR:-$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)}
DOTFILES_DRY_RUN=0

usage() {
  cat <<'EOF'
Usage: ./install.sh [--dry-run]

Detect the current platform, install its dependencies, install Oh My Zsh and
plugins, apply the dotfiles, and validate the result.

Options:
  --dry-run  Show the detected platform and planned work without changing it.
  -h, --help Show this help.
EOF
}

log() {
  printf '%s\n' "==> $*"
}

die() {
  printf '%s\n' "ERROR: $*" >&2
  exit 1
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --dry-run)
      DOTFILES_DRY_RUN=1
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      usage >&2
      die "Unknown option: $1"
      ;;
  esac
  shift
done

if [ "$(id -u)" -eq 0 ] && [ -n "${SUDO_USER:-}" ]; then
  die "Run this installer as your normal user, without sudo. It will request sudo only when needed."
fi

case "$(uname -s)" in
  Darwin)
    platform=macos
    ;;
  Linux)
    if { [ -r /proc/sys/kernel/osrelease ] && grep -qi microsoft /proc/sys/kernel/osrelease; } ||
       { [ -r /proc/version ] && grep -qi microsoft /proc/version; }; then
      platform=wsl
    elif [ -r /etc/os-release ]; then
      # /etc/os-release is the standard distro identification file.
      # shellcheck disable=SC1091
      . /etc/os-release
      distro_family="${ID:-} ${ID_LIKE:-}"
      case "$distro_family" in
        *debian*|*ubuntu*) platform=debian ;;
        *) die "Unsupported Linux distribution: ${PRETTY_NAME:-unknown}. Debian-family Linux is currently supported." ;;
      esac
    else
      die "Could not identify this Linux distribution."
    fi
    ;;
  *)
    die "Unsupported operating system: $(uname -s)"
    ;;
esac

export DOTFILES_DIR DOTFILES_DRY_RUN
ZSH=${ZSH:-$HOME/.oh-my-zsh}
export ZSH

log "Detected platform: $platform"
"$DOTFILES_DIR/scripts/install/$platform.sh"

if [ "$platform" = macos ]; then
  PATH="/opt/homebrew/bin:/opt/homebrew/sbin:/usr/local/bin:$PATH"
  export PATH
fi

"$DOTFILES_DIR/scripts/install/oh-my-zsh.sh"

if [ "$DOTFILES_DRY_RUN" -eq 1 ]; then
  log "Would install the configured Oh My Zsh plugins"
  log "Would apply the dotfile links and validate the configuration"
  "$DOTFILES_DIR/scripts/install/set-default-shell.sh"
  log "Dry run complete; no changes were made"
  exit 0
fi

"$DOTFILES_DIR/scripts/install-oh-my-zsh-plugins.sh"
"$DOTFILES_DIR/scripts/apply.sh"
"$DOTFILES_DIR/scripts/check.sh"
"$DOTFILES_DIR/scripts/install/set-default-shell.sh"

log "Installation complete"
log "Open a new terminal to use the setup"
