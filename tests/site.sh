#!/bin/sh
set -eu
test -s .github/dependabot.yml
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
hugo --destination "$out" --panicOnWarning
for f in index.html obsidian/index.html privacy/index.html privacy.html theme.js screenshots/link-graph-desktop.png screenshots/physics-desktop.png screenshots/space-3d-desktop.png screenshots/related-notes-desktop.png screenshots/explorer-desktop.png screenshots/landscape-desktop.png screenshots/clusters-desktop.png screenshots/model-consent-desktop.png screenshots/graph-expanded-mobile.png screenshots/explorer-mobile.png screenshots/landscape-mobile.png brand/logo.svg brand/github-avatar.png brand/banner.svg brand/social-card.svg; do test -s "$out/$f"; done
for page in index.html obsidian/index.html privacy/index.html; do
  grep -q 'id="theme-choice"' "$out/$page"
  grep -q 'theme.js' "$out/$page"
done
node tests/theme.cjs
grep -q 'APPLICATION-INDEPENDENT' "$out/index.html"
grep -q 'Early development' "$out/index.html"
grep -q 'suggested links' "$out/index.html"
grep -q 'href="/privacy/"' "$out/index.html"
grep -q 'href="/obsidian/"' "$out/index.html"
grep -q 'https://community.obsidian.md/plugins/semantic-atlas' "$out/obsidian/index.html"
grep -q 'obsidian://show-plugin?id=semantic-atlas' "$out/obsidian/index.html"
grep -q 'https://github.com/SemanticAtlas/semantic-atlas-demo-vault' "$out/obsidian/index.html"
grep -q 'id="install"' "$out/obsidian/index.html"
grep -q 'https://forum.obsidian.md/t/semantic-atlas-for-obsidian-explore-your-vault-by-meaning-semantic-search-maps-graphs-local-first/122574' "$out/obsidian/index.html"
grep -q 'Obsidian 1.13.4' "$out/obsidian/index.html"
if grep -q 'not yet in the Obsidian community' "$out/obsidian/index.html" "$out/index.html"; then
  echo 'The plugin is in the Obsidian community directory' >&2
  exit 1
fi
for image in related-notes-desktop link-graph-desktop landscape-desktop clusters-desktop explorer-desktop physics-desktop space-3d-desktop over-time-desktop structure-desktop ask-vault-desktop sources-review-desktop statistics-desktop model-consent-desktop graph-expanded-mobile local-graph-settings-mobile explorer-mobile landscape-mobile clusters-mobile over-time-mobile focus-2d-mobile focus-3d-mobile; do
  test -s "$out/screenshots/$image.png"
  grep -q "screenshots/$image.png" "$out/obsidian/index.html"
done
for image in property-links-all-desktop property-links-filtered-desktop; do
  test -s "$out/screenshots/$image.png"
  grep -q "screenshots/$image.png" "$out/obsidian/index.html"
done
grep -q 'filter by property name' "$out/obsidian/index.html"
grep -q 'url=/privacy/' "$out/privacy.html"
grep -q 'screenshots/link-graph-desktop.png' "$out/index.html"
grep -q 'screenshots/physics-desktop.png' "$out/index.html"
grep -q 'screenshots/space-3d-desktop.png' "$out/index.html"
grep -q 'Google Fonts' "$out/privacy/index.html"
grep -q 'semantic-atlas-models' "$out/index.html"
grep -q 'https://github.com/SemanticAtlas/semantic-atlas-demo-vault' "$out/index.html"
grep -q 'Semantic Atlas example vault' "$out/index.html"
grep -q 'semantic-atlas-pwo' "$out/index.html"
grep -q 'https://github.com/SemanticAtlas/semantic-atlas-obsidian-mcp' "$out/index.html"
grep -q 'Semantic Atlas MCP' "$out/index.html"
grep -q 'https://github.com/SemanticAtlas/orbit-gizmo' "$out/index.html"
if grep -q 'github.com/s-celles/orbit-gizmo' "$out/index.html"; then
  echo 'Orbit Gizmo links must use its current repository' >&2
  exit 1
fi
grep -q 'https://community.obsidian.md/plugins/semantic-atlas' "$out/index.html"
grep -q 'not a commitment to ship' "$out/index.html"
grep -q 'ground grid and stars' "$out/index.html"
grep -q 'may contain selected note text' "$out/privacy/index.html"
for title in 'Semantic Atlas for Obsidian' 'Semantic Atlas for Progressive Web Office' 'Semantic Atlas models' 'Orbit Gizmo' 'Semantic Atlas core' 'Semantic Atlas engine' 'Semantic Atlas web'; do grep -q "$title" "$out/index.html"; done
if grep -E 'href="(/|https://semanticatlas\.github\.io/)[^"]*\.html([#?][^"]*)?"' "$out/index.html" "$out/privacy/index.html" "$out/obsidian/index.html"; then
  echo 'Navigation links must use extensionless URLs' >&2
  exit 1
fi
echo 'Site checks passed.'
