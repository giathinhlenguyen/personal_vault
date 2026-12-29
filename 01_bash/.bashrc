# ~/.bashrc — personal, portable Bash configuration

# ---------------------------------------------------------------------------
# Environment — available to interactive and batch Bash shells.
# ---------------------------------------------------------------------------
export EDITOR="${EDITOR:-vim}"
export VISUAL="${VISUAL:-$EDITOR}"

# Personal directories — change these values for a new machine.
export PROJECTS_HOME="${PROJECTS_HOME:-$HOME/projects}"
export TOOLS_HOME="${TOOLS_HOME:-$HOME/01_tools}"
export SCRIPTS_HOME="${SCRIPTS_HOME:-$HOME/02_scripts}"
export SCRATCH_HOME="${SCRATCH_HOME:-$HOME/03_scratch}"
export DOWNLOADS_HOME="${DOWNLOADS_HOME:-$HOME/04_downloads}"

# Toolchain homes. GOPATH is the standard Go variable, not a user directory.
export CARGO_HOME="${CARGO_HOME:-$TOOLS_HOME/rust}"
export RUSTUP_HOME="${RUSTUP_HOME:-$TOOLS_HOME/rust/lib/rustup}"
export GOPATH="${GOPATH:-$TOOLS_HOME/go}"

# ---------------------------------------------------------------------------
# Setup helpers — needed before loading the local company profile.
# ---------------------------------------------------------------------------
path_prepend() {
  [ -d "$1" ] || return 0
  case ":${PATH:-}:" in
    *":$1:"*) ;;
    *) PATH="$1${PATH:+:$PATH}" ;;
  esac
}

# Add an existing directory at the lowest PATH priority without duplicates.
path_append() {
  [ -d "$1" ] || return 0
  case ":${PATH:-}:" in
    *":$1:"*) ;;
    *) PATH="${PATH:+$PATH:}$1" ;;
  esac
}

source_if_readable() {
  [ -r "$1" ] && . "$1"
}

# Keep company paths, licenses, and internal setup outside this vault.
source_if_readable "$HOME/.config/personal-vault/company_env.sh"

# Default only; the local company profile may override this relative path.
: "${cpu_dv_dir:=dv/env/Subsystems/cpu}"

# Tool paths, from lowest to highest precedence. path_prepend means the last
# call wins, so GNU Screen deliberately has the highest user-tool priority.
path_prepend "$TOOLS_HOME/fd/bin"
path_prepend "$TOOLS_HOME/eza/bin"
path_prepend "$TOOLS_HOME/shellcheck/bin"
path_prepend "$TOOLS_HOME/verible/bin"
path_prepend "$TOOLS_HOME/go/bin"
path_prepend "$CARGO_HOME/bin"
path_prepend "$TOOLS_HOME/python/bin"
path_prepend "$TOOLS_HOME/ripgrep/bin"
path_prepend "$TOOLS_HOME/fzf/bin"
path_prepend "$TOOLS_HOME/ctags/bin"
path_prepend "$TOOLS_HOME/vim/bin"
path_prepend "$TOOLS_HOME/git/bin"
path_prepend "$TOOLS_HOME/screen/bin"
export PATH

# The rest is interactive-only.
[[ $- == *i* ]] || return

# ---------------------------------------------------------------------------
# Shell behaviour, history, completion, and Readline.
# ---------------------------------------------------------------------------
shopt -s autocd
set -o noclobber
HISTSIZE=6000
HISTFILESIZE=12000

# .inputrc is the only owner of Readline options and key bindings.
export INPUTRC="${INPUTRC:-$HOME/.inputrc}"

if ! shopt -oq posix; then
  source_if_readable "$TOOLS_HOME/bash_completion/share/bash-completion/bash_completion"
fi

# Avoid Ctrl-S freezing an interactive terminal; harmless when unavailable.
if [ -t 0 ]; then
  stty -ixon 2>/dev/null || true
fi

