#!/usr/bin/env bash
set -euo pipefail

repo_root="$(git -C "$(dirname "$0")" rev-parse --show-toplevel)"
cd "$repo_root"

branch="$(git branch --show-current)"
if [[ "$branch" != "beta" ]]; then
    echo "Run this from the beta branch (current: ${branch:-detached HEAD})." >&2
    exit 1
fi

if [[ -n "$(git status --porcelain)" ]]; then
    echo "Commit or stash local changes before updating upstream." >&2
    exit 1
fi

echo "Fetching upstream beta..."
git fetch https://github.com/ukanth/afwall.git beta
echo "Merging upstream beta..."
git merge --no-edit FETCH_HEAD

echo "Upstream beta merged. Push beta to your fork to start the Android CI workflow."
echo "The workflow uploads the APK under Actions > Android CI > build-artifacts."
