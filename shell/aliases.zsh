if command -v bat >/dev/null 2>&1; then
  alias cat='bat --style=plain --paging=never'
elif command -v batcat >/dev/null 2>&1; then
  # Debian installs the bat executable under this name.
  alias cat='batcat --style=plain --paging=never'
fi

command -v glow >/dev/null 2>&1 && alias md='glow -p'
