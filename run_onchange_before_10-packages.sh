#!/usr/bin/env bash
# Pacotes do ambiente (reroda quando este arquivo mudar)
set -euo pipefail
command -v pacman >/dev/null || { echo "não é Arch, pulando pacotes"; exit 0; }

PKGS=(
  base-devel git zsh neovim ghostty
  starship zoxide fzf eza bat ripgrep fd btop duf dust procs lazygit atuin
  chezmoi just rsync jq tree unzip
  docker docker-compose docker-buildx
)
sudo pacman -S --needed "${PKGS[@]}"

AUR=(visual-studio-code-bin)
if command -v yay >/dev/null; then
  yay -S --needed "${AUR[@]}"
else
  echo "yay não encontrado; instale manualmente: ${AUR[*]}"
fi
