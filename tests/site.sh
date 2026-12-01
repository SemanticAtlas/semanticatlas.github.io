#!/bin/sh
set -eu
test -s .github/dependabot.yml
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
hugo --destination "$out" --panicOnWarning
for f in index.html brand/logo.svg brand/github-avatar.png brand/banner.svg brand/social-card.svg; do test -s "$out/$f"; done
grep -q 'APPLICATION-INDEPENDENT' "$out/index.html"
grep -q 'Early development' "$out/index.html"
grep -q 'are planned' "$out/index.html"
grep -q 'semantic-atlas-models' "$out/index.html"
echo 'Site checks passed.'
