#!/usr/bin/env bash
# First-boot helper on a fresh Debian host (run as a user with sudo).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

require_cmd() {
  command -v "$1" >/dev/null 2>&1
}

if ! require_cmd sudo; then
  echo "sudo is required." >&2
  exit 1
fi

if ! git rev-parse --git-dir >/dev/null 2>&1; then
  echo "Run this from a git clone of personal-debian-bootstrap." >&2
  exit 1
fi

echo "==> Submodules (dot-files)"
git submodule update --init --recursive

echo "==> APT (retry with Arvan mirror on failure)"
if require_cmd apt-get; then
  if ! sudo apt-get update; then
    echo "apt update failed — switching to Arvan mirror via scripts/apply-arvan-apt-prebootstrap.sh"
    "${ROOT}/scripts/apply-arvan-apt-prebootstrap.sh"
    sudo apt-get update
  fi
  sudo apt-get install -y --no-install-recommends \
    ansible \
    ca-certificates \
    git \
    python3 \
    python3-apt \
    rsync \
    sudo
fi

echo "==> Ansible collections (best-effort; Debian ansible package often suffices)"
ansible-galaxy collection install -r requirements.yml -p "${ROOT}/collections" || true

export ANSIBLE_COLLECTIONS_PATH="${ROOT}/collections:${ANSIBLE_COLLECTIONS_PATH:-}"

echo "==> Converge (local connection)"
ansible-playbook playbooks/site.yml --limit local "$@"