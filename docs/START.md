# Critical server start (5–15 minutes)

**Iran-hosted Debian only** — checklist for surviving **full international internet cutoff** (domestic mirrors/DNS). Not for overseas servers.

Complete this checklist first, then see [CONFIG.md](CONFIG.md) for details.

## Before bootstrap

| ✓ | Task | Where |
| --- | --- | --- |
| □ | Hostname | `inventory/host_vars/localhost.yml` → `system_hostname` |
| □ | SSH only from your IP | same file → `ufw_ssh_restrict_networks: ["IP/32"]` |
| □ | (recommended) Keys + restic in Vault | `98-secrets.yml.example` → [VAULT.md](VAULT.md) |
| □ | Restic backup destination | `inventory/group_vars/all/45-backup.yml` or secrets |
| □ | Clone with submodules | `git clone --recurse-submodules …` or `sync-repo-to-server.sh` |

```bash
cp inventory/host_vars/localhost.yml.example inventory/host_vars/localhost.yml
# edit hostname + IP
```

## Run

```bash
cd iran-debian-survival-bootstrap
./bootstrap.sh
make verify
```

Essential layers only (no dotfiles/docker):

```bash
ansible-playbook playbooks/site.yml --limit local \
  --tags apt,mirror,dns,packages,user,ssh,firewall,fail2ban,backup
```

## Right after first SSH login

| ✓ | Task |
| --- | --- |
| □ | `ssh mamahoos@SERVER` with your key |
| □ | `fail2ban-client status sshd` — jail active |
| □ | `sudo ufw status verbose` — SSH from your IP (or rate-limit) |
| □ | `systemctl list-timers \| grep restic` — if backup enabled |
| □ | `curl -s localhost:9100/metrics \| head` — node_exporter (local) |

## Final hardening (before full trust)

In `inventory/group_vars/all/10-ssh.yml` or `host_vars`:

- `ssh_permit_root_login: "no"`
- `ssh_authorize_root_keys: false`

Then re-apply:

```bash
ansible-playbook playbooks/site.yml --limit local --tags ssh,user
```

Remove passwordless sudo (on the server):

```bash
sudo rm /etc/sudoers.d/mamahoos-ansible
```

## If `apt update` returns 403

```bash
./scripts/apply-arvan-apt-prebootstrap.sh bookworm
sudo apt update
./bootstrap.sh
```

## Repo version

`VERSION` and GitHub Releases — install from archive:

`iran-debian-survival-bootstrap-X.Y.Z.tar.gz` from [Releases](https://github.com/mamahoos/iran-debian-survival-bootstrap/releases).