# Display a shallow tree only when explicitly requested in a Screen pane.
if [[ "${SCREEN_TREE_PANE:-}" == "1" ]] && command -v tree >/dev/null 2>&1; then
  clear
  tree -C -L 2
fi

# ---------------------------------------------------------------------------
# Prompt — fall back cleanly when TERM or tput is unavailable.
# ---------------------------------------------------------------------------
if [[ -n "${TERM:-}" && "$TERM" != "dumb" ]] &&
    command -v tput >/dev/null 2>&1 &&
    tput sgr0 >/dev/null 2>&1; then
  _yellow=$(tput setaf 3)
  _red=$(tput setaf 1)
  _green=$(tput setaf 2)
  _blue=$(tput setaf 4)
  _magenta=$(tput setaf 5)
  _reset=$(tput sgr0)
else
  _yellow=
  _red=
  _green=
  _blue=
  _magenta=
  _reset=
fi

PS1="\[${_yellow}\]*•.¸♡ SENDRI ♡¸.•* \[${_red}\]IS HERE \[${_blue}\](ﾉ◕ヮ◕)ﾉ*:･ﾟ✧ ✧ﾟ･: *ヽ(◕ヮ◕ヽ)\n\[${_red}\]( ╬◣ 益◢  )┌∩┐-=≡≡卍 \[${_green}\]\w/\n\[${_magenta}\](づ｡◕‿‿◕｡)づ \[${_green}\]\W \[${_magenta}\]»»——⍟——► \[${_reset}\]"
PS2="continue-> "
unset _yellow _red _green _blue _magenta _reset

# ---------------------------------------------------------------------------
# Generic helpers.
# ---------------------------------------------------------------------------
listDir() {
  local count

  if ! command -v eza >/dev/null 2>&1; then
    command ls -la -- "$PWD"
    return
  fi

  count=$(command ls -1A -- "$PWD" | wc -l)
  if [[ "$PWD" == "$HOME/.dotfiles"* ]]; then
    eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always \
      --sort=Name --group-directories-first -l -a "$PWD"
  elif (( count <= 40 )); then
    eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always \
      --sort=Name --group-directories-first -l -g "$PWD"
  else
    eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always \
      --sort=Name --group-directories-first "$PWD"
  fi
}
export -f listDir

openVim() {
  "$SCRIPTS_HOME/vim_open.sh" "$@"
}

z() {
  local query match selected
  local -a matches

  query=${1:-}
  if [[ -z "$query" ]]; then
    listDir
    return
  fi

  if [[ -d "$query" ]]; then
    cd -- "$query" && listDir
    return
  fi

  if [[ -f "$query" ]]; then
    cd -- "$(dirname -- "$query")" && listDir
    return
  fi

  while IFS= read -r -d '' match; do
    matches+=("$match")
  done < <(find . -maxdepth 1 -mindepth 1 -name "*$query*" -print0)

  case ${#matches[@]} in
    0)
      printf 'z: no entry matching %q\n' "$query" >&2
      return 1
      ;;
    1)
      cd -- "${matches[0]}" && listDir
      ;;
    *)
      if ! command -v fzf >/dev/null 2>&1; then
        printf '%s\n' "${matches[@]}" >&2
        printf 'z: install fzf or use a more specific path\n' >&2
        return 127
      fi
      selected=$(printf '%s\n' "${matches[@]}" |
        fzf --reverse --height 80% --preview-window=right:40% \
          --preview 'eza --icons --grid --classify --color=always --sort=Name --group-directories-first -TL=1 "$(dirname -- {})"')
      [[ -n "$selected" ]] || return 130
      cd -- "$selected" && listDir
      ;;
  esac
}

# Configuration files.
edit_vimrc()      { openVim "$HOME/.vimrc"; }
edit_inputrc()    { openVim "$HOME/.inputrc"; }
edit_fzf_config() { openVim "$HOME/.fzf.bash"; }
edit_cshrc()      { openVim "$HOME/.cshrc"; }
edit_bashrc()     { openVim "$HOME/.bashrc"; }
edit_gitconfig()  { openVim "$HOME/.gitconfig"; }
edit_screenrc()   { openVim "$HOME/.screenrc"; }

