#!/usr/bin/env bash

set -euo pipefail

base_home=${1:-"$HOME"}
projects_home=${PROJECTS_HOME:-"$base_home/projects"}
tools_home=${TOOLS_HOME:-"$base_home/01_tools"}
scripts_home=${SCRIPTS_HOME:-"$base_home/02_scripts"}
scratch_home=${SCRATCH_HOME:-"$base_home/03_scratch"}
downloads_home=${DOWNLOADS_HOME:-"$base_home/04_downloads"}
tools=(screen git vim bash_completion ctags fzf ripgrep python rust go verible shellcheck eza fd tmux)

mkdir -p \
  "$projects_home" \
  "$tools_home" \
  "$scripts_home" \
  "$scratch_home" \
  "$downloads_home"

for tool in "${tools[@]}"; do
  mkdir -p "$tools_home/$tool/bin" "$tools_home/$tool/lib" "$tools_home/$tool/src"
done

printf 'Created personal directories for: %s\n' "$base_home"
