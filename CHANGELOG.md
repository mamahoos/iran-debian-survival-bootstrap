# Changelog

All notable changes to this project are documented here. Version follows [VERSION](VERSION) and git tags `v*`.

## [Unreleased]

## [1.2.0] - 2027-01-01

### Changed

- **Iran Debian Survival Bootstrap** — repo `iran-debian-survival-bootstrap`; docs stress **Iran-only** hosts and **full international internet cutoff** (not for overseas servers).
- Offline bootstrap: no `.git` on server; Ansible collections from Debian packages or bundled `./collections`; release tarball and `sync-repo-to-server.sh` ship collections; `ensure-*` helper scripts.
- Release artifacts: `iran-debian-survival-bootstrap-*.tar.gz`; release workflow syntax-checks the unpacked tarball.
- Pinned Ansible collection versions in `requirements.yml`.
- Documentation English-only (`docs/*.md`).

## [1.1.0] - 2026-01-01

### Added

- `docs/START.md` — critical bootstrap checklist.
- Restic backup role (`45-backup.yml`, tags `backup`/`restic`).
- Ansible Vault flow (`docs/VAULT.md`, `98-secrets.yml.example`, `vault-init.sh`).

## [1.0.1] - 2026-01-01

### Fixed

- CI: pin ansible-core/ansible-lint via pip; fix `collections_path` in ansible.cfg.
- ansible-lint: config + YAML formatting; monitoring defaults template.

## [1.0.0] - 2026-01-01

### Changed

- Split `group_vars` into categorized files under `inventory/group_vars/all/`.
- Package lists: essential / CLI tools / ops / optional.
- Release workflow: tagged `v*` builds GitHub Release + tarball.

### Added

- Iran-first Debian bootstrap: Arvan APT, DNS, SSH, UFW, fail2ban, Docker mirrors, node_exporter, dot-files submodule.