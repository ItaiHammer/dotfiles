#!/usr/bin/env zsh
set -euo pipefail

DOTFILES_DIR="${DOTFILES_DIR:-${0:A:h:h}}"
BACKUP_ROOT="${DOTFILES_BACKUP_ROOT:-$HOME/.dotfiles-backups}"
BACKUP_DIR=""

function log() {
  print -r -- "==> $*"
}

function warn() {
  print -u2 -r -- "WARN: $*"
}

function backup_path() {
  local target="$1"
  [[ -n "$BACKUP_DIR" ]] || BACKUP_DIR="$BACKUP_ROOT/$(date +%Y%m%d-%H%M%S)"
  mkdir -p "$BACKUP_DIR"

  local label="${target#$HOME/}"
  label="${label//\//__}"

  mv "$target" "$BACKUP_DIR/$label"
  log "Backed up $target to $BACKUP_DIR/$label"
}

function link_path() {
  local src="$1"
  local dest="$2"

  if [[ ! -e "$src" ]]; then
    print -u2 -r -- "Missing source: $src"
    return 1
  fi

  mkdir -p "${dest:h}"

  if [[ -L "$dest" && "$(readlink "$dest")" == "$src" ]]; then
    log "Already linked $dest"
    return 0
  fi

  if [[ -e "$dest" || -L "$dest" ]]; then
    backup_path "$dest"
  fi

  ln -s "$src" "$dest"
  log "Linked $dest"
}

function render_managed_file() {
  local template="$1"
  local dest="$2"
  local placeholder="$3"
  local replacement="$4"
  local content

  content="$(<"$template")"
  content="${content//$placeholder/$replacement}"

  mkdir -p "${dest:h}"

  if [[ -e "$dest" || -L "$dest" ]]; then
    if [[ -L "$dest" || "$(<"$dest")" != "$content" ]]; then
      if [[ -L "$dest" || "$(sed -n '1p' "$dest" 2>/dev/null)" != "# Managed by dotfiles/scripts/apply.sh." ]]; then
        backup_path "$dest"
      fi
    fi
  fi

  print -r -- "$content" > "$dest"
  log "Rendered $dest"
}

log "Applying dotfiles from $DOTFILES_DIR"

link_path "$DOTFILES_DIR/home/.zshrc" "$HOME/.zshrc"
link_path "$DOTFILES_DIR/home/.zprofile" "$HOME/.zprofile"
link_path "$DOTFILES_DIR/home/.hushlogin" "$HOME/.hushlogin"
link_path "$DOTFILES_DIR/home/.gitconfig" "$HOME/.gitconfig"

link_path "$DOTFILES_DIR/config/fastfetch/config.jsonc" "$HOME/.config/fastfetch/config.jsonc"
link_path "$DOTFILES_DIR/config/bat/config" "$HOME/.config/bat/config"

case "$(uname -s)" in
  Darwin)
    link_path "$DOTFILES_DIR/config/ghostty/config.ghostty" "$HOME/Library/Application Support/com.mitchellh.ghostty/config.ghostty"
    GLOW_DIR="$HOME/Library/Preferences/glow"
    ;;
  Linux)
    link_path "$DOTFILES_DIR/config/ghostty/config.ghostty" "${XDG_CONFIG_HOME:-$HOME/.config}/ghostty/config"
    GLOW_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/glow"
    ;;
  *)
    warn "Unknown OS for Ghostty/Glow paths: $(uname -s)"
    GLOW_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/glow"
    ;;
esac

link_path "$DOTFILES_DIR/config/glow/catppuccin-mocha.json" "$GLOW_DIR/catppuccin-mocha.json"
render_managed_file "$DOTFILES_DIR/config/glow/glow.yml.tmpl" "$GLOW_DIR/glow.yml" "__GLOW_STYLE_PATH__" "$GLOW_DIR/catppuccin-mocha.json"

if [[ -d "${ZSH:-$HOME/.oh-my-zsh}" ]]; then
  link_path "$DOTFILES_DIR/oh-my-zsh/custom/themes/itis-compact.zsh-theme" "${ZSH:-$HOME/.oh-my-zsh}/custom/themes/itis-compact.zsh-theme"
else
  warn "Oh My Zsh is not installed at ${ZSH:-$HOME/.oh-my-zsh}; skipped custom theme link."
fi

log "Done"
