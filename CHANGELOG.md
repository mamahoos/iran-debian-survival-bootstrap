# Changelog

All notable changes to this project are documented here. Version follows [VERSION](VERSION) and git tags `v*`.

## [Unreleased]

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