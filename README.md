# Semantic Atlas website

Hugo source for the Semantic Atlas website and reusable brand assets. The copy describes the project at its early-development stage; keep it and the privacy page aligned with the plugin README when features change.

Use extensionless URLs for pages. The plugin feature page lives at `/obsidian/` and the privacy page at `/privacy/`; the previous `/privacy.html` provides a client-side compatibility redirect.

The Obsidian page uses desktop and Android screenshots from the plugin repository's synthetic demonstration vault. The desktop campaign was refreshed on 2 December 2026; the mobile screenshots are from an earlier development build. Keep captions and screenshots aligned with the builds they show.

## Develop

Install Hugo 0.170.1 or later, then run `just serve`. Run `just check` to build the site and verify its essential output. The site has no Hugo theme or JavaScript dependency. Fonts load from Google Fonts, with system fallbacks. The theme selector defaults to the system preference and stores an explicit auto, light or dark choice in browser local storage.

Dependabot checks GitHub Actions weekly. Hugo is downloaded directly in the workflow and must be updated separately.

The SVG logo, banner and social card are in `static/brand/`. See [the brand guide](docs/BRAND.md). GitHub Pages can build the site using the included workflow after Pages is configured to use GitHub Actions.

Assisted-by: AI
