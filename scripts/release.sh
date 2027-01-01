#!/usr/bin/env bash
# Bump VERSION, commit, tag vX.Y.Z, push (triggers GitHub Release workflow).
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

echo "Created v${next}. Push with:"
echo "  git push origin main && git push origin v${next}"