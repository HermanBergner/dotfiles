# bergner-vps setup

## Server
- Hetzner CPX22 (2 vCPU, 4GB RAM, 80GB SSD)
- Ubuntu 24.04 LTS
- Location: Helsinki

## Access
- User: dev (sudo)
- Root login: disabled
- Auth: SSH key only (~/.ssh/id_ed25519)

## Installed tools
- zsh (default shell)
- neovim v0.12 (from GitHub releases)
- git
- docker
- caddy (reverse proxy, auto HTTPS)
- fail2ban (SSH brute force protection)
- ufw (firewall)
- ripgrep, fd, fzf
- unzip
- rust / cargo (via rustup)
- nvm + node LTS
- tree-sitter-cli
- HashiCorp Vault v1.18.5 (Docker)
- PostgreSQL 16 (Docker)

## Firewall (ufw)
- 22/tcp (SSH)
- 80 (HTTP)
- 443 (HTTPS)
- Everything else: denied

## Fail2ban
- Ban time: 1 hour
- Find time: 10 minutes
- Max retries: 5
- Jail: sshd

### Useful commands
- `sudo fail2ban-client status sshd` — see banned IPs
- `sudo fail2ban-client set sshd unbanip <IP>` — unban an IP
- `sudo ufw status numbered` — list firewall rules
- `sudo ufw delete <number>` — remove a rule
- `sudo systemctl reload caddy` — reload caddy config after changes

## DNS
- Registrar: domene.shop
- DNS: Cloudflare (poppy + scott nameservers)
- Wildcard A record: *.bergner.no → 204.168.233.142

## Caddy
- Config: /etc/caddy/Caddyfile
- Each subdomain gets a matcher block inside *.bergner.no {}
- `sudo systemctl reload caddy` — reload after changes

## Vault (HashiCorp)
- Running in Docker at ~/services/vault/
- Accessible locally at http://localhost:8200
- UI accessible via SSH tunnel: `ssh -L 8200:localhost:8200 bergner -N` then open http://localhost:8200
- Secrets engine: KV v2 mounted at secret/
- Dev token policy: dev-policy (read/write to secret/*)
- Vault SEALS on every restart — must be manually unsealed

### Vault unseal procedure (after every server restart)
```bash
bash ~/scripts/unseal-vault.sh
# Enter 3 of the 5 unseal keys when prompted
# Then start Vault-dependent services manually:
docker compose -f ~/services/<service>/docker-compose.yml up -d
```

### Useful Vault commands
- `curl http://localhost:8200/v1/sys/health` — check Vault status
- `docker exec -it -e VAULT_ADDR=http://localhost:8200 vault vault login <token>` — login via CLI
- `docker exec -e VAULT_ADDR=http://localhost:8200 -e VAULT_TOKEN=<token> vault vault kv get secret/<path>` — read a secret

### Vault secret paths
- `secret/postgres/dev` — PostgreSQL dev credentials (host, port, user, password)

### Vault restart policy
- Vault itself: `restart: unless-stopped`
- Services depending on Vault: `restart: no` — start manually after unsealing

## PostgreSQL
- Running in Docker at ~/services/postgres/
- Port bound to 127.0.0.1:5432 (not publicly exposed)
- Access via DBeaver SSH tunnel or from containers on the backend network
- Credentials stored in Vault at secret/postgres/dev

## Docker
- All services on the backend network (name: backend, external: true)
- Infrastructure services: restart: unless-stopped
- Vault-dependent services: restart: no
- Service directories: ~/services/<name>/ for infrastructure, ~/projects/<name>/ for apps

## Scripts
- ~/scripts/ — server management scripts
- ~/scripts/unseal-vault.sh — interactive Vault unseal (reads keys silently)
- `chmod +x ~/scripts/*.sh` — make all scripts executable
