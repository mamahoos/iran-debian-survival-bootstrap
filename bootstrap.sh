#!/usr/bin/env bash
# First-boot helper on a fresh Debian host (run as a user with sudo).
# Works from git clone, release tarball, or rsync tree (no .git required).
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

echo "==> APT (retry with Arvan mirror on failure)"
if require_cmd apt-get; then
  if ! sudo apt-get update; then
    echo "apt update failed — switching to Arvan mirror via scripts/apply-arvan-apt-prebootstrap.sh"
    "${ROOT}/scripts/apply-arvan-apt-prebootstrap.sh"
    sudo apt-get update
  fi
  sudo apt-get install -y --no-install-recommends \
    ansible \
    ansible-collection-ansible-posix \
    ansible-collection-community-general \
    ca-certificates \
    git \
    python3 \
    python3-apt \
    rsync \
    sudo || {
    echo "Some packages missing from mirror — retrying minimal ansible set" >&2
    sudo apt-get install -y --no-install-recommends \
      ansible \
      ca-certificates \
      git \
      python3 \
      python3-apt \
      rsync \
      sudo
  }
fi

if [[ " $* " == *" --skip-tags "* ]] && [[ " $* " == *" dotfiles "* ]]; then
  echo "==> Skipping dot-files vendor check (--skip-tags dotfiles)"
else
  "${ROOT}/scripts/ensure-dotfiles-vendor.sh"
fi

"${ROOT}/scripts/ensure-ansible-collections.sh"

export ANSIBLE_COLLECTIONS_PATH="${ROOT}/collections:${ANSIBLE_COLLECTIONS_PATH:-}"

echo "==> Converge (local connection)"
ansible-playbook playbooks/site.yml --limit local "$@"