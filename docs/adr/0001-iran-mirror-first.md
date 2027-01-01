# ADR 0001: Iran mirror-first bootstrap

## Status

Accepted

## Context

This repository targets **Debian servers in Iran**, not hosts outside the country. It is optimized for **total loss of international internet** while domestic infrastructure remains.

Debian default mirrors and Docker Hub often return HTTP 403 from Iranian egress. National internet may remove international routes entirely while domestic CDNs remain.

## Decision

- APT via `mirror.arvancloud.ir` (DEB822), codename from facts.
- Docker from Debian packages (`docker.io`, `docker-compose-plugin`), not `download.docker.com`.
- Multiple `registry-mirrors` pointing at Iranian registries.
- DNS defaults to Arvan resolvers configurable in Ansible vars.
- Dot-files shipped as git submodule; remote runs use rsync from control node.

## Consequences

- Package versions track Debian, not latest Docker CE.
- `eza` may be absent on Bookworm; optional install or upgrade suite.
- ansible-galaxy may fail; Debian `ansible` package bundles common collections.