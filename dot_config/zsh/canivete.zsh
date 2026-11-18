# ~/.config/zsh/canivete.zsh — administra o venv compartilhado de data science

CANIVETE_DIR="$HOME/labs/.venv-ds"
CANIVETE_REQ="$HOME/.config/canivete/ds.txt"
CANIVETE_KERNEL="$HOME/.local/share/jupyter/kernels/venv-ds"

canivete() {
  local py="$CANIVETE_DIR/bin/python"
  case "$1" in
    build)
      [[ -f $CANIVETE_REQ ]] || { echo "falta $CANIVETE_REQ"; return 1; }
      rm -rf "$CANIVETE_DIR" "$CANIVETE_KERNEL"
      uv venv "$CANIVETE_DIR" --python "${CANIVETE_PY:-3.13}" --prompt canivete-ds || return 1
      uv pip install --python "$py" -r "$CANIVETE_REQ" || return 1
      "$py" -m ipykernel install --user --name venv-ds --display-name "Python (canivete-ds)"
      ;;
    update)
      uv pip install --python "$py" --upgrade -r "$CANIVETE_REQ"
      ;;
    status)
      [[ -x $py ]] || { echo "canivete não existe (rode: canivete build)"; return 1; }
      echo "python:  $($py --version)"
      echo "pacotes: $(uv pip list --python "$py" 2>/dev/null | tail -n +3 | wc -l)"
      echo "tamanho: $(du -sh "$CANIVETE_DIR" | cut -f1)"
      echo "kernel:  $([[ -d $CANIVETE_KERNEL ]] && echo ok || echo ausente)"
      ;;
    destroy)
      rm -rf "$CANIVETE_DIR" "$CANIVETE_KERNEL" && echo "canivete removido"
      ;;
    *)
      echo "uso: canivete {build|update|status|destroy}"
      ;;
  esac
}

sc-ds() {
  [[ -f $CANIVETE_DIR/bin/activate ]] || { echo "canivete não existe (rode: canivete build)"; return 1; }
  source "$CANIVETE_DIR/bin/activate" && echo "canivete data-science ativo"
}
