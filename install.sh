#!/usr/bin/env bash
set -euo pipefail

source /etc/os-release

if (( EUID == 0 )); then
  as_root=()
else
  as_root=(sudo)
fi

case "${ID:-}" in
  fedora)
    "${as_root[@]}" dnf install -y stow neovim
    ;;
  ubuntu)
    "${as_root[@]}" apt-get update
    "${as_root[@]}" apt-get install -y stow neovim
    ;;
  *)
    printf 'Unsupported distribution: %s\n' "${ID:-unknown}" >&2
    exit 1
    ;;
esac
