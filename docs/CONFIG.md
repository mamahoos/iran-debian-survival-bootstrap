# Configuration guide

Quick links: [START.md](START.md) · [VAULT.md](VAULT.md) · [GETTING_STARTED.md](GETTING_STARTED.md)

**Intl-cutoff:** get the repo onto the server via `scripts/sync-repo-to-server.sh` or a [GitHub Release](https://github.com/mamahoos/iran-debian-survival-bootstrap/releases) tarball (includes `collections/` and `vendor/dot-files`). Then `./bootstrap.sh` on the server — no GitHub or `ansible-galaxy` required when Debian collection packages or bundled `./collections` are present.

## Three places to edit

| Where | What |
| --- | --- |
| `inventory/group_vars/all/*.yml` | **Defaults for all servers** — categorized |
| `inventory/host_vars/<host>.yml` | **This machine** — hostname, firewall IPs, NTP |
| `playbooks/site.yml` + `--tags` | Re-run **one layer** only |

`<host>` must match `inventory/hosts.yml` (`localhost` or `edge-01`).

---

## Layers

### Essentials

- Admin user, sudo, SSH keys → `01-identity.yml`
- Arvan APT mirror → `20-apt-mirror.yml`
- DNS → `25-dns.yml`
- Minimal packages → `40-packages.yml` → `packages_essential`

```bash
ansible-playbook playbooks/site.yml --limit local --tags packages,apt,dns,mirror
```

### SSH

`10-ssh.yml` + roles `user`, `ssh`, `hardening`.

Recommended in `host_vars`: restrict SSH by IP (`ufw_ssh_restrict_networks` in `60-firewall.yml`).

### Installable tools

`40-packages.yml`:

- `packages_cli_tools` — tree, fzf, tmux, nvim, bat, …
- `packages_optional` — eza, btop, … (best-effort)

Remove packages you do not want from the lists.

### Mirrors

`20-apt-mirror.yml`. Pre-Ansible switch: `scripts/apply-arvan-apt-prebootstrap.sh`.

### Docker

`50-docker.yml` — set `docker_install: false` to skip.

### Firewall and bans

- UFW → `60-firewall.yml`
- fail2ban → `70-fail2ban.yml`

### Monitoring

`90-monitoring.yml` — `node_exporter_public_networks` for Prometheus.

### Dotfiles

`95-dotfiles.yml` — submodule `vendor/dot-files`.

### Hardening (sysctl, AppArmor)

`80-security.yml`

### Backup

`45-backup.yml` — restic timer; tags `backup`, `restic`.

---

## Hostname

Only in `host_vars`:

```yaml
# inventory/host_vars/localhost.yml
system_hostname: atlas
```

---

## Versioning

File `VERSION` (SemVer). To release:

```bash
./scripts/release.sh patch   # or minor / major
git push origin main && git push origin vX.Y.Z
```

Tag `v*` → GitHub Release + `tar.gz` (includes dot-files submodule).