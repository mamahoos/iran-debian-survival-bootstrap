# Iran Debian Survival Bootstrap

> **For Debian servers physically in Iran only.**  
> **Not** for VPS/dedicated hosts outside Iran, and **not** a generic “personal Debian” playbook for the open internet.

This repo exists for the moment **international internet is fully cut** (or already unusable: 403/timeouts on `deb.debian.org`, Docker Hub, foreign NTP, etc.) while **domestic paths**—APT mirrors, DNS, Iranian Docker registries—still work.

Ansible bootstrap: Arvan APT (DEB822), domestic DNS, SSH hardening, UFW, fail2ban, Docker with `docker.arvancloud.ir`, `node_exporter`, optional restic, and **dot-files** (`make install-standard`).

**Docs:** [START](docs/START.md) · [Getting started](docs/GETTING_STARTED.md) · [CONFIG](docs/CONFIG.md) · [Vault](docs/VAULT.md) · [Latest release](https://github.com/mamahoos/iran-debian-survival-bootstrap/releases/latest) (offline tarball)

## Who this is for / not for

| | |
| --- | --- |
| **Yes** | Your Debian box **in Iran**; you plan to operate through **domestic mirrors and DNS** when intl routes are gone. |
| **No** | Overseas servers “close to users in Iran” — use normal Debian mirrors and your region’s infra instead. |
| **No** | Greenfield installs that still have reliable **international** egress; you do not need Arvan-first defaults. |

Design thread: [ADR 0001 — Iran mirror-first](docs/adr/0001-iran-mirror-first.md).

## Quick start (on the server)

Fresh Debian (Bookworm / Trixie) **in Iran**, SSH as `root` or a sudo user:

```bash
git clone --recurse-submodules git@github.com:mamahoos/iran-debian-survival-bootstrap.git
cd iran-debian-survival-bootstrap
./bootstrap.sh
```

If `apt update` fails with **403**, `./bootstrap.sh` retries automatically; or run `./scripts/apply-arvan-apt-prebootstrap.sh bookworm` (use your codename).

When GitHub is unreachable from the server, sync from a machine that still has access: `./scripts/sync-repo-to-server.sh user@host /path/on/server`.

## Run from your laptop over SSH

1. Edit `inventory/hosts.yml` under `servers:` with `ansible_host` / `ansible_user`.
2. Clone with submodules locally.
3. Install collections: `ansible-galaxy collection install -r requirements.yml -p ./collections`
4. `ansible-playbook playbooks/site.yml --limit servers`

The `dotfiles` role **rsyncs** `vendor/dot-files` from your laptop to the server (GitHub is not required on the server).

## What gets applied

| Area | Behavior |
| --- | --- |
| APT | `https://mirror.arvancloud.ir/debian` + `debian-security` (DEB822) |
| DNS | `185.97.115.42/43` via `systemd-resolved` (override in `group_vars`) |
| User | `mamahoos` + your SSH public key + passwordless sudo (automation); tighten later if you want |
| SSH | key-only, `AllowUsers`, modern ciphers, optional TCP forwarding |
| Packages | `tree`, `fzf`, `tmux`, `nvim`, `vim`, `bat`, `rg`, `fd`, `htop`, `fail2ban`, … |
| Docker | `docker.io` + `docker-compose-plugin` from Debian; registry mirror `docker.arvancloud.ir` |
| Monitoring | `prometheus-node-exporter` (localhost by default; open to CIDRs via vars) |
| Firewall | UFW: deny in, allow SSH (+ optional metrics networks) |
| Dotfiles | Submodule [`mamahoos/dot-files`](https://github.com/mamahoos/dot-files) → `make install-standard` |

## Configuration

Edit files under `inventory/group_vars/all/` (see [inventory/group_vars/all/README.md](inventory/group_vars/all/README.md)):

- `01-identity.yml` / Vault — SSH keys
- `90-monitoring.yml` — `node_exporter_public_networks` for Prometheus `:9100`
- `25-dns.yml` — DNS if your domestic resolvers change
- `50-docker.yml` — extra registry mirrors
- `40-packages.yml` — `optional_packages` (`eza` may be missing on Bookworm)

Tagged runs:

```bash
ansible-playbook playbooks/site.yml --limit local --tags firewall,docker
```

## Submodule

```bash
git submodule update --init --recursive
```

Path: `vendor/dot-files` → `https://github.com/mamahoos/dot-files.git`.

## Security notes

- Review `ssh_permit_root_login` and sudo NOPASSWD before exposing the host to the open internet.
- Default `node_exporter` binds to **127.0.0.1** until you set `node_exporter_public_networks`.
- After first login as `mamahoos`, consider removing `/etc/sudoers.d/mamahoos-ansible` and using normal sudo.

## License

MIT — see [LICENSE](LICENSE).