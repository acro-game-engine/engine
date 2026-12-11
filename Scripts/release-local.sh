#!/usr/bin/env bash
# Tags an engine release and pushes the tag; publish the GitHub Release for it with the changelog's
# notes (`gh release create vX.Y.Z --notes-file <notes>`). The engine
# is released as source (a Swift package: depend on a version tag); the editor's archives
# (Editor.app, the Windows MSI and zip, the Linux tarball) are built and released by
# github.com/acro-game-engine/editor.
#
#   Scripts/release-local.sh              tag vX.Y.Z, push main and the tag
#   Scripts/release-local.sh --check      only run the checks below
#
# Before running: move the CHANGELOG's Unreleased entries under "## [X.Y.Z] - date" (X.Y.Z from
# Scripts/version.sh) and commit (the pre-commit hook may bump the version: re-check
# Scripts/version.sh after committing). Needs a clean tree on main.
set -euo pipefail
cd "$(dirname "$0")/.."

check_only=0
case ${1:-} in
    --check) check_only=1 ;;
    "") ;;
    *) echo "usage: Scripts/release-local.sh [--check]" >&2; exit 2 ;;
esac

version=$(Scripts/version.sh)
tag="v$version"
fail() { echo "release-local.sh: $*" >&2; exit 1; }

git diff --quiet HEAD -- || fail "commit or stash your changes first"
[ "$(git rev-parse --abbrev-ref HEAD)" = main ] || fail "release from main"
grep -q "^## \[$version\]" CHANGELOG.md || fail "CHANGELOG.md has no \"## [$version]\" section"
git rev-parse -q --verify "refs/tags/$tag" >/dev/null && fail "tag $tag already exists"
git ls-remote --exit-code --tags origin "$tag" >/dev/null 2>&1 && fail "tag $tag already exists on origin"

if [ "$check_only" = 1 ]; then
    echo "Ready to release $tag."
    exit 0
fi

git tag "$tag"
git push origin main "$tag"
echo "Pushed $tag. Now publish its GitHub Release: gh release create $tag --notes-file <the changelog section>"
