pbi() {
  # no args → just open Power BI Desktop
  if [[ $# -eq 0 ]]; then
    powershell.exe -NoProfile -Command '
      $app = Get-StartApps "Power BI Desktop"
      if ($app) {
        Start-Process "shell:AppsFolder\$($app.AppID)"
      } else {
        Write-Host "Power BI Desktop not found."
      }
    '
    return
  fi

  local input="$1"
  # Make absolute (expand ~, handle relative)
  local abs
  abs=$(realpath -m -- "$input") || { echo "pbi: cannot resolve path: $input" >&2; return 1; }

  # If user passed a native Windows path already (C:\… or \\…),
  # keep it; otherwise convert WSL → Windows.
  local winpath="$abs"
  case "$input" in
    [A-Za-z]:\\*|\\\\*) ;;   # already Windows-style
    *) winpath=$(wslpath -w -- "$abs") ;;
  esac

  # Verify file exists from WSL side before handing off to Windows
  [[ -f "$abs" ]] || { echo "pbi: file not found: $abs" >&2; return 1; }

  # Open via Windows file association (works reliably with Store apps like Power BI)
  powershell.exe -NoProfile -Command "Invoke-Item -LiteralPath '$winpath'"
}

# Start ssh-agent if not running
if [ -z "$SSH_AUTH_SOCK" ]; then
    eval $(ssh-agent -s) > /dev/null 2>&1
    ssh-add ~/.ssh/id_ed25519 2>/dev/null
fi

# Vault
export VAULT_ADDR=http://localhost:8200

# Tmux
alias tl='tmux list-sessions'
alias tk='tmux kill-session -t'

# New session: tn <name> [dir]
tn() {
  local name="${1:?session name required}"
  local dir="${2:-.}"
  if tmux has-session -t "$name" 2>/dev/null; then
    echo "Session '$name' already exists"
  else
    tmux new-session -d -s "$name" -c "$dir"
    echo "Created session '$name'"
  fi
}

# Attach: ta [name] — named attach, or last session, or new session if none
ta() {
  if [[ -n "$1" ]]; then
    tmux attach-session -t "$1"
  else
    tmux attach-session 2>/dev/null || tmux new-session
  fi
}

# FZF session picker — fuzzy search with pane preview, attach or switch
ts() {
  local session
  session=$(tmux list-sessions -F '#{session_name}' 2>/dev/null \
    | fzf --reverse --prompt 'session: ' --preview 'tmux capture-pane -pt {}' --preview-window=right:60%)
  [[ -z "$session" ]] && return
  if [[ -n "$TMUX" ]]; then
    tmux switch-client -t "$session"
  else
    tmux attach-session -t "$session"
  fi
}
