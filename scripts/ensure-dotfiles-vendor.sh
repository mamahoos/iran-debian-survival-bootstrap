#!/usr/bin/env bash
# Ensure vendor/dot-files exists without GitHub (offline tarball/rsync) or via git submodule.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SUBMODULE="${ROOT}/vendor/dot-files"
INSTALL_SH="${SUBMODULE}/install.sh"

if [[ -f "${INSTALL_SH}" ]]; then
  exit 0
fi

if git -C "${ROOT}" rev-parse --git-dir >/dev/null 2>&1; then
  echo "==> dot-files submodule (git)"
  git -C "${ROOT}" submodule update --init --recursive
fi

if [[ ! -f "${INSTALL_SH}" ]]; then
  echo "ERROR: vendor/dot-files is missing (no install.sh)." >&2
  echo "From a connected machine: git submodule update --init --recursive, then rsync or" >&2
  echo "build a release tarball. Or run with --skip-tags dotfiles." >&2
  exit 1
fi