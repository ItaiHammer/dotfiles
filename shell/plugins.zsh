# Oh My Zsh plugin settings.
zstyle ':omz:plugins:eza' dirs-first yes
zstyle ':omz:plugins:eza' icons yes
zstyle ':omz:plugins:eza' git-status yes

# fzf-tab previews directories with eza and files with bat. Debian names the
# bat executable batcat, and plain cat remains available as a final fallback.
zstyle ':fzf-tab:complete:*:*' fzf-preview 'if [[ -d $realpath ]] && (( $+commands[eza] )); then eza -1 --icons=auto --color=always $realpath; elif (( $+commands[bat] )); then bat --style=plain --color=always --line-range=:120 $realpath 2>/dev/null; elif (( $+commands[batcat] )); then batcat --style=plain --color=always --line-range=:120 $realpath 2>/dev/null; else command cat -- $realpath 2>/dev/null; fi'
zstyle ':fzf-tab:*' fzf-flags --height=40% --layout=reverse --border --color=prompt:208,pointer:183

ZSH_AUTOSUGGEST_STRATEGY=(history completion)
