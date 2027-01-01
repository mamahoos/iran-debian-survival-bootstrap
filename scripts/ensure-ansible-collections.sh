#!/usr/bin/env bash
# Install ansible.posix + community.general without galaxy.ansible.com when possible.
# Set BUNDLE_FOR_OFFLINE=1 (release tarball / sync) to always vendor under ./collections.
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

if collection_ready; then
  echo "Ansible collections ready under ${COLLECTIONS_DIR}"
  exit 0
fi

if system_collections_ready && [[ "${BUNDLE_FOR_OFFLINE:-0}" != "1" ]]; then
  echo "Ansible collections ready (Debian packages under /usr/share/ansible)"
  exit 0
fi

echo "==> Ansible collections (domestic APT deb packages first, then vendor ./collections)"

if [[ "${BUNDLE_FOR_OFFLINE:-0}" != "1" ]] && command -v apt-get >/dev/null 2>&1; then
  sudo apt-get install -y --no-install-recommends \
    ansible-collection-ansible-posix \
    ansible-collection-community-general \
    2>/dev/null || true
fi

if collection_ready; then
  exit 0
fi

if system_collections_ready && [[ "${BUNDLE_FOR_OFFLINE:-0}" != "1" ]]; then
  exit 0
fi

if command -v ansible-galaxy >/dev/null 2>&1 && [[ -f "${REQUIREMENTS}" ]]; then
  mkdir -p "${COLLECTIONS_DIR}"
  ansible-galaxy collection install -r "${REQUIREMENTS}" -p "${COLLECTIONS_DIR}" --force
fi

if collection_ready; then
  exit 0
fi

echo "ERROR: ansible.posix and community.general are required." >&2
echo "On the server (intl cut): install ansible-collection-* from Arvan APT, or use a" >&2
echo "release tarball / rsync tree that includes ./collections." >&2
exit 1