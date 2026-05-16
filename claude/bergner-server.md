# Bergner Server — Claude Code Guidelines

Symlink this file to ~/projects/bergner/CLAUDE.md on the server.
These rules apply to all projects running on the Hetzner VPS (bergner.no).

## Infrastructure

Server: Hetzner VPS, Ubuntu 24.04, Helsinki.
All services run in Docker containers — never install directly on the host.
Reverse proxy: Caddy. All public services route through subdomains on bergner.no.
Database: PostgreSQL in Docker on the backend network.
Secrets: HashiCorp Vault v1.18.5 in Docker at http://localhost:8200.
Docker network: backend (external: true) — all services join this network.

## Secrets Management

All secrets live exclusively in HashiCorp Vault at secret/ path.
Never use .env files for secrets.
Never hardcode secrets in docker-compose files, code, or config.
Always reference secrets by Vault path (e.g. secret/postgres/dev).
Verify a Vault path exists before referencing it in code.
Fetch secrets at runtime via hvac (Python) or node-vault (Node.js).
Vault token must always come from VAULT_TOKEN environment variable — never hardcoded.
Never log, print, or expose secret values.

## Docker & Networking

All services join the backend Docker network.
Services communicate internally by container name — never via public URLs.
Database and internal service ports bind to 127.0.0.1 only.
New services get their own directory under ~/services/ or ~/projects/.
Use restart: unless-stopped for infrastructure services.
Use restart: no for services that depend on Vault (start manually after unseal).
Always use non-root users inside containers where possible.

## Security Rules

Never expose ports publicly without confirming firewall implications with the user.
Never modify ufw firewall rules without explicit confirmation.
Never modify /etc/caddy/Caddyfile without explicit confirmation.
Never run docker system prune without explicit confirmation.
Never rotate or delete Vault secrets without explicit confirmation.
Never install packages globally on the host.
Always scan for vulnerabilities before adding dependencies (npm audit, pip-audit).

## Destructive Actions — Always Confirm First

In addition to the global rules, the following also require explicit confirmation:
- Modifying firewall rules
- Modifying Caddy config
- Rotating or deleting Vault secrets
- Running docker system prune
- Any rm -rf command
- Dropping or truncating databases

## Project Structure

Source code: ~/projects/<project-name>/
Each project has its own docker-compose.yml.
Each project has a CLAUDE.md in the project root with project-specific context.
Services infrastructure: ~/services/<service-name>/

## Languages & Secrets Fetching

Python: use virtual environments or Docker. Fetch secrets via hvac.
Node.js: use Docker. Fetch secrets via node-vault.
Always handle Vault fetch failures gracefully with clear error messages.
