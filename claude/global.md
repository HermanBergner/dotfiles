# Global Claude Code Guidelines

These rules apply to every project regardless of context.

## Git & Version Control

Always use conventional commits: feat:, fix:, chore:, docs:, refactor:
Never push directly to main — always use feature branches.
Never open a PR without explicit user confirmation.
Always add a .gitignore appropriate for the project before the first commit.
Never commit secrets, tokens, API keys, or credentials of any kind.

## Secrets

Never hardcode secrets, tokens, API keys, or credentials anywhere in code or config.
Always fetch secrets at runtime via a secrets manager or environment variables.
Never log or print secret values — only reference path names or variable names.

## Destructive Actions — Always Confirm First

The following require explicit user confirmation before proceeding:
- Dropping or truncating databases
- Deleting files or directories (especially rm -rf)
- Pushing to main
- Opening PRs
- Any irreversible action

## Code Quality

Always handle errors and failures gracefully — never crash silently.
Write readable, maintainable code with clear variable names.
Add comments for non-obvious logic.
