# Server variables (by category)

Ansible merges every file in this directory. **Per-server overrides** → `inventory/host_vars/<host>.yml`.

| File | Category | Ansible tags |
| --- | --- | --- |
| `01-identity.yml` | Essentials | user, SSH keys |
| `10-ssh.yml` | SSH | `ssh`, `hardening` |
| `20-apt-mirror.yml` | Mirror | `apt`, `mirror` |
| `25-dns.yml` | Network | `dns` |
| `30-locale-time.yml` | Time | `chrony`, `time` |
| `40-packages.yml` | Packages | `packages` |
| `45-backup.yml` | Restic backup | `backup`, `restic` |
| `98-secrets.yml.example` | Vault template | — |
| `50-docker.yml` | Docker | `docker` |
| `60-firewall.yml` | Firewall | `firewall`, `ufw` |
| `70-fail2ban.yml` | fail2ban | `fail2ban` |
| `80-security.yml` | Hardening | `sysctl`, `security` |
| `90-monitoring.yml` | Monitoring | `monitoring` |
| `95-dotfiles.yml` | Dotfiles | `dotfiles` |

## Run one category

```bash
ansible-playbook playbooks/site.yml --limit local --tags docker
ansible-playbook playbooks/site.yml --limit local --tags packages,ssh
```

Full guide: [docs/CONFIG.md](../../../docs/CONFIG.md).