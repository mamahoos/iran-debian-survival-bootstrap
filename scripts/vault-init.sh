#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEST="${ROOT}/inventory/group_vars/all/98-secrets.yml"
EXAMPLE="${ROOT}/inventory/group_vars/all/98-secrets.yml.example"

if [[ -f "$DEST" ]]; then
  echo "Already exists: $DEST (use ansible-vault edit)" >&2
  exit 1
fi

cp "$EXAMPLE" "$DEST"
ansible-vault encrypt "$DEST"
echo "Created encrypted $DEST — edit: ansible-vault edit $DEST"