# Personal navigation and editor helpers.
goHome()  { z "$HOME"; }
goTools() { z "$TOOLS_HOME"; }
goWork()  { z "$PROJECTS_HOME"; }
cproj() {
  if [[ -n "${1:-}" ]]; then
    cd -- "$PROJECTS_HOME/$1"
  else
    cd -- "$PROJECTS_HOME"
  fi
}
cscripts()   { cd -- "$SCRIPTS_HOME"; }
vimManager() { z "$HOME/.vim"; }

v()  { vim -O "$@"; }
vd() {
  if (( $# == 1 )); then
    vimdiff -- "$1" "$(basename -- "$1")"
  else
    vimdiff -- "$@"
  fi
}
bundle()     { z "$HOME/.vim/bundle"; }
c()          { clear; listDir "$@"; }
fdg() {
  local query
  query=${1:?usage: fdg <name> [path ...]}
  shift
  fd -g "*$query*" "$@"
}
gl()         { readlink -f "$@"; }
gwc()        { grep -niE --color=always "$@"; }
gz()         { tar -xvf "$@"; }
libtree()    { libtree -p "$@"; }
mem()        { du -sh "$@"; }
py()         { python3 "$@"; }
show_lines() { "$SCRIPTS_HOME/show_lines.sh" "$@"; }

# Screen and Git helpers.
screenList()   { screen -ls; }
screenAttach() { screen -x -r "$1"; }
screenStart()  { screen -S "$1" -c "$HOME/.screenrc"; }
screenStop()   { screen -X -S "$1" quit; }
gitPatch()     { git format-patch "$@"; }
gitConflicts() { git diff --name-only --diff-filter=U; }
gitResetHard() {
  if (( $# == 0 )); then
    git reset --hard
  else
    git reset --hard "$1"
  fi
}
gitRestoreAll() { git restore --staged "$@" && git restore "$@" && git status; }
gitStatus()     { git status; }
gitLog()        { git log-brief "$@"; }

# ---------------------------------------------------------------------------
# Aliases — all lower-case aliases remain available for fast typing.
# ---------------------------------------------------------------------------
alias cc='cd - && ll'
alias gr='rg --glob !tags --no-heading'
alias gri='rg --glob !tags --ignore-case --no-heading'
alias head='head -n 20'
alias ll='listDir'
alias gohome='goHome'
alias gotools='goTools'
alias openvim='openVim'
alias listdir='listDir'
alias mkdir='mkdir -p'
alias mv='mv -i'
alias rm='rm -I'
alias tail='tail -n 25'

if command -v eza >/dev/null 2>&1; then
  alias la='eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first -l -a'
  alias ld='eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first -l -d */'
  alias ls='eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first'
  alias lt='eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first -l --sort=newest'
  alias lx='eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first -lX'
else
  alias la='ls -la'
  alias ld='ls -ld */'
  alias lt='ls -lt'
  alias lx='ls -lX'
fi

# ---------------------------------------------------------------------------
# Company/project reference helpers — keep them for later use.
# Configure paths in ~/.config/personal-vault/company_env.sh.
# ---------------------------------------------------------------------------
# Preserve the project root expected by the retained pick_file helper.
if command -v vl >/dev/null 2>&1; then
  MAIN=$(vl printenv VL_PROJECT_ROOT 2>/dev/null)
fi

verdicover() {
  local input_path vdb_file

  if (( $# == 0 )); then
    printf 'usage: verdicover <run-dir|vdb> [extra verdicov arguments]\n' >&2
    return 2
  fi
  if ! command -v vl >/dev/null 2>&1 || ! command -v fd >/dev/null 2>&1; then
    printf 'verdicover: requires vl and fd\n' >&2
    return 127
  fi

  input_path=$1
  shift
  if [[ "$input_path" == *.vdb* ]]; then
    vdb_file=$input_path
  else
    vdb_file=$(fd --glob '*.vdb' "$input_path" | head -n 1)
  fi
  if [[ -z "$vdb_file" ]]; then
    printf 'verdicover: no .vdb found below %s\n' "$input_path" >&2
    return 1
  fi

  vl fet verdicov "+fet.verdicov.covdir=$vdb_file" "$@" &
}

verdi() {
  local run_dir

  run_dir=${1:?usage: verdi <run-dir> [extra arguments]}
  shift
  if ! command -v bsub >/dev/null 2>&1 || ! command -v vl >/dev/null 2>&1; then
    printf 'verdi: requires bsub and vl\n' >&2
    return 127
  fi

  bsub -q interactive -R 'span[hosts=1] rusage[mem=16000]' -Is \
    vl fet debugwaves +waves.verdi \
    '+verdi.extra_args=-rcFile '"$HOME"'/novas.rc -ssv -ssy -ssz' \
    "+fet.run_dir=$run_dir" "+waves.run_dir=$run_dir" +verdi.fast=1 "$@"
}

sq() {
  local index root

  [[ -n "${SQ_WORK_HOME:-}" ]] || {
    printf 'sq: SQ_WORK_HOME is not configured\n' >&2
    return 2
  }
  index=${1:-1}
  z "$SQ_WORK_HOME/sq_fe_$index" || return
  if command -v vl >/dev/null 2>&1; then
    root=$(vl printenv VL_PROJECT_ROOT 2>/dev/null)
    [[ -n "$root" ]] && MAIN=$root
  fi
  is_git=1
}

main() {
  local root

  if ! command -v vl >/dev/null 2>&1; then
    printf 'main: requires vl\n' >&2
    return 127
  fi
  root=$(vl printenv VL_PROJECT_ROOT 2>/dev/null)
  [[ -n "$root" ]] || {
    printf 'main: VL_PROJECT_ROOT is empty\n' >&2
    return 1
  }
  MAIN=$root
  z "$root"
}

tt() {
  local target level

  target=${1:-.}
  if [[ ! -d "$target" ]]; then
    target=$(dirname -- "$target")
  fi
  [[ "$target" == *run*dir* ]] && level=1 || level=3
  if ! command -v tree >/dev/null 2>&1; then
    printf 'tt: tree is not available\n' >&2
    return 127
  fi
  tree -I '*flex*|run.log.*' -f -L "$level" --dirsfirst -- "$target"
}

f() {
  local choice rel_dir root open_file

  choice=${1:-}
  case "$choice" in
    tbcpuThinhl) rel_dir=${cpu_tb_dir:-} ;;
    dvcpuThinhl) rel_dir=${cpu_dv_dir:-} ;;
    svcpuThinhl) rel_dir=${cpu_sv_dir:-} ;;
    *)
      printf 'usage: f {tbcpuThinhl|dvcpuThinhl|svcpuThinhl}\n' >&2
      return 2
      ;;
  esac
  [[ -n "$rel_dir" ]] || {
    printf 'f: path for %s is not configured\n' "$choice" >&2
    return 2
  }
  if ! command -v vl >/dev/null 2>&1 || ! command -v fzf >/dev/null 2>&1; then
    printf 'f: requires vl and fzf\n' >&2
    return 127
  fi

  root=$(vl printenv VL_PROJECT_ROOT 2>/dev/null)
  [[ -n "$root" && -d "$root/$rel_dir" ]] || {
    printf 'f: project path is unavailable: %s/%s\n' "$root" "$rel_dir" >&2
    return 1
  }
  MAIN=$root
  open_file=$(find "$root/$rel_dir" -type f -print |
    fzf --reverse --height 80% --preview-window=right:40%)
  [[ -n "$open_file" ]] || return 130
  v "$open_file"
}
complete -W 'tbcpuThinhl svcpuThinhl dvcpuThinhl' f

bj() { bjobs -w "$@"; }
alias chatgpt='bsub -q interactive -Is codex --model gpt-5.6-terra'
