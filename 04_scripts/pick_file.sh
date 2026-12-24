#!/bin/bash
# Color variables
red='\033[0;31m'
green='\033[0;32m'
yellow='\033[0;33m'
blue='\033[0;34m'
magenta='\033[0;35m'
cyan='\033[0;36m'

# Clear the color after that
clear='\033[0m'

pickList() {
  if command -v eza >/dev/null 2>&1; then
    eza --icons --color=always --sort=Name --group-directories-first -lg "$1"
  else
    command ls -la -- "$1"
  fi
}


if [[ $(pwd) == *"dv/lib/Subsystems"* && $(pwd) != *"dpi/ete_checker"* ]]; then
  if [[ "$is_git" == 1  ]]; then
    subsystem=$(pwd | cut -d'/' -f9)
  else
    subsystem=$(pwd | cut -d'/' -f10)
  fi
  subsystem_upper=${subsystem^^}
  subsystem_relative_path="dv/lib/Subsystems/$subsystem/sv"
  cd $MAIN/$subsystem_relative_path
  echo -e "You're in ${red}$subsystem_upper ${yellow}DV${clear} lib: ${magenta}$MAIN/${blue}$subsystem_relative_path${clear}"
else 
  echo -e "${yellow}Act normal: ${magenta}$(pwd)${clear}"
fi

if [[ $(pwd) == *"dv/env/Subsystems"* && $(pwd) == *"tb"* ]]; then
  if [[ "$is_git" == 1  ]]; then
    subsystem=$(pwd | cut -d'/' -f9)
  else
    subsystem=$(pwd | cut -d'/' -f10)
  fi
  subsystem_relative_path="dv/env/Subsystems/$subsystem/tb"
  cd $MAIN/$subsystem_relative_path
fi

#if [[ $(pwd) ==  *"arm_avp"* ]]; then
#  cd $MAIN/spy
#fi


picker_output=$(find . | fzf --expect enter,ctrl-v,ctrl-f --reverse --height 80% --preview 'if command -v eza >/dev/null 2>&1; then eza --icons --grid --classify --color=always --sort=Name --group-directories-first -TL=1 "$(dirname {})"; else command ls -la -- "$(dirname {})"; fi' --preview-window=right:40% --height 80%)
key_name=$(echo "$picker_output" | awk '{print $1;}')
selected_path=$(echo "$picker_output" | awk '{print $2;}')
file_name=$(basename "$selected_path")
parent_dir=$(dirname "$selected_path")
case "$key_name" in
  enter)
    if [ -d "$selected_path" ]; then
      cd "$selected_path"
      pickList "$selected_path"
    else
      cd "$parent_dir"
      pickList "$parent_dir" | grep --color=always -e "^" -e "$file_name"
      openVim "$file_name"
    fi
  ;;
  ctrl-f)
    if [ -d "$selected_path" ]; then
      cd "$selected_path"
      pickList "$selected_path"
    else 
      cd "$parent_dir"
      pickList "$parent_dir" | grep --color=always -e "^" -e "$file_name"
    fi
  ;;
  ctrl-v)
    echo "$parent_dir" "$file_name"
    tree -fL 1 --dirsfirst "$parent_dir" | grep --color=always -e "^" -e "$file_name"
    openVim "$parent_dir/$file_name"
  ;;
esac
