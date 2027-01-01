# Changelog

All notable changes to this project are documented here. Version follows [VERSION](VERSION) and git tags `v*`.

## [Unreleased]

### Changed

- Offline bootstrap: no `.git` required; collections via Debian packages or bundled `./collections`; tarball/sync include collections; `ensure-*` helper scripts.
- Branding: **Iran Debian Survival Bootstrap** — repo `iran-debian-survival-bootstrap`; docs stress **Iran-only** and **full intl-cutoff** scope (not for overseas servers).
- Documentation: English only (`docs/*.md`); removed `*.fa.md` files.
- Release tarball prefix: `iran-debian-survival-bootstrap-*.tar.gz`.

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