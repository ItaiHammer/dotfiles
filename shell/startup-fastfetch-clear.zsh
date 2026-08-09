# Clear the startup fastfetch output on first real input.
if [[ -o interactive && ${ITIS_CLEAR_STARTUP_FASTFETCH:-0} -eq 1 ]]; then
  function itis_clear_startup_fastfetch_once() {
    (( ITIS_CLEAR_STARTUP_FASTFETCH )) || return 0
    ITIS_CLEAR_STARTUP_FASTFETCH=0
    zle clear-screen
  }

  function itis_self_insert_clear_startup_fastfetch() {
    itis_clear_startup_fastfetch_once
    zle itis_original_self_insert
  }

  function itis_bracketed_paste_clear_startup_fastfetch() {
    itis_clear_startup_fastfetch_once
    zle itis_original_bracketed_paste
  }

  function itis_accept_line_clear_startup_fastfetch() {
    if [[ -n $BUFFER ]]; then
      itis_clear_startup_fastfetch_once
    fi
    zle .accept-line
  }

  zle -A self-insert itis_original_self_insert
  zle -N self-insert itis_self_insert_clear_startup_fastfetch

  if (( ${+widgets[bracketed-paste]} )); then
    zle -A bracketed-paste itis_original_bracketed_paste
    zle -N bracketed-paste itis_bracketed_paste_clear_startup_fastfetch
  fi

  zle -N accept-line itis_accept_line_clear_startup_fastfetch
fi
