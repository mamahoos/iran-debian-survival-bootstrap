#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

version="$(tr -d '[:space:]' < VERSION)"
name="personal-debian-bootstrap-${version}"

git submodule update --init --recursive

tmpdir="$(mktemp -d)"
trap 'rm -rf "$tmpdir"' EXIT

rsync -a \
  --exclude .git \
  --exclude collections \
  "$ROOT/" "$tmpdir/$name/"

tar -C "$tmpdir" -czf "${ROOT}/${name}.tar.gz" "$name"
echo "${ROOT}/${name}.tar.gz"