#!/usr/bin/env bash
# Bump VERSION, commit, tag vX.Y.Z, push main + tag (triggers GitHub Release workflow).
# Update CHANGELOG [Unreleased] → dated section before running.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

bump="${1:-}"
if [[ ! "$bump" =~ ^(patch|minor|major)$ ]]; then
  echo "Usage: $0 patch|minor|major" >&2
  exit 1
fi

current="$(tr -d '[:space:]' < VERSION)"
IFS=. read -r major minor patch <<<"$current"
case "$bump" in
  patch) patch=$((patch + 1)) ;;
  minor) minor=$((minor + 1)); patch=0 ;;
  major) major=$((major + 1)); minor=0; patch=0 ;;
esac
next="${major}.${minor}.${patch}"

echo "$next" > VERSION
git add VERSION
git commit -m "chore: release v${next}"

git tag -a "v${next}" -m "Release v${next}"

git push origin main
git push origin "v${next}"

echo "Released v${next} — GitHub Release workflow will attach the tarball."