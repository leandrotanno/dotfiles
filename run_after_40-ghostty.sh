#!/usr/bin/env bash
# Ghostty abre em zsh (o config é do Omarchy; só garantimos esta linha)
set -euo pipefail
cfg="$HOME/.config/ghostty/config"
[[ -f $cfg ]] || { echo "config do ghostty ausente, pulando"; exit 0; }
grep -q '^command *= *zsh' "$cfg" || printf '\n# --- Overrides do usuário ---\ncommand = zsh\n' >> "$cfg"
