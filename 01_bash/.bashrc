# ~/.bashrc — personal, portable Bash configuration

# ---------------------------------------------------------------------------
# Environment variables — Bash is the only owner of these values.
# ---------------------------------------------------------------------------
# General
export EDITOR="${EDITOR:-vim}"
export VISUAL="${VISUAL:-$EDITOR}"
export TOOLS_HOME="${TOOLS_HOME:-$HOME/01_tools}"
export CARGO_HOME="${CARGO_HOME:-$TOOLS_HOME/rust}"
export RUSTUP_HOME="${RUSTUP_HOME:-$TOOLS_HOME/rust/lib/rustup}"
# GOPATH is required by the Go toolchain.
export GOPATH="${GOPATH:-$TOOLS_HOME/go}"

# Projects — change only these variables for a new machine.
export PROJECTS_HOME="${PROJECTS_HOME:-$HOME/projects}"
export SCRIPTS_HOME="${SCRIPTS_HOME:-$HOME/02_scripts}"
export SCRATCH_HOME="${SCRATCH_HOME:-$HOME/03_scratch}"
export DOWNLOADS_HOME="${DOWNLOADS_HOME:-$HOME/04_downloads}"

# Project-relative paths below are derived from the two home variables above.

# Project-relative locations used by the navigation shortcuts below.
cpu_dv_dir="dv/env/Subsystems/cpu"

# Helpers and tool paths
# ---------------------------------------------------------------------------
path_prepend() {
  [ -d "$1" ] || return 0
  case ":${PATH:-}:" in
    *":$1:"*) ;;
    *) PATH="$1${PATH:+:$PATH}" ;;
  esac
}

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

source_if_readable "$HOME/.config/personal-vault/company_env.sh"

path_prepend "$TOOLS_HOME/screen/bin"
path_prepend "$TOOLS_HOME/git/bin"
path_prepend "$TOOLS_HOME/vim/bin"
path_prepend "$TOOLS_HOME/ctags/bin"
path_prepend "$TOOLS_HOME/fzf/bin"
path_prepend "$TOOLS_HOME/ripgrep/bin"
path_prepend "$TOOLS_HOME/python/bin"
path_prepend "$CARGO_HOME/bin"
path_prepend "$TOOLS_HOME/go/bin"
path_prepend "$TOOLS_HOME/verible/bin"
path_prepend "$TOOLS_HOME/shellcheck/bin"
path_prepend "$TOOLS_HOME/eza/bin"
path_prepend "$TOOLS_HOME/fd/bin"
path_prepend "$TOOLS_HOME/tmux/bin"
export PATH

# Keep user-local tools and the company environment available to batch shells.
# The settings below apply only to interactive sessions.
[[ $- == *i* ]] || return

# ---------------------------------------------------------------------------
# Shell behaviour and optional integrations
# ---------------------------------------------------------------------------
shopt -s autocd
set -o noclobber
HISTSIZE=6000
HISTFILESIZE=12000

if ! shopt -oq posix; then
  source_if_readable "$TOOLS_HOME/bash_completion/share/bash-completion/bash_completion"
fi

# Avoid Ctrl-S freezing an interactive terminal; harmless when unavailable.
if [ -t 0 ]; then
  stty -ixon 2>/dev/null || true
fi
bind 'set completion-ignore-case on'

# Display a shallow tree only when explicitly requested in a Screen pane.
if [[ "${SCREEN_TREE_PANE:-}" == "1" ]] && command -v tree >/dev/null 2>&1; then
  clear
  tree -C -L 2
fi
_BLACK=$(tput setaf 0)
_RED=$(tput setaf 1)
_GREEN=$(tput setaf 2)
_YELLOW=$(tput setaf 3)
_BLUE=$(tput setaf 4)
_MAGENTA=$(tput setaf 5)
_CYAN=$(tput setaf 6)
_WHITE=$(tput setaf 7)
_RESET=$(tput sgr0)
_BOLD=$(tput bold)

