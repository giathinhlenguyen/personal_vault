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


tmp_fzf_thinhl_output=$(find . | fzf --expect enter,ctrl-v,ctrl-f --reverse --height 80% --preview 'exa --icons --grid --classify --color=always --sort=Name --group-directories-first -TL=1 $(dirname {})' --preview-window=right:40% --height 80%)
#key_press=$(head -n1 <<< echo $tmp_fzf_thinhl_output | awk '{print $1;}')
key_press=$(echo $tmp_fzf_thinhl_output | awk '{print $1;}')
path_to_file=$(echo $tmp_fzf_thinhl_output | awk '{print $2;}')
#path_to_file=$(head -n1 <<< echo $tmp_fzf_thinhl_output | awk '{print $2;}')
file_name=$(echo $path_to_file | awk -F'/' '{print $NF}')
parrent_dir=$(dirname $path_to_file)
case "$key_press" in
  enter)
    if [ -d "$path_to_file" ]; then
      cd "$path_to_file"
      exa --icons --color=always --sort=Name --group-directories-first -lg
    else
      cd "$parrent_dir"
      exa --icons --color=always --sort=Name --group-directories-first -lg | grep --color=always -e "^" -e "$file_name"
      drop "$file_name"
    fi
  ;;
  ctrl-f)
    if [ -d "$path_to_file" ]; then
      cd "$path_to_file"
      exa --icons --color=always --sort=Name --group-directories-first -lg
    else 
      cd "$parrent_dir"
      exa --icons --color=always --sort=Name --group-directories-first -lg | grep --color=always -e "^" -e "$file_name"
    fi
  ;;
  ctrl-v)
    echo $parrent_dir $file_name
    tree -fL 1  --dirsfirst $parrent_dir | grep --color=always -e "^" -e "$file_name"
    drop "$parrent_dir/$file_name"
  ;;
esac
