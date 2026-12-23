#!/usr/bin/env bash

usage() {
    cat <<'EOF'
Usage: drop [-r servername] [-w window] FILE

Open FILE in Vim.  When a Vim server is available, -w selects its window.

Options:
  -r SERVER  connect to this Vim server
  -w WINDOW  open in this positive Vim window number (also accepts -wWINDOW)
  -h, --help show this help
  --          end option parsing (use before a filename beginning with '-')
EOF
}

die() {
    printf 'drop: %s\n' "$*" >&2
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
    local servername=$1
    local filename=$2
    local window=$3

    if [[ -z $window ]]; then
        vim --servername "$servername" --remote "$filename"
        return
    fi

    # Use fnameescape() inside Vim so spaces and Vim command characters in a
    # filename cannot change the command sent to the server.
    local escaped_filename
    escaped_filename=$(vim_string_escape "$filename")
    vim --servername "$servername" --remote-send \
        "<C-\\><C-N>${window}<C-W>w:execute 'edit ' . fnameescape('${escaped_filename}')<CR>"
}

open_tapi() {
    local filename=$1
    local window=$2
    local escaped_filename
    escaped_filename=$(json_escape "$filename")

    if [[ -n $window ]]; then
        printf '\e]51;["call","Tapi_Open",["%s",%s]]\a' "$escaped_filename" "$window"
    else
        # The native drop command has no window argument and avoids emitting
        # invalid JSON when -w was not supplied.
        printf '\e]51;["drop","%s"]\a' "$escaped_filename"
    fi
}

servername=${VIM_SERVERNAME:-}
window=''

while (($#)); do
    case $1 in
        -r)
            (($# >= 2)) || die 'option -r requires a server name'
            servername=$2
            shift 2
            ;;
        -w)
            (($# >= 2)) || die 'option -w requires a window number'
            window=$2
            shift 2
            ;;
        -w*)
            window=${1#-w}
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

[[ -z $window || $window =~ ^[1-9][0-9]*$ ]] || die 'window must be a positive integer'

# -m makes a stable absolute path even when the file does not exist yet, which
# lets Vim create it as usual.
filename=$(realpath -m -- "$1") || die "cannot resolve path: $1"

if [[ -n $servername ]]; then
    open_server "$servername" "$filename" "$window"
elif [[ -n ${VIM_TERMINAL:-} ]]; then
    open_tapi "$filename" "$window"
else
    vim -- "$filename"
fi
