# personal-debian-bootstrap

Ansible playbook for a **personal Debian server** in Iran: domestic APT mirrors (Arvan), DNS, SSH hardening, UFW, Docker (with `docker.arvancloud.ir`), `node_exporter`, and **dot-files** (`make install-standard`).

Designed for **international connectivity dying** while **domestic mirrors** stay up.

**Config (categorized):** [inventory/group_vars/all/README.md](inventory/group_vars/all/README.md) · [docs/CONFIG.fa.md](docs/CONFIG.fa.md) · Version: `VERSION` (release: `./scripts/release.sh patch`)

## Quick start (on the server)

Fresh Debian (Bookworm / Trixie), SSH as `root` or a sudo user:

```bash
git clone --recurse-submodules git@github.com:mamahoos/personal-debian-bootstrap.git
cd personal-debian-bootstrap
./bootstrap.sh
```

If `apt update` fails with **403**, `./bootstrap.sh` retries automatically; or run `./scripts/apply-arvan-apt-prebootstrap.sh bookworm` (use your codename).

Persian guide: [docs/README.fa.md](docs/README.fa.md). Offline deploy: `./scripts/sync-repo-to-server.sh user@host /path/on/server`.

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
| DNS | `185.97.115.42/43` via `systemd-resolved` (override in `group_vars/all.yml`) |
| User | `mamahoos` + your SSH public key + passwordless sudo (automation); tighten later if you want |
| SSH | key-only, `AllowUsers`, modern ciphers, optional TCP forwarding |
| Packages | `tree`, `fzf`, `tmux`, `nvim`, `vim`, `bat`, `rg`, `fd`, `htop`, `fail2ban`, … |
| Docker | `docker.io` + `docker-compose-plugin` from Debian; registry mirror `docker.arvancloud.ir` |
| Monitoring | `prometheus-node-exporter` (localhost by default; open to CIDRs via vars) |
| Firewall | UFW: deny in, allow SSH (+ optional metrics networks) |
| Dotfiles | Submodule [`mamahoos/dot-files`](https://github.com/mamahoos/dot-files) → `make install-standard` |

## Configuration

Edit `inventory/group_vars/all.yml`:

- `ssh_authorized_keys` — additional keys
- `node_exporter_public_networks` — e.g. `10.0.0.0/8` so Prometheus can scrape `:9100`
- `dns_servers` — if Arvan DNS changes on the national network
- `docker_registry_mirrors` — add more Iranian registries if needed
- `optional_packages` — `eza` may be missing on Bookworm; install a local `.deb` or use Trixie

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