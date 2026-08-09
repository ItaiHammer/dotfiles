# Resolve this checkout from the ~/.zshrc symlink created by apply.sh.
if [[ -z ${ITIS_DOTFILES:-} ]]; then
  typeset _itis_zshrc_path="${${(%):-%N}:A}"
  export ITIS_DOTFILES="${_itis_zshrc_path:h:h}"
  unset _itis_zshrc_path
fi

# Path to the Oh My Zsh installation.
export ZSH="${ZSH:-$HOME/.oh-my-zsh}"

source "$ITIS_DOTFILES/shell/path.zsh"
source "$ITIS_DOTFILES/shell/startup-fastfetch.zsh"

ZSH_THEME="itis-compact"
zstyle ':omz:update' mode disabled

source "$ITIS_DOTFILES/shell/plugins.zsh"

plugins=(git fzf fzf-tab zoxide eza zsh-autosuggestions zsh-syntax-highlighting)

source "$ZSH/oh-my-zsh.sh"

source "$ITIS_DOTFILES/shell/startup-fastfetch-clear.zsh"
source "$ITIS_DOTFILES/shell/colors.zsh"
source "$ITIS_DOTFILES/shell/aliases.zsh"

[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
source "$ITIS_DOTFILES/shell/update-notifier.zsh"
