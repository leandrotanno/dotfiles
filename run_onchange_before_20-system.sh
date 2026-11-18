#!/usr/bin/env bash
# Config de sistema: ZDOTDIR e Docker
set -euo pipefail
command -v pacman >/dev/null || exit 0

DESIRED='if [[ -z "$XDG_CONFIG_HOME" ]]
then
    export XDG_CONFIG_HOME="$HOME/.config"
fi

if [[ -d "$XDG_CONFIG_HOME/zsh" ]]
then
    export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
fi'
if [[ "$(cat /etc/zsh/zshenv 2>/dev/null)" != "$DESIRED" ]]; then
  sudo mkdir -p /etc/zsh
  printf '%s\n' "$DESIRED" | sudo tee /etc/zsh/zshenv >/dev/null
fi

sudo systemctl enable --now docker.socket
id -nG "$USER" | grep -qw docker || sudo usermod -aG docker "$USER"
