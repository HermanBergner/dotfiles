# dotfiles

User-level dotfiles for shell, editor, and similar personal config.

## Layout

- `zsh/` — shell config
- `nvim/` — Neovim config

## Not in here

CLAUDE.md sources used to live under `claude/` but are now canonical in
`HermanBergner/bergner-server-context/claude-md/`. The server symlinks
`~/.claude/CLAUDE.md` and `~/CLAUDE.md` directly into that repo.

Removed in `chore/relocate-claude-md` (PR open against main).
