#!/usr/bin/env bash
#
# Installs the tools and the font that the Omarchy shell uses.

set -euo pipefail

FONT_VERSION=3.5.1
FONT_SHA256=04d5e8f903693f9dd13e16f867e994834e681eb3c72c0d337a770dcda09010cf

packages=(
  bash-completion bat btop build-essential curl eject exfatprogs eza fastfetch fd-find
  fontconfig foot fzf gh git gum inotify-tools jq lazygit man-db neovim parted
  ripgrep rsync starship tealdeer tmux unzip wl-clipboard xdg-utils xz-utils zoxide
)

echo "Installing shell tools..."
sudo apt-get update
sudo apt-get install -y "${packages[@]}"

# mise is not in the Ubuntu repositories.
if ! command -v mise >/dev/null; then
  echo "Installing mise..."
  sudo install -dm 755 /etc/apt/keyrings
  key=$(curl -fsSL https://mise.jdx.dev/gpg-key.pub)
  sudo tee /etc/apt/keyrings/mise-archive-keyring.asc >/dev/null <<<"$key"
  echo "deb [signed-by=/etc/apt/keyrings/mise-archive-keyring.asc] https://mise.jdx.dev/deb stable main" |
    sudo tee /etc/apt/sources.list.d/mise.list >/dev/null
  sudo apt-get update
  sudo apt-get install -y mise
fi

# Ubuntu gives these two commands different names.
mkdir -p ~/.local/bin
[[ -e ~/.local/bin/bat ]] || ln -s /usr/bin/batcat ~/.local/bin/bat
[[ -e ~/.local/bin/fd ]] || ln -s /usr/bin/fdfind ~/.local/bin/fd

font_dir=~/.local/share/fonts/JetBrainsMonoNerdFont
if [[ ! -f $font_dir/JetBrainsMonoNerdFont-Regular.ttf ]]; then
  echo "Installing JetBrainsMono Nerd Font..."
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  curl -fsSL -o "$tmp/font.tar.xz" \
    "https://github.com/ryanoasis/nerd-fonts/releases/download/v$FONT_VERSION/JetBrainsMono.tar.xz"
  echo "$FONT_SHA256  $tmp/font.tar.xz" | sha256sum -c --quiet
  mkdir -p "$font_dir"
  tar -xJf "$tmp/font.tar.xz" -C "$font_dir" \
    JetBrainsMonoNerdFont-{Regular,Bold,Italic,BoldItalic}.ttf
  fc-cache -f "$font_dir"
fi

echo "Ubuntu shell tools are ready."
