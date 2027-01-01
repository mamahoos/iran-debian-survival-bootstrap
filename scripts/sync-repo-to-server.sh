#!/usr/bin/env bash
# Push this repo to a server when GitHub is unreachable (rsync from laptop).
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 <ssh-user@host> <remote-path>" >&2
  echo "Example: $0 root@203.0.113.10 /root/iran-debian-survival-bootstrap" >&2
  exit 1
fi

TARGET="$1"
REMOTE_DIR="$2"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

git -C "$ROOT" submodule update --init --recursive
BUNDLE_FOR_OFFLINE=1 "${ROOT}/scripts/ensure-ansible-collections.sh"

rsync -avz --delete \
  --exclude .git \
  "$ROOT/" "$TARGET:$REMOTE_DIR/"

echo "On server: cd $REMOTE_DIR && ./bootstrap.sh"