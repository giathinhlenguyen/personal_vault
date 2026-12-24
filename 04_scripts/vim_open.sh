#!/usr/bin/env bash

usage() {
    cat <<'EOF'
Usage: vim_open [-r SERVER] [-w WINDOW] FILE

Open FILE in Vim.  When a Vim server is available, -w selects its window.

Options:
  -r SERVER  connect to this Vim server
  -w WINDOW  open in this positive Vim window number (also accepts -wWINDOW)
  -h, --help show this help
  --          end option parsing (use before a filename beginning with '-')
EOF
}

die() {
    printf 'vim_open: %s\n' "$*" >&2
    exit 2
}

json_escape() {
    local value=$1
    value=${value//\\/\\\\}
    value=${value//\"/\\\"}
    value=${value//$'\n'/\\n}
    value=${value//$'\r'/\\r}
    value=${value//$'\t'/\\t}
    printf '%s' "$value"
}

vim_string_escape() {
    # Escape a value for a Vim single-quoted string.
    printf '%s' "${1//\'/\'\'}"
}

open_server() {
    local server_name=$1
    local file_path=$2
    local window_num=$3

    if [[ -z $window_num ]]; then
        vim --servername "$server_name" --remote "$file_path"
        return
    fi

    # Use fnameescape() inside Vim so spaces and Vim command characters in a
    # filename cannot change the command sent to the server.
    local escaped_path
    escaped_path=$(vim_string_escape "$file_path")
    vim --servername "$server_name" --remote-send \
        "<C-\\><C-N>${window_num}<C-W>w:execute 'edit ' . fnameescape('${escaped_path}')<CR>"
}

open_tapi() {
    local file_path=$1
    local window_num=$2
    local escaped_path
    escaped_path=$(json_escape "$file_path")

    if [[ -n $window_num ]]; then
        printf '\e]51;["call","Tapi_Open",["%s",%s]]\a' "$escaped_path" "$window_num"
    else
        # The native drop command has no window argument and avoids emitting
        # invalid JSON when -w was not supplied.
        printf '\e]51;["drop","%s"]\a' "$escaped_path"
    fi
}

server_name=${VIM_SERVERNAME:-}
window_num=''

while (($#)); do
    case $1 in
        -r)
            (($# >= 2)) || die 'option -r requires a server name'
            server_name=$2
            shift 2
            ;;
        -w)
            (($# >= 2)) || die 'option -w requires a window number'
            window_num=$2
            shift 2
            ;;
        -w*)
            window_num=${1#-w}
            shift
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        --)
            shift
            break
            ;;
        -*)
            die "unknown option: $1"
            ;;
        *)
            break
            ;;
    esac
done

(($# == 1)) || {
    usage >&2
    exit 2
}

[[ -z $window_num || $window_num =~ ^[1-9][0-9]*$ ]] || die 'window must be a positive integer'

# -m makes a stable absolute path even when the file does not exist yet, which
# lets Vim create it as usual.
file_path=$(realpath -m -- "$1") || die "cannot resolve path: $1"

if [[ -n $server_name ]]; then
    open_server "$server_name" "$file_path" "$window_num"
elif [[ -n ${VIM_TERMINAL:-} ]]; then
    open_tapi "$file_path" "$window_num"
else
    vim -- "$file_path"
fi
