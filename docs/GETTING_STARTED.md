# Personal Debian server (Iran / domestic-first)

This repo bootstraps Debian for **loss of international internet**: Arvan APT mirrors, domestic DNS, hardened SSH, UFW, fail2ban, Docker with Iranian registry mirrors, `node_exporter`, and dot-files (`make install-standard`).

## Hostname

Per machine, use `inventory/host_vars/`; the filename must match the host in `inventory/hosts.yml`:

| How you run | File |
| --- | --- |
| `./bootstrap.sh` on the server (`--limit local`) | `inventory/host_vars/localhost.yml` |
| From laptop (`servers.edge-01`) | `inventory/host_vars/edge-01.yml` |

```yaml
system_hostname: atlas
system_hostname_fqdn: atlas.internal   # optional
```

Copy from `inventory/host_vars/localhost.yml.example`.

## Security (UFW / fail2ban / SSH)

Defaults live under `inventory/group_vars/all/`:

- SSH key-only; TCP forwarding off by default
- UFW: deny inbound; SSH `ufw limit` unless you set fixed IPs
- For strict access: `ufw_ssh_restrict_networks: ["IP/32"]` in `host_vars`
- fail2ban with `banaction=ufw` and `recidive` jail
- Unattended upgrades: security pocket only

## On the server

```bash
git clone --recurse-submodules git@github.com:mamahoos/personal-debian-bootstrap.git
cd personal-debian-bootstrap
./bootstrap.sh
```

If `apt update` hits **403**, `./bootstrap.sh` retries with Arvan; or:

```bash
./scripts/apply-arvan-apt-prebootstrap.sh bookworm
sudo apt update
./bootstrap.sh
```

## Without GitHub (domestic network only)

From your laptop:

```bash
./scripts/sync-repo-to-server.sh mamahoos@SERVER /home/mamahoos/src/personal-debian-bootstrap
```

On the server:

```bash
cd ~/src/personal-debian-bootstrap && ./bootstrap.sh
```

## Monitoring

In `host_vars` or `90-monitoring.yml`:

```yaml
node_exporter_public_networks:
  - 10.0.0.0/8
```

UFW opens `:9100` only from those CIDRs.

## NTP

If international NTP is gone, set `chrony_ntp_servers` to your provider’s internal NTP; default is `rtcsync` only.

## After first login

1. `ssh_permit_root_login: "no"` in group_vars or host_vars  
2. `ssh_authorize_root_keys: false`  
3. Remove `/etc/sudoers.d/mamahoos-ansible` if you do not want NOPASSWD sudo  