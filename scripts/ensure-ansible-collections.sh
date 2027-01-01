#!/usr/bin/env bash
# Install ansible.posix + community.general without galaxy.ansible.com when possible.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
COLLECTIONS_DIR="${ROOT}/collections"
REQUIREMENTS="${ROOT}/requirements.yml"

collection_ready() {
  [[ -d "${COLLECTIONS_DIR}/ansible_collections/ansible/posix" ]] \
    && [[ -d "${COLLECTIONS_DIR}/ansible_collections/community/general" ]]
}

system_collections_ready() {
  [[ -d /usr/share/ansible/collections/ansible_collections/ansible/posix ]] \
    && [[ -d /usr/share/ansible/collections/ansible_collections/community/general ]]
}

if collection_ready || system_collections_ready; then
  echo "Ansible collections ready (./collections or Debian packages)"
  exit 0
fi

echo "==> Ansible collections (domestic APT deb packages first, then bundled tree)"

if command -v apt-get >/dev/null 2>&1; then
  sudo apt-get install -y --no-install-recommends \
    ansible-collection-ansible-posix \
    ansible-collection-community-general \
    2>/dev/null || true
fi

if collection_ready || system_collections_ready; then
  exit 0
fi

# Laptop / CI: vendor into ./collections (needs galaxy.ansible.com or pre-populated tree).
if command -v ansible-galaxy >/dev/null 2>&1 && [[ -f "${REQUIREMENTS}" ]]; then
  mkdir -p "${COLLECTIONS_DIR}"
  if ansible-galaxy collection install -r "${REQUIREMENTS}" -p "${COLLECTIONS_DIR}"; then
    collection_ready && exit 0
  fi
fi

if ! collection_ready && ! system_collections_ready; then
  echo "ERROR: ansible.posix and community.general are required." >&2
  echo "On the server (intl cut): ensure APT packages ansible-collection-ansible-posix and" >&2
  echo "ansible-collection-community-general install from your Arvan mirror, or sync/rsync a" >&2
  echo "repo tree that already contains ./collections (make collections on a connected machine)." >&2
  exit 1
fi