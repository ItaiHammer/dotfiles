#!/bin/sh
set -eu

printf '%s\n' "==> WSL detected; using the Debian-family package installer"

if [ "${DOTFILES_DRY_RUN:-0}" -ne 1 ] && ! command -v apt-get >/dev/null 2>&1; then
  printf '%s\n' "ERROR: WSL is supported for Debian/Ubuntu distributions with apt-get." >&2
  exit 1
fi

"$DOTFILES_DIR/scripts/install/debian.sh"

printf '%s\n' "==> WSL shell setup will be installed inside the Linux distribution"
printf '%s\n' "WARN: Configure a Windows-installed terminal application on the Windows side." >&2
