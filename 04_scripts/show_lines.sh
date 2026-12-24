#!/bin/bash
# Calculate the start and end line numbers based on the target and relative offset
paths=()
line_range=20
while [[ "$#" -gt 0 ]]; do
  case "$1" in
    -n)
      line_num="$2"
      shift
      shift
      ;;
    -r)
      line_range=$2
      shift
      shift
      ;;
      *)
      paths+=("$1")
      shift
      ;;
  esac
done
start_line=$((line_num - (line_range / 2)))
end_line=$((line_num + (line_range / 2)))

# Ensure start_line is at least 1
if [ "$start_line" -lt 1 ]; then
    start_line=1
fi

sed -n "${start_line},${end_line}p" "${paths[@]}"
