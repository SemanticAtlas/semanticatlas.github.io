#!/bin/sh
set -eu
test -s .github/dependabot.yml
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
hugo --destination "$out" --panicOnWarning
for f in index.html privacy.html screenshots/link-graph-desktop.png screenshots/physics-desktop.png screenshots/space-3d-desktop.png brand/logo.svg brand/github-avatar.png brand/banner.svg brand/social-card.svg; do test -s "$out/$f"; done
grep -q 'APPLICATION-INDEPENDENT' "$out/index.html"
grep -q 'Early development' "$out/index.html"
grep -q 'suggested links' "$out/index.html"
grep -q 'privacy.html' "$out/index.html"
grep -q 'screenshots/link-graph-desktop.png' "$out/index.html"
grep -q 'screenshots/physics-desktop.png' "$out/index.html"
grep -q 'screenshots/space-3d-desktop.png' "$out/index.html"
grep -q 'Google Fonts' "$out/privacy.html"
grep -q 'semantic-atlas-models' "$out/index.html"
echo 'Site checks passed.'
