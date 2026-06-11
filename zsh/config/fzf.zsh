# fzf shell integration — install paths differ per distro (Arch vs Debian/Ubuntu)
if command -v fzf >/dev/null 2>&1; then
  if fzf --zsh >/dev/null 2>&1; then
    # fzf >= 0.48 ships built-in integration
    source <(fzf --zsh)
  else
    # Fallback to distro-packaged scripts
    for _fzf_file in \
      /usr/share/fzf/key-bindings.zsh \
      /usr/share/fzf/completion.zsh \
      /usr/share/doc/fzf/examples/key-bindings.zsh \
      /usr/share/doc/fzf/examples/completion.zsh; do
      [[ -r $_fzf_file ]] && source "$_fzf_file"
    done
    unset _fzf_file
  fi
fi
