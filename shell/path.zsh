# Fast static PATH setup for GUI-launched terminals and login shells.
typeset -U path PATH

function itis_prepend_path() {
  local dir="$1"
  [[ -d "$dir" ]] && path=("$dir" $path)
}

itis_prepend_path "$HOME/.local/bin"
itis_prepend_path "/opt/homebrew/bin"
itis_prepend_path "/opt/homebrew/sbin"
itis_prepend_path "/Library/Frameworks/Python.framework/Versions/3.13/bin"

if [[ -d /opt/homebrew ]]; then
  export HOMEBREW_PREFIX="/opt/homebrew"
  export HOMEBREW_CELLAR="/opt/homebrew/Cellar"
  export HOMEBREW_REPOSITORY="/opt/homebrew"
  export MANPATH="/opt/homebrew/share/man${MANPATH+:$MANPATH}:"
  export INFOPATH="/opt/homebrew/share/info:${INFOPATH:-}"
fi

export PATH

unfunction itis_prepend_path
