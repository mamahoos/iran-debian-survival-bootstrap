#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

version="$(tr -d '[:space:]' < VERSION)"
name="iran-debian-survival-bootstrap-${version}"

git submodule update --init --recursive
BUNDLE_FOR_OFFLINE=1 "${ROOT}/scripts/ensure-ansible-collections.sh"

tmpdir="$(mktemp -d)"
trap 'rm -rf "$tmpdir"' EXIT

rsync -a \
  --exclude .git \
  "$ROOT/" "$tmpdir/$name/"

tar -C "$tmpdir" -czf "${ROOT}/${name}.tar.gz" "$name"
echo "${ROOT}/${name}.tar.gz"