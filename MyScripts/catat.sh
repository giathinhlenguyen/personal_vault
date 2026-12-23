#!/bin/bash
# Calculate the start and end line numbers based on the target and relative offset
pos_args=()
range=20
while [[ "$#" -gt 0 ]]; do
  case "$1" in
    -n)
      line="$2"
      shift
      shift
      ;;
    -r)
      range=$2
      shift
      shift
      ;;
      *)
      pos_args+=("$1")
      shift
      ;;
  esac
done
start_line=$((line - (range /2)))
end_line=$((line + (range / 2)))

# Ensure start_line is at least 1
if [ "$start_line" -lt 1 ]; then
    start_line=1
fi

sed -n "${start_line},${end_line}p" "$pos_args"
