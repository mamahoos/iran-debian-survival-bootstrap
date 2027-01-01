#!/usr/bin/env bash
# Apply Arvan APT sources before the first successful apt update (403 on deb.debian.org).
set -euo pipefail

SUITE="${1:-}"
if [[ -z "$SUITE" ]]; then
  if command -v lsb_release >/dev/null 2>&1; then
    SUITE="$(lsb_release -cs)"
  else
    echo "Usage: $0 <debian-codename>   # bookworm, trixie, …" >&2
    exit 1
  fi
fi

MIRROR_HOST="${APT_MIRROR_HOST:-mirror.arvancloud.ir}"
DEST="/etc/apt/sources.list.d/ansible-arvan-debian.sources"

sudo tee "$DEST" >/dev/null <<EOF
Types: deb
URIs: https://${MIRROR_HOST}/debian
Suites: ${SUITE} ${SUITE}-updates
Components: main contrib non-free non-free-firmware
Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg

Types: deb
URIs: https://${MIRROR_HOST}/debian-security
Suites: ${SUITE}-security
Components: main contrib non-free non-free-firmware
Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg
EOF

sudo tee /etc/apt/sources.list >/dev/null <<'EOF'
# Managed by iran-debian-survival-bootstrap (pre-bootstrap). See ansible-arvan-debian.sources.
EOF

sudo rm -f /etc/apt/sources.list.d/debian.sources
echo "Wrote ${DEST} for suite=${SUITE}. Run: sudo apt update"