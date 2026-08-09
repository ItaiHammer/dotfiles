<a name="top"></a>

<p align="center">
  <img src="assets/logo.svg" alt="dotfiles logo" width="420">
</p>

<p align="center">
  <a href="https://www.zsh.org/"><img alt="Zsh" src="https://img.shields.io/badge/shell-zsh-FAB387"></a>
  <a href="https://ohmyz.sh/"><img alt="Oh My Zsh" src="https://img.shields.io/badge/prompt-Oh%20My%20Zsh-CBA6F7"></a>
  <a href="https://ghostty.org/"><img alt="Ghostty" src="https://img.shields.io/badge/terminal-Ghostty-89B4FA"></a>
  <a href="https://catppuccin.com/"><img alt="Custom Mocha Palette" src="https://img.shields.io/badge/palette-custom%20Mocha-CBA6F7"></a>
</p>

<p align="center">
  <strong>My everyday terminal environment:</strong> shell config, CLI tools, aliases, themes, and dotfiles I use across my machines.
</p>

<p align="center">
  <img src="assets/screenshots/before-after.png" alt="Before and after terminal setup">
</p>

<p align="center">
  <em>Default macOS Terminal look vs my Ghostty setup</em>
</p>

## Table of Contents

- [📖 About](#about)
- [🖼️ Gallery](#gallery)
- [🧩 Pick A Piece](#pick-a-piece)
- [📦 What's Inside](#whats-inside)
- [🚀 Using The Whole Setup](#using-the-whole-setup)
- [🧪 Platforms Tested](#platforms-tested)
- [🔁 Sync Workflow](#sync-workflow)
- [🔒 Local Overrides](#local-overrides)
- [📝 Notes](#notes)

---

## 📖 About

This repo documents the terminal setup I use. It's part config backup, part setup guide, and part reference for all the little changes that make my terminal unique.

| Area         | What is included                                                                                    |
| ------------ | --------------------------------------------------------------------------------------------------- |
| **Shell**    | `zsh`, Oh My Zsh, plugin settings, aliases, and path setup                                          |
| **Prompt**   | My custom `itis-compact` prompt with a shortened path and status dot                                |
| **Startup**  | Fastfetch as a startup screen, first-input clearing, and a quiet dotfiles update hint               |
| **Terminal** | Ghostty config with blur, opacity, padding, and window sizing                                       |
| **Palette**  | A Mocha-inspired palette with my own tweaks and accents                                             |
| **Tools**    | `eza`, `bat`, `glow`, `fzf`, `fzf-tab`, `zoxide`, autosuggestions, and syntax highlighting          |
| **Images**   | `chafa` for rendering images directly inside the terminal                                           |
| **Sync**     | Scripts to apply the setup, update it, and recreate plugin installs                                 |

My goal with this repo: make one terminal setup feel perfect, then make that setup easy to understand, reuse, and tweak.

---

## 🖼️ Gallery

### Fastfetch Startup Screen

![Fastfetch startup screen](assets/screenshots/startup-fastfetch.png "Fastfetch startup screen")

Fastfetch runs when a new shell starts. The first input clears it, so it works like more of a welcome screen to prevent clutter.

### Compact Prompt

![Compact zsh prompt](assets/screenshots/compact-prompt.png "Compact zsh prompt")

The prompt keeps long paths short, shows git info, and uses a tiny status dot: green for success, red for failure.

### Nice `ls`

![Eza file listing preview](assets/screenshots/eza-listing.png "Eza file listing preview")

![Eza long listing preview](assets/screenshots/eza-long-listing.png "Eza long listing preview")

Eza replaces plain `ls` with a cleaner project listing. The normal view keeps folders easy to scan, while the `la` view adds permissions, owners, sizes, dates, icons, and git status markers.

### Tab Completion Preview

![fzf-tab completion preview](assets/screenshots/fzf-tab-preview.svg "fzf-tab completion preview")

Fzf-tab turns tab completion into a fuzzy picker. Directories can preview with `eza`, and files can preview with `bat`.

### Markdown In The Terminal

![Glow markdown preview](assets/screenshots/glow-markdown.svg "Glow markdown preview")

Glow renders Markdown with a custom Catppuccin Mocha based style. The `md` alias opens Markdown files with `glow -p`.

---

## 🧩 Pick A Piece

| Feature         | What it does                                                                   | Files to look at                                                                                                                                                                                         |
| --------------- | ------------------------------------------------------------------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Startup screen  | Shows Fastfetch on shell start and clears it after first input                 | [`shell/startup-fastfetch.zsh`](shell/startup-fastfetch.zsh), [`shell/startup-fastfetch-clear.zsh`](shell/startup-fastfetch-clear.zsh), [`config/fastfetch/config.jsonc`](config/fastfetch/config.jsonc) |
| Update hint     | Quietly checks the dotfiles Git remote and points to the manual update script  | [`shell/update-notifier.zsh`](shell/update-notifier.zsh), [`scripts/update.sh`](scripts/update.sh)                                                                                                       |
| Compact prompt  | Custom Oh My Zsh theme with path shortening and status dot                     | [`oh-my-zsh/custom/themes/itis-compact.zsh-theme`](oh-my-zsh/custom/themes/itis-compact.zsh-theme)                                                                                                       |
| Plugin setup    | Loads git, fzf, fzf-tab, zoxide, eza, autosuggestions, and syntax highlighting | [`shell/plugins.zsh`](shell/plugins.zsh), [`packages/oh-my-zsh-plugins.txt`](packages/oh-my-zsh-plugins.txt)                                                                                             |
| Colors          | Custom Mocha palette for shell, completion, Eza, and markdown accents          | [`shell/colors.zsh`](shell/colors.zsh)                                                                                                                                                                   |
| Ghostty look    | Stock Catppuccin Mocha theme, blur, opacity, padding, and window size          | [`config/ghostty/config.ghostty`](config/ghostty/config.ghostty)                                                                                                                                         |
| Markdown reader | Glow config and custom Catppuccin Mocha based style                            | [`config/glow`](config/glow)                                                                                                                                                                             |
| Terminal images | Renders image files directly in the terminal                                   | [`packages/Brewfile`](packages/Brewfile), [`packages/debian.txt`](packages/debian.txt)                                                                                                                   |
| CLI shortcuts   | Small aliases like `cat` -> `bat` and `md` -> `glow -p`                        | [`shell/aliases.zsh`](shell/aliases.zsh)                                                                                                                                                                 |

---

## 📦 What's Inside

```text
home/                 Files that link directly into $HOME
shell/                Zsh modules sourced by home/.zshrc
config/               App configs for fastfetch, ghostty, glow, and bat
oh-my-zsh/custom/     Custom Oh My Zsh theme files
packages/             Package manifests for rebuilding machines
scripts/              Platform installers, apply/update tools, and validation
docs/                 Notes describing what this setup changes
assets/               README logo and terminal previews
```

The captured setup is documented in more detail here:

[`docs/current-setup.md`](docs/current-setup.md)

---

## 🚀 Using The Whole Setup

For a new machine, clone this repository anywhere and run:

```sh
./install.sh
```

The main installer detects the current environment and launches the matching
installer from `scripts/install/`. It then:

- installs the platform packages
- installs Oh My Zsh and the configured third-party plugins
- links the dotfiles into your home directory
- validates the shell and configuration files
- offers to make Zsh the default shell when needed

Existing files are backed up under `~/.dotfiles-backups/` before being replaced.
The linked shell files resolve the repository location automatically, so the
checkout does not need to live at a specific path.

Preview what the installer would do without changing the machine:

```sh
./install.sh --dry-run
```

To re-apply an already-installed checkout without installing packages:

```sh
./scripts/apply.sh
```

### Platform behavior

- **macOS:** installs Homebrew when missing, then installs `packages/Brewfile`.
- **Debian/Ubuntu:** installs Zsh, Git, curl, and CA certificates through `apt`,
  then installs every available package from `packages/debian.txt`.
- **WSL:** detects WSL automatically and uses the Debian/Ubuntu installer when
  the distribution provides `apt-get`.

Linux package availability varies by distribution release. Optional tools that
are absent from the configured apt repositories are reported and skipped; the
shell configuration has fallbacks for those tools. On WSL, this installs the
shell setup inside the Linux distribution. A terminal application installed on
Windows must still be configured on the Windows side.

---

## 🧪 Platforms Tested

| Platform      | Status             | Notes                                                                    |
| ------------- | ------------------ | ------------------------------------------------------------------------ |
| macOS         | Tested             | Primary setup; installs and uses Homebrew.                               |
| Debian/Ubuntu | Installer included | Uses `apt`; availability of optional packages depends on distro release. |
| WSL           | Installer included | Supports Debian/Ubuntu WSL distributions that provide `apt-get`.         |
| Other Linux   | Unsupported        | The installer exits with a clear message instead of guessing.           |

---

## 🔁 Sync Workflow

After changing config on one machine:

```sh
git add .
git commit -m "Update terminal setup"
git push
```

On another machine:

```sh
git pull
./scripts/update.sh
```

`update.sh` pulls the repo, re-applies the symlinks, and refreshes Oh My Zsh plugin repos.

### Startup update notification

New terminal sessions do a quiet, throttled check to see whether this dotfiles
checkout is behind its configured Git remote. It does not pull, install,
refresh plugins, or change the repo.

If the cached check says an update is available, the shell prints a short
reminder to run:

```sh
./scripts/update.sh
```

Network, remote, and auth errors stay silent. The default check interval is six
hours, and the cache lives under:

```text
${XDG_CACHE_HOME:-$HOME/.cache}/itis-dotfiles/update-check
```

Local controls can go in `~/.zshrc.local`:

```zsh
# Disable the startup check.
ITIS_DOTFILES_UPDATE_CHECK=0

# Check every 12 hours.
ITIS_DOTFILES_UPDATE_CHECK_SECONDS=43200
```

Oh My Zsh plugin repos are not checked automatically at startup. They are
refreshed by the manual `./scripts/update.sh` workflow.

---

## 🔒 Local Overrides

Machine-specific settings stay out of Git. These files are loaded when present:

- `~/.zshrc.local`
- `~/.zprofile.local`
- `~/.gitconfig.local`

Use them for private aliases, work-only paths, tokens, secrets, or anything that should not travel to every machine.

---

## 📝 Notes

- This repo currently follows my real setup first and generalizes second.
- The gallery uses a real Fastfetch screenshot plus lightweight SVG previews stored in [`assets/screenshots`](assets/screenshots).
- The live config is not changed just because the repo exists; use `./install.sh`
  on a new machine or `./scripts/apply.sh` to refresh an existing installation.

[Back to top](#top)
