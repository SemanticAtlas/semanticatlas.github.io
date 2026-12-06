# Maintenance

Dependabot checks the GitHub Actions used by this repository every week and proposes updates as pull requests. Review the release notes and CI before merging.

The Hugo binary is downloaded directly in the Pages workflow, so Dependabot does not update it. When upgrading Hugo, update the workflow and the minimum version in the README, then run `just check` with that version.

Use extensionless page links and preserve existing addresses when pages move. GitHub Pages serves `/privacy/` from `static/privacy/index.html`; the old `/privacy.html` is a client-side redirect with a fallback link.

Keep the project list aligned with the organization profile. The optional Semantic Atlas MCP companion is a separate desktop-only extension; its server starts stopped, defaults to read-only access and requires human approval for note edits.

Property-link images use the public Semantic Atlas demo vault and plugin 0.6.0; avoid personal vault content.

Mobile screenshots use the example vault, English UI and synthetic modification dates for the timeline. Remove device status and navigation bars before publishing screenshots.
