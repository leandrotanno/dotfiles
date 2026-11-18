# ~/.config/zsh/local.zsh — ajustes locais, carregado por último pelo .zshrc

# --- Atuin no Ctrl+R (o fzf continua no Ctrl+T) ---
export ATUIN_NOBIND=true
eval "$(atuin init zsh)"

# O zsh-vi-mode reseta os binds ao fim do init. Em vez de redefinir o
# zvm_after_init, embrulhamos o do repo e acrescentamos o Atuin.
if (( $+functions[zvm_after_init] )); then
  functions[_repo_zvm_after_init]=$functions[zvm_after_init]
fi
zvm_after_init() {
  (( $+functions[_repo_zvm_after_init] )) && _repo_zvm_after_init
  bindkey '^R' atuin-search
}

# --- Starship: bloco do host fica vermelho em sessão SSH ---
if [[ -n $SSH_CONNECTION ]]; then
  _sp_ssh=$ZDOTDIR/.starship-ssh.toml
  if [[ ! -f $_sp_ssh || $ZDOTDIR/starship.toml -nt $_sp_ssh ]]; then
    sed "s/^palette = .*/palette = 'gruvbox_ssh'/" $ZDOTDIR/starship.toml > $_sp_ssh
  fi
  export STARSHIP_CONFIG=$_sp_ssh
  unset _sp_ssh
fi

# --- mise (runtimes) ---
command -v mise >/dev/null && eval "$(mise activate zsh)"

# --- Editor ---
export EDITOR="code --wait"
export VISUAL="code --wait"
[[ -f $ZDOTDIR/canivete.zsh ]] && source $ZDOTDIR/canivete.zsh
