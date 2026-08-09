# Current Terminal Setup

This documents the terminal setup that was captured into this repo on 2026-06-27.

## Shell

The active shell is zsh with Oh My Zsh at:

```text
~/.oh-my-zsh
```

The repo-managed entrypoints are:

```text
~/.zshrc
~/.zprofile
~/.hushlogin
```

The new `.zshrc` is intentionally small and sources focused modules from
`shell/`. It resolves the checkout from the symlink created by `apply.sh`, so
the repository can be cloned anywhere.

## Startup Screen

Fastfetch runs at the start of each interactive shell:

```text
shell/startup-fastfetch.zsh
config/fastfetch/config.jsonc
```

After fastfetch is shown, the first typed character, pasted text, or submitted command clears the screen once:

```text
shell/startup-fastfetch-clear.zsh
```

That keeps the startup screen visible when the terminal opens, but gets it out of the way as soon as work starts.

## Startup Update Notification

Interactive shells also source:

```text
shell/update-notifier.zsh
```

This module quietly checks the configured Git remote for the dotfiles checkout.
It is intentionally passive: it never pulls commits, installs packages, updates
plugins, or edits the repo. It only writes a small cache under:

```text
${XDG_CACHE_HOME:-$HOME/.cache}/itis-dotfiles/update-check
```

The default throttle is six hours. If the cached result says the remote has an
update, the next shell prints a short reminder to run:

```sh
./scripts/update.sh
```

Offline, missing remote, detached HEAD, and auth-error cases are silent. Local
overrides can disable or tune the check before it runs:

```zsh
ITIS_DOTFILES_UPDATE_CHECK=0
ITIS_DOTFILES_UPDATE_CHECK_SECONDS=43200
```

Oh My Zsh plugin repos are refreshed by `scripts/update.sh`; they are not
checked automatically during shell startup.

## Prompt

The prompt is a custom Oh My Zsh theme:

```text
oh-my-zsh/custom/themes/itis-compact.zsh-theme
```

It shows:

- a compact current directory
- `~` in orange
- path text in a muted Catppuccin-style purple
- git branch info from Oh My Zsh
- a green or red status dot for the previous command

Long paths collapse to the three most recent directories.

## Oh My Zsh Plugins

The active plugin list is:

```zsh
plugins=(git fzf fzf-tab zoxide eza zsh-autosuggestions zsh-syntax-highlighting)
```

Plugin-specific settings live in:

```text
shell/plugins.zsh
packages/oh-my-zsh-plugins.txt
```

Current custom plugin remotes:

```text
fzf-tab                 https://github.com/Aloxaf/fzf-tab
zsh-autosuggestions     https://github.com/zsh-users/zsh-autosuggestions
zsh-syntax-highlighting https://github.com/zsh-users/zsh-syntax-highlighting.git
```

The `fzf-tab` preview uses `eza` for directories and `bat` for files.

## Colors

Shared terminal colors live in:

```text
shell/colors.zsh
```

The setup is Catppuccin Mocha based, not pure stock Catppuccin everywhere. Ghostty and Bat use the stock Catppuccin Mocha theme directly. The prompt, completion listings, Eza colors, fzf-tab accents, and some Glow style values are custom choices or xterm 256-color approximations.

Captured custom values:

```zsh
ITIS_COMPLETION_DIR_COLOR='38;5;245'
ITIS_EZA_DIR_COLOR='38;5;110'
ITIS_MARKDOWN_COLOR='3;38;5;250'
BAT_THEME='Catppuccin Mocha'
```

`LS_COLORS` controls completion list colors. `EZA_COLORS` controls eza directory and markdown colors.

## Ghostty

Ghostty config is stored in the repo at:

```text
config/ghostty/config.ghostty
```

On macOS, `scripts/apply.sh` links it to:

```text
~/Library/Application Support/com.mitchellh.ghostty/config.ghostty
```

On Linux, it links to:

```text
~/.config/ghostty/config
```

Captured settings:

- Catppuccin Mocha theme
- 12pt font
- interactive zsh command
- 85% opacity
- blur level 25
- balanced padding
- 128 by 30 default window size

## Bat

Bat did not have a separate config file when captured. It was configured through:

```zsh
export BAT_THEME="Catppuccin Mocha"
alias cat='bat --style=plain --paging=never'
```

The repo also includes `config/bat/config` with the same theme so machines can get the default Bat theme even outside zsh.

## Glow

Glow config was found at:

```text
~/Library/Preferences/glow/glow.yml
```

It used a custom Catppuccin Mocha based JSON style:

```text
~/Library/Preferences/glow/catppuccin-mocha.json
```

The original config had an absolute path, so the repo stores a template:

```text
config/glow/glow.yml.tmpl
```

`scripts/apply.sh` renders that template with the correct local style path for each machine.

## Chafa

Chafa is installed for rendering images directly inside the terminal:

```sh
chafa image.png
```

There is no repo-managed Chafa config yet. For now, this repo tracks it as part of the package set so new machines get the same image-viewing tool installed.

## Packages

Homebrew leaves on the capture machine:

```text
bat
chafa
eza
fastfetch
fzf
git
glow
node@22
python@3.13
zoxide
```

These are stored in:

```text
packages/Brewfile
```

Debian package names, where available, are listed in:

```text
packages/debian.txt
```

## Local Files Not Tracked

These files are intentionally available for per-machine changes:

```text
~/.zshrc.local
~/.zprofile.local
~/.gitconfig.local
```

Do not commit API keys, SSH keys, work-only paths, tokens, or private machine settings.
