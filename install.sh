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
    "${as_root[@]}" dnf install -y stow neovim lazygit
    ;;
  ubuntu)
    "${as_root[@]}" apt-get update
    "${as_root[@]}" apt-get install -y stow neovim
    if apt-cache show lazygit >/dev/null 2>&1; then
      "${as_root[@]}" apt-get install -y lazygit
    else
      "${as_root[@]}" apt-get install -y curl tar
      # shortcut: upstream Linux archives cover these common Ubuntu architectures; add others if needed.
      case "$(uname -m)" in
        x86_64) arch=x86_64 ;;
        aarch64) arch=arm64 ;;
        *) printf 'Unsupported architecture for Lazygit: %s\n' "$(uname -m)" >&2; exit 1 ;;
      esac
      version=$(curl -fsSL https://api.github.com/repos/jesseduffield/lazygit/releases/latest | sed -nE 's/^[[:space:]]*"tag_name": "(v[0-9]+\.[0-9]+\.[0-9]+)".*/\1/p')
      [[ $version ]] || { printf 'Could not find the latest Lazygit release\n' >&2; exit 1; }
      temp_dir=$(mktemp -d)
      trap 'rm -rf "$temp_dir"' EXIT
      curl -fL "https://github.com/jesseduffield/lazygit/releases/download/$version/lazygit_${version#v}_linux_${arch}.tar.gz" -o "$temp_dir/lazygit.tar.gz"
      tar -xzf "$temp_dir/lazygit.tar.gz" -C "$temp_dir" lazygit
      "${as_root[@]}" install -m 0755 "$temp_dir/lazygit" /usr/local/bin/lazygit
    fi
    ;;
  *)
    printf 'Unsupported distribution: %s\n' "${ID:-unknown}" >&2
    exit 1
    ;;
esac
