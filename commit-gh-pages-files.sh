#!/usr/bin/env bash
# Builds the site and commits the result to the gh-pages branch, checked out in public/.
# Does not publish; run `git push origin gh-pages` for that.
set -euo pipefail
cd "$(dirname "$0")"

if [ "$(git -C public branch --show-current 2>/dev/null)" != "gh-pages" ]; then
    echo "public/ is not a checkout of gh-pages. Run:" >&2
    echo "  rm -rf public && git fetch origin && git worktree prune && git worktree add public gh-pages" >&2
    exit 1
fi

# Build elsewhere first, so a failed build leaves public/ untouched.
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
hugo --gc --destination "$build"

# --delete removes pages that no longer exist; .git is the worktree link.
rsync -r --checksum --delete --exclude=/.git "$build"/ public/
git -C public add --all
if git -C public diff --cached --quiet; then
    echo "No changes to publish."
else
    git -C public commit -m "Publishing to gh-pages"
fi
