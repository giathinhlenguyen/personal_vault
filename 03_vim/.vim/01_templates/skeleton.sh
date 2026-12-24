#!/bin/bash
pos_args=()

while [[ $# -gt 0 ]]; do
  case $1 in
    --cmdargs)
      cmdargs="$2"
      shift # past argument
      shift # past value
      ;;
    --default)
      DEFAULT=YES
      shift # past argument
      ;;
    -*|--*)
      echo "Unknown option $1"
      exit 1
      ;;
    *)
      pos_args+=("$1") # save positional arg
      shift # past argument
      ;;
  esac
done

set -- "${pos_args[@]}" # restore positional parameters

if [[ -n $1 ]]; then
    echo "Last line of file specified as non-opt/last argument:"
    tail -1 "$1"
fi
