if [[ -z ${ITIS_DOTFILES:-} ]]; then
  typeset _itis_zprofile_path="${${(%):-%N}:A}"
  export ITIS_DOTFILES="${_itis_zprofile_path:h:h}"
  unset _itis_zprofile_path
fi

[[ -r "$ITIS_DOTFILES/shell/path.zsh" ]] && source "$ITIS_DOTFILES/shell/path.zsh"
[[ -f "$HOME/.zprofile.local" ]] && source "$HOME/.zprofile.local"
