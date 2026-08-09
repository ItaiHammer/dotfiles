# Show fastfetch once when an interactive terminal starts.
if [[ -o interactive ]] && command -v fastfetch >/dev/null 2>&1; then
  print
  fastfetch
  print
  print
  typeset -gi ITIS_CLEAR_STARTUP_FASTFETCH=1
fi