export PS1="\[${_YELLOW}\]*•.¸♡ SENDRI ♡¸.•* \[${_RED}\]IS HERE \[${_BLUE}\](ﾉ◕ヮ◕)ﾉ*:･ﾟ✧ ✧ﾟ･: *ヽ(◕ヮ◕ヽ)\n\[${_RED}\]( ╬◣ 益◢  )┌∩┐-=≡≡卍 \[${_GREEN}\]\w/\n\[${_MAGENTA}\](づ｡◕‿‿◕｡)づ \[${_GREEN}\]\W \[${_MAGENTA}\]»»——⍟——► \[${_RESET}\]"
export PS2="continue-> "
# ---------------------------------------------------------------------------
# General configuration shortcuts
# ---------------------------------------------------------------------------
edit_vimrc()      { openVim "$HOME/.vimrc"; }
edit_inputrc()    { openVim "$HOME/.inputrc"; }
edit_fzf_config() { openVim "$HOME/.fzf.bash"; }
edit_cshrc()      { openVim "$HOME/.cshrc"; }
edit_bashrc()     { openVim "$HOME/.bashrc"; }
edit_gitconfig()  { openVim "$HOME/.gitconfig"; }
edit_screenrc()   { openVim "$HOME/.screenrc"; }

z() {
  if test -d "$1"; then
    cd "$1" && listDir;
  elif test -f "$1"; then
    cd "$(dirname $1)" && listDir;
  else
    zloc=$(find . -maxdepth 1 -name "*$1*")
    ztotal=$(find . -maxdepth 1 -name "*$1*" | wc -l)
    echo $ztotal
    if [ $ztotal -eq 1 ]; then
      cd "$zloc" && listDir;
    elif [ $ztotal -eq 0 ]; then
      cd $(pwd)
    else
      cd "$(find . -maxdepth 1 -name "*$1*" | fzf --reverse --height 80% --preview 'eza --icons --grid --classify --color=always --sort=Name --group-directories-first -TL=1 $(dirname {})' --preview-window=right:40% --height 80%)" && listDir;
    fi
  fi
}
openVim() { "$SCRIPTS_HOME/vim_open.sh" "$@"; }
goHome()  { z "$HOME"; }
goTools() { z "$TOOLS_HOME"; }
screenList()   { screen -ls; }
screenAttach() { screen -x -r "$1"; }
screenStart()  { screen -S "$1" -c "$HOME/.screenrc"; }
screenStop()   { screen -X -S "$1" quit; }
gitPatch()     { git format-patch "$@"; }
gitConflicts() { git diff --name-only --diff-filter=U; }
gitResetHard() {
  if [ $# -eq 0 ]; then
    git reset --hard
  else
    git reset --hard "$1"
  fi
}
gitRestoreAll() { git restore --staged "$@" && git restore "$@" && git status; }
gitStatus()      { git status; }
gitLog()         { git log-brief "$@"; }

# ---------------------------------------------------------------------------
# Project shortcuts — these consume only the exported values above.
# ---------------------------------------------------------------------------
cproj() {
  if [ -n "${1:-}" ]; then
    cd "$PROJECTS_HOME/$1"
  else
    cd "$PROJECTS_HOME"
  fi
}

cscripts() {
  cd "$SCRIPTS_HOME"
}

if command -v vl >/dev/null 2>&1; then
  MAIN="$(vl printenv VL_PROJECT_ROOT 2>/dev/null)"
fi
verdicover() {
  input_path=$1
  shift
  if [[ "$input_path" == *.vdb* ]]; then
    vdb_file="$input_path"
  else
    vdb_file=$(fd --glob *.vdb "$input_path")
  fi
  vl fet verdicov +fet.verdicov.covdir="$vdb_file" $@ &
}

verdi() {
  bsub -q interactive -R "span[hosts=1] rusage[mem=16000]" -Is vl fet debugwaves +waves.verdi +verdi.extra_args="-rcFile $HOME/novas.rc -ssv -ssy -ssz" +fet.run_dir=$1 +waves.run_dir=$1 +verdi.fast=1;
}


goWork()    { z "$PROJECTS_HOME"; }

# SEQUIOA
sq() {
  if (( $# == 0 )); then
    z "$SQ_WORK_HOME/sq_fe_1"; MAIN=$(vl printenv VL_PROJECT_ROOT); is_git=1;
  else
    z "$SQ_WORK_HOME/sq_fe_$1"; MAIN=$(vl printenv VL_PROJECT_ROOT); is_git=1;
  fi
}
main()           { z "$(vl printenv VL_PROJECT_ROOT)"; }

tt() {
  if  test -d "$1"; then
    if [[ $1 == *"run"*"dir"* ]]; then
      tree -I '*flex*|run.log.*' -fL 1 --dirsfirst "$1"
    else
      tree -I '*flex*|run.log.*' -fL 3 --dirsfirst "$1"
    fi
  else
    if [[ $(dirname $1) == *"run"*"dir"* ]]; then
      tree -I '*flex*|run.log.*' -fL 1 --dirsfirst "$(dirname "$1")"
    else
      tree -I '*flex*|run.log.*' -fL 3 --dirsfirst "$(dirname "$1")"
    fi
  fi

}
listDir() {
  if ! command -v eza >/dev/null 2>&1; then
    command ls -la -- "$PWD"
    return
  fi
  local file_count
  file_count=$(command ls -1q "$PWD" | wc -l)
  if [[ "$PWD" == "$HOME/.dotfiles"* ]]; then
    eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first -l -a "$PWD"
  else
    if [ $file_count -le 40  ]
    then
      eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first -lg "$PWD"
    else
      eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first "$PWD"
    fi
  fi
}
export -f listDir

vd() {
  filename=$1
  if [ $# -eq 1 ]; then
    vimdiff $1 $(basename $1)
  else
    vimdiff $@
  fi
}

v() { vim -O "$@"; }

bj()                    { bjobs -w $@; }
bundle()                { z $HOME/.vim/bundle/ $@; }
c()                     { clear; listDir "$@"; }
fdg()                   { fd -g "*$1*" ${@:2}; }
gl()                    { readlink -f $@; }
gwc()                   { grep -niE --color=always $@; }
gz()                    { tar -xvf $@; }
libtree()               { libtree -p $@; }
mem()                   { du -sh $@; }
py()                    { python3 "$@"; }

alias cc="cd - && ll"
alias gr="rg --glob !tags --no-heading"
alias gri="rg --glob !tags --ignore-case --no-heading"
alias head="head -n 20"
alias ll="listDir"

alias gohome='goHome'
alias gotools='goTools'
alias openvim='openVim'
alias listdir='listDir'
if command -v eza >/dev/null 2>&1; then
  alias la="eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first -l -a"
  alias ld="eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first -l -d */"
  alias ls="eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first"
  alias lt="eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first -l --sort=newest"
  alias lx="eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first -lX"
else
  alias la='ls -la'
  alias ld='ls -ld */'
  alias lt='ls -lt'
  alias lx='ls -lX'
fi
alias mkdir="mkdir -p"
alias mv=" mv -i"
alias rm="rm -I"  # safer: ask once before removing many files
alias tail="tail -n 25"
show_lines() { "$SCRIPTS_HOME/show_lines.sh" "$@"; }
vimManager() { z $HOME/.vim; }
f() {
  FZF_F_CMD="fzf --reverse --height 80% --preview-window=right:40% --height 80%"
  where="$@"
  if [[ "$where" == "tbcpuThinhl" ]]; then
    open_f=$(find "$MAIN/$cpu_tb_dir" -type f | $FZF_F_CMD)
  elif [[ "$where" == "dvcpuThinhl" ]]; then
    open_f=$(find "$MAIN/$cpu_dv_dir" -type f | $FZF_F_CMD)
  elif [[ "$where" == "svcpuThinhl" ]]; then
    open_f=$(find "$MAIN/$cpu_sv_dir" -type f | $FZF_F_CMD)
  fi
  v $open_f
}
complete -W "tbcpuThinhl svcpuThinhl dvcpuThinhl" f
alias chatgpt="bsub -q interactive -Is codex --model gpt-5.6-terra"
