# Playbooks

| File | Purpose |
| --- | --- |
| `site.yml` | Full converge |
| `verify.yml` | Post-install checks |

## Tags (layers)

| Tag | Content |
| --- | --- |
| `mirror`, `apt` | APT mirror |
| `dns`, `network` | DNS |
| `hostname` | System hostname |
| `packages` | OS packages |
| `time`, `chrony` | Time sync |
| `sysctl`, `hardening`, `security` | Hardening |
| `user`, `ssh` | Admin user and SSH |
| `docker` | Docker |
| `monitoring`, `prometheus` | node_exporter |
| `firewall`, `ufw` | UFW |
| `fail2ban` | fail2ban |
| `dotfiles` | dot-files |
| `backup`, `restic` | Restic timer |

Example: Docker and mirror only — `ansible-playbook playbooks/site.yml --limit local --tags docker,apt,mirror`