#!/usr/bin/env bash
set -euo pipefail

source /etc/os-release

if (( EUID == 0 )); then
  as_root=()
else
  as_root=(sudo)
fi

temp_dir=$(mktemp -d)
trap 'rm -rf "$temp_dir"' EXIT

case "${ID:-}" in
  fedora)
    "${as_root[@]}" dnf install -y stow neovim lazygit curl tar
    ;;
  ubuntu)
    "${as_root[@]}" apt-get update
    "${as_root[@]}" apt-get install -y stow neovim curl tar
    if apt-cache show lazygit >/dev/null 2>&1; then
      "${as_root[@]}" apt-get install -y lazygit
    else
      # shortcut: upstream Linux archives cover these common Ubuntu architectures; add others if needed.
      case "$(uname -m)" in
        x86_64) arch=x86_64 ;;
        aarch64) arch=arm64 ;;
        *) printf 'Unsupported architecture for Lazygit: %s\n' "$(uname -m)" >&2; exit 1 ;;
      esac
      version=$(curl -fsSL https://api.github.com/repos/jesseduffield/lazygit/releases/latest | sed -nE 's/^[[:space:]]*"tag_name": "(v[0-9]+\.[0-9]+\.[0-9]+)".*/\1/p')
      [[ $version ]] || { printf 'Could not find the latest Lazygit release\n' >&2; exit 1; }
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

case "$(uname -m)" in
  x86_64) arch=x86_64 ;;
  aarch64) arch=arm64 ;;
  i386|i686) arch=x86 ;;
  armv6*) arch=armv6 ;;
  armv7*) arch=armv7 ;;
  *) printf 'Unsupported architecture for Lazydocker: %s\n' "$(uname -m)" >&2; exit 1 ;;
esac

version=$(curl -fsSL https://api.github.com/repos/jesseduffield/lazydocker/releases/latest | sed -nE 's/^[[:space:]]*"tag_name": "(v[0-9]+\.[0-9]+\.[0-9]+)".*/\1/p')
[[ $version ]] || { printf 'Could not find the latest Lazydocker release\n' >&2; exit 1; }
archive="lazydocker_${version#v}_Linux_${arch}.tar.gz"
url="https://github.com/jesseduffield/lazydocker/releases/download/$version"
curl -fL "$url/$archive" -o "$temp_dir/$archive"
curl -fL "$url/checksums.txt" -o "$temp_dir/checksums.txt"
(cd "$temp_dir" && sha256sum --ignore-missing -c checksums.txt)
tar -xzf "$temp_dir/$archive" -C "$temp_dir" lazydocker
"${as_root[@]}" install -m 0755 "$temp_dir/lazydocker" /usr/local/bin/lazydocker
