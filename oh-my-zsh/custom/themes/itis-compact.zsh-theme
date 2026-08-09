# Compact prompt:
#   ~/.../dir1/dir2/dir3 •
#
# The status dot is green when the previous command succeeded and red when it
# failed. Long paths collapse to the three most recent directories.

setopt prompt_subst

ITIS_ORANGE=$'%{\e[38;5;208m%}'
ITIS_PATH=$'%{\e[38;2;203;166;247m%}'
ITIS_RESET_FG=$'%{\e[39m%}'

function itis_precmd() {
  ITIS_LAST_STATUS=$?
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd itis_precmd

function itis_compact_pwd() {
  local path="${PWD/#$HOME/~}"
  local -a parts

  if [[ "$path" == "~" ]]; then
    print -r -- "${ITIS_ORANGE}~${ITIS_RESET_FG}"
    return
  fi

  parts=("${(@s:/:)path}")

  if [[ "${parts[1]}" == "~" ]]; then
    if (( ${#parts} > 4 )); then
      print -r -- "${ITIS_ORANGE}~${ITIS_RESET_FG}${ITIS_PATH}/.../${(j:/:)parts[-3,-1]}${ITIS_RESET_FG}"
    else
      print -r -- "${ITIS_ORANGE}~${ITIS_RESET_FG}${ITIS_PATH}/${(j:/:)parts[2,-1]}${ITIS_RESET_FG}"
    fi
    return
  fi

  if (( ${#parts} > 3 )); then
    print -r -- "${ITIS_PATH}.../${(j:/:)parts[-3,-1]}${ITIS_RESET_FG}"
  else
    print -r -- "${ITIS_PATH}${path}${ITIS_RESET_FG}"
  fi
}

function itis_status_dot() {
  if (( ITIS_LAST_STATUS == 0 )); then
    print -r -- "%F{green}•%f"
  else
    print -r -- "%F{red}•%f"
  fi
}

ZSH_THEME_GIT_PROMPT_PREFIX=" %F{244}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%f"
ZSH_THEME_GIT_PROMPT_DIRTY="%F{yellow}*%f"
ZSH_THEME_GIT_PROMPT_CLEAN=""

PROMPT='$(itis_compact_pwd)$(git_prompt_info) $(itis_status_dot) '
