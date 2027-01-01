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

echo "==> Bootstrap packages (ansible, git, rsync)"
if require_cmd apt-get; then
  sudo apt-get update || true
  sudo apt-get install -y --no-install-recommends \
    ansible \
  ca-certificates \
  git \
  python3 \
  python3-apt \
  rsync \
  sudo
fi

echo "==> Ansible collections"
ansible-galaxy collection install -r requirements.yml -p "${ROOT}/collections"

echo "==> Converge (local connection)"
ansible-playbook playbooks/site.yml --limit local "$@"