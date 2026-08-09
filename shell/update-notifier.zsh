# Quietly check whether this dotfiles checkout differs from its Git remote.
function itis_dotfiles_update_notifier() {
  emulate -L zsh
  unsetopt bg_nice

  [[ -o interactive ]] || return 0

  local check_setting="${ITIS_DOTFILES_UPDATE_CHECK:-1}"
  check_setting="${check_setting:l}"
  case "$check_setting" in
    0|false|no|off) return 0 ;;
  esac

  command -v git >/dev/null 2>&1 || return 0
  zmodload zsh/datetime 2>/dev/null || return 0

  local repo="${ITIS_DOTFILES:-}"
  [[ -n "$repo" ]] || return 0
  [[ -d "$repo/.git" || -f "$repo/.git" ]] || return 0

  local branch remote merge_ref local_sha
  branch="$(command git -C "$repo" symbolic-ref --quiet --short HEAD 2>/dev/null)" || return 0
  local_sha="$(command git -C "$repo" rev-parse --verify HEAD 2>/dev/null)" || return 0

  remote="$(command git -C "$repo" config --get "branch.${branch}.remote" 2>/dev/null)"
  [[ -n "$remote" ]] || remote="origin"
  command git -C "$repo" remote get-url "$remote" >/dev/null 2>&1 || return 0

  merge_ref="$(command git -C "$repo" config --get "branch.${branch}.merge" 2>/dev/null)"
  [[ -n "$merge_ref" ]] || merge_ref="refs/heads/$branch"

  local throttle="${ITIS_DOTFILES_UPDATE_CHECK_SECONDS:-21600}"
  [[ "$throttle" == <-> ]] || throttle=21600

  local cache_root="${XDG_CACHE_HOME:-$HOME/.cache}"
  local cache_dir="$cache_root/itis-dotfiles/update-check"
  local now="$EPOCHSECONDS"
  local last_check cached_status cached_branch cached_local_sha

  [[ -r "$cache_dir/last-check" ]] && last_check="$(<"$cache_dir/last-check")"
  [[ -r "$cache_dir/status" ]] && cached_status="$(<"$cache_dir/status")"
  [[ -r "$cache_dir/branch" ]] && cached_branch="$(<"$cache_dir/branch")"
  [[ -r "$cache_dir/local-sha" ]] && cached_local_sha="$(<"$cache_dir/local-sha")"

  local cache_fresh=0
  if [[ "$last_check" == <-> ]] && (( now - last_check < throttle )); then
    cache_fresh=1
  fi

  if (( cache_fresh )) && [[ "$cached_status" == "available" && "$cached_branch" == "$branch" && "$cached_local_sha" == "$local_sha" ]]; then
    print -r -- "dotfiles: update available. Run: cd ${(q)repo} && ./scripts/update.sh (also refreshes Oh My Zsh plugins)."
  fi

  (( cache_fresh )) && return 0

  mkdir -p "$cache_dir" 2>/dev/null || return 0

  local lock_dir="$cache_dir/check.lock"
  mkdir "$lock_dir" 2>/dev/null || return 0

  (
    emulate -L zsh
    trap 'rmdir "$lock_dir" 2>/dev/null || true' EXIT HUP INT TERM

    local remote_line remote_sha refresh_status="unknown"
    remote_line="$(GIT_TERMINAL_PROMPT=0 GIT_SSH_COMMAND="${GIT_SSH_COMMAND:-ssh -o BatchMode=yes}" command git -C "$repo" ls-remote --exit-code "$remote" "$merge_ref" 2>/dev/null)" || remote_line=""

    if [[ -n "$remote_line" ]]; then
      remote_line="${remote_line%%$'\n'*}"
      remote_sha="${remote_line%%$'\t'*}"
      remote_sha="${remote_sha%% *}"

      if [[ -n "$remote_sha" ]]; then
        if [[ "$remote_sha" == "$local_sha" ]]; then
          refresh_status="current"
        elif command git -C "$repo" cat-file -e "$remote_sha^{commit}" 2>/dev/null; then
          if command git -C "$repo" merge-base --is-ancestor "$local_sha" "$remote_sha" 2>/dev/null; then
            refresh_status="available"
          fi
        else
          refresh_status="available"
        fi
      fi
    fi

    {
      print -r -- "$now" >| "$cache_dir/last-check"
      print -r -- "$refresh_status" >| "$cache_dir/status"
      print -r -- "$branch" >| "$cache_dir/branch"
      print -r -- "$local_sha" >| "$cache_dir/local-sha"
      print -r -- "$remote_sha" >| "$cache_dir/remote-sha"
    } 2>/dev/null
  ) &!
}

itis_dotfiles_update_notifier
unfunction itis_dotfiles_update_notifier
