# Muted directory colors. Completion lists stay gray; eza and previews stay blue.
ITIS_COMPLETION_DIR_COLOR='38;5;245'
ITIS_EZA_DIR_COLOR='38;5;110'
ITIS_MARKDOWN_COLOR='3;38;5;250'

export LS_COLORS="di=${ITIS_COMPLETION_DIR_COLOR}:ln=35:so=32:pi=33:ex=31:bd=34;46:cd=34;43:su=30;41:sg=30;46:tw=30;42:ow=30;43"
export EZA_COLORS="di=${ITIS_EZA_DIR_COLOR}:*.md=${ITIS_MARKDOWN_COLOR}:*.markdown=${ITIS_MARKDOWN_COLOR}:README.md=4;38;5;250"
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

export BAT_THEME="Catppuccin Mocha"
