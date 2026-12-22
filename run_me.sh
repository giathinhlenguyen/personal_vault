#!/usr/bin/env bash
# Install or undo this Bash/Vim configuration bundle.
set -euo pipefail

SOURCE_ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
TARGETS=(.bashrc .bash_profile .bash_logout .inputrc .vimrc)

usage() {
  cat <<'EOF'
Run this script without arguments:
  ./run_me.sh

Choose 1 to install the configuration or 2 to restore the backup.
EOF
}

confirm() {
  local answer
  read -r -p "$1 [y/N] " answer
  [[ $answer =~ ^[Yy]([Ee][Ss])?$ ]]
}

master_path() {
  local requested=${1:-}
  if [[ -z $requested ]]; then
    read -r -p 'Dotfiles path (where bash/, vim/, and run_me.sh are kept): ' requested
  fi
  [[ -n $requested ]] || { echo 'A dotfiles path is required.' >&2; exit 1; }
  mkdir -p -- "$requested"
  cd -- "$requested" && pwd -P
}

backup_target() {
  local target=$1 backup_dir=$2 name=${1##*/} resolved_target
  if [[ -L $target ]]; then
    # Keep the link and its target content. A link alone is not a usable
    # backup if its target is later modified.
    cp -a -- "$target" "$backup_dir/$name"
    resolved_target=$(readlink -f -- "$target" 2>/dev/null || true)
    if [[ -n $resolved_target && -f $resolved_target ]]; then
      cp -a -- "$resolved_target" "$backup_dir/$name.target"
      printf '%s\n' "$resolved_target" >"$backup_dir/$name.target-path"
    fi
  elif [[ -e $target ]]; then
    cp -a -- "$target" "$backup_dir/$name"
  fi
}

backup_bundle() {
  local master=$1 backup_dir=$2 item
  mkdir -p -- "$backup_dir/bundle"
  for item in bash vim run_me.sh; do
    if [[ -e "$master/$item" || -L "$master/$item" ]]; then
      cp -a -- "$master/$item" "$backup_dir/bundle/$item"
    fi
  done
}

preserve_legacy_aliases() {
  local master=$1 backup_dir=$2 legacy_source='' resolved_source current_alias
  current_alias=$(readlink -f -- "$SOURCE_ROOT/bash/aliases.bash" 2>/dev/null || true)

  if [[ -r "$HOME/.aliases.bash" ]]; then
    resolved_source=$(readlink -f -- "$HOME/.aliases.bash" 2>/dev/null || true)
    if [[ -n $resolved_source && $resolved_source != "$current_alias" ]]; then
      legacy_source=$HOME/.aliases.bash
    fi
  fi
  if [[ -z $legacy_source && -r "$master/bash/legacy_aliases.bash" ]]; then
    legacy_source=$master/bash/legacy_aliases.bash
  fi

  if [[ -n $legacy_source ]]; then
    cp -aL -- "$legacy_source" "$backup_dir/legacy_aliases.bash"
  fi
}

preserve_legacy_vimrc() {
  local master=$1 backup_dir=$2 vimrc_source=''

  # A managed loader is not the user's original Vim configuration. Otherwise,
  # retain the exact existing file, following a symlink when necessary.
  if [[ -r "$HOME/.vimrc" ]] && ! grep -q '^" Managed by run_me.sh$' "$HOME/.vimrc"; then
    vimrc_source=$HOME/.vimrc
  elif [[ -r "$master/vim/legacy_vimrc.vim" ]]; then
    vimrc_source=$master/vim/legacy_vimrc.vim
  fi

  if [[ -n $vimrc_source ]]; then
    cp -aL -- "$vimrc_source" "$backup_dir/legacy_vimrc.vim"
  fi
}

copy_latest_bundle() {
  local master=$1
  [[ -d "$SOURCE_ROOT/bash" && -d "$SOURCE_ROOT/vim" && -f "$SOURCE_ROOT/run_me.sh" ]] || {
    echo 'Source bundle is incomplete: bash/, vim/, and run_me.sh are required.' >&2
    exit 1
  }

  # When run from an already-installed dotfiles path, its files are already the
  # source; only apply the loaders and retain a backup.
  [[ $master == "$SOURCE_ROOT" ]] && return 0

  rm -rf -- "$master/bash" "$master/vim"
  cp -a -- "$SOURCE_ROOT/bash" "$SOURCE_ROOT/vim" "$master/"
  cp -a -- "$SOURCE_ROOT/run_me.sh" "$master/run_me.sh"
  chmod u+x "$master/run_me.sh"
}

write_loaders() {
  local dest=$1 vim_dest vim_escaped name
  vim_dest="$dest/vim"
  vim_escaped=${vim_dest//\'/\'\'}

  # Backups are complete before this function runs. Remove symlinks first so
  # redirection never follows an old dotfile link and overwrites its target.
  for name in "${TARGETS[@]}"; do
    rm -f -- "$HOME/$name"
  done

  cat >"$HOME/.bashrc" <<EOF
# Managed by run_me.sh; configuration directory: $dest
export MY_CONFIG_DIR=$(printf '%q' "$dest/bash")
source "\$MY_CONFIG_DIR/bashrc"
EOF

  cat >"$HOME/.bash_profile" <<EOF
# Managed by run_me.sh; configuration directory: $dest
export MY_CONFIG_DIR=$(printf '%q' "$dest/bash")
source "\$MY_CONFIG_DIR/bash_profile"
EOF

  cat >"$HOME/.bash_logout" <<EOF
# Managed by run_me.sh; configuration directory: $dest
source $(printf '%q' "$dest/bash/bash_logout")
EOF

  ln -sfn -- "$dest/bash/inputrc" "$HOME/.inputrc"

  cat >"$HOME/.vimrc" <<EOF
" Managed by run_me.sh; configuration directory: $dest
let g:thinhl_vim_config_dir = '$vim_escaped'
execute 'source ' . fnameescape(g:thinhl_vim_config_dir . '/init.vim')
EOF
}

install() {
  local master=$1 backup_dir state name
  [[ $master != / ]] || {
    echo 'The filesystem root cannot be used as a dotfiles path.' >&2
    exit 1
  }

  if ! confirm "Update $master with the latest bundle and replace managed files in $HOME?"; then
    echo 'Cancelled.'
    return 0
  fi

  backup_dir=$(mktemp -d "$master/.dotfiles-backup-XXXXXXXX")
  for name in "${TARGETS[@]}"; do
    backup_target "$HOME/$name" "$backup_dir"
  done
  backup_bundle "$master" "$backup_dir"
  preserve_legacy_aliases "$master" "$backup_dir"
  preserve_legacy_vimrc "$master" "$backup_dir"
  copy_latest_bundle "$master"
  if [[ -f "$backup_dir/legacy_aliases.bash" ]]; then
    cp -a -- "$backup_dir/legacy_aliases.bash" "$master/bash/legacy_aliases.bash"
  fi
  if [[ -f "$backup_dir/legacy_vimrc.vim" ]]; then
    cp -a -- "$backup_dir/legacy_vimrc.vim" "$master/vim/legacy_vimrc.vim"
  fi

  state="$master/.dotfiles-install-state"
  {
    printf 'backup_dir=%s\n' "$backup_dir"
    printf 'installed_at=%s\n' "$(date -Iseconds)"
  } >"$state"

  write_loaders "$master"
  echo "Installed latest configuration. Backups are in $backup_dir"
  echo "Open a new shell, or run: source $HOME/.bashrc"
}

undo() {
  local master=$1 state backup_dir name restored_target item
  state="$master/.dotfiles-install-state"
  [[ -r $state ]] || { echo "No installation state found in $master." >&2; exit 1; }
  backup_dir=$(sed -n 's/^backup_dir=//p' "$state")
  [[ -n $backup_dir && -d $backup_dir ]] || { echo 'Backup directory is missing.' >&2; exit 1; }

  if ! confirm "Restore dotfiles from $backup_dir?"; then
    echo 'Cancelled.'
    return 0
  fi

  for name in "${TARGETS[@]}"; do
    if [[ -r "$backup_dir/$name.target-path" && -f "$backup_dir/$name.target" ]]; then
      restored_target=$(<"$backup_dir/$name.target-path")
      rm -f -- "$restored_target"
      cp -a -- "$backup_dir/$name.target" "$restored_target"
    fi
  done

  for name in "${TARGETS[@]}"; do
    rm -f -- "$HOME/$name"
    if [[ -e "$backup_dir/$name" || -L "$backup_dir/$name" ]]; then
      cp -a -- "$backup_dir/$name" "$HOME/$name"
    fi
  done

  for item in bash vim run_me.sh; do
    rm -rf -- "$master/$item"
    if [[ -e "$backup_dir/bundle/$item" || -L "$backup_dir/bundle/$item" ]]; then
      cp -a -- "$backup_dir/bundle/$item" "$master/$item"
    fi
  done
  rm -f -- "$state"
  echo "Undo complete. Your prior dotfiles were restored from $backup_dir"
}

main() {
  local choice master
  if (($#)); then
    usage >&2
    exit 2
  fi

  cat <<'EOF'

Dotfiles setup
  1. Install configuration
  2. Restore a previous backup
  3. Exit
EOF
  read -r -p 'Choose an option [1-3]: ' choice
  case $choice in
    1)
      master=$(master_path)
      install "$master"
      ;;
    2)
      master=$(master_path)
      undo "$master"
      ;;
    3) echo 'Cancelled.' ;;
    *) echo 'Invalid option.' >&2; exit 2 ;;
  esac
}

main "$@"
