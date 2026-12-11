# CONTEXT.md — Glossary of terms for the Comunidade Vitral site

## Glossary

- **content source**: The authoritative markdown files used for site content. Located in `docs/conteudo/novo/` for all pages except the Home page, which is sourced from `docs/conteudo/homepage.md`. (Decision: adopted per AGENTS.md; legacy root files moved to `docs_old/`.)
- **legacy archive**: Directory `docs_old/` containing markdown files and directories that are no longer used for the live site but retained for reference. Includes former `docs/conteudo/` root files (except homepage), `docs/propostas/`, `docs/openspec-legado/`, and `docs/raw/`.
- **design system**: The visual identity "Marca Nova" defined in `docs/specs/marca-nova.md` and implemented via CSS tokens in `css/tokens.css`.
- **deployment branch**: The Git branch `homologacao` whose root is served by GitHub Pages at `https://comunidadevitral.github.io/comunidade-vitral-site/`. The `main` branch is used only for explicit deploys.
- **salva**: Colloquial term meaning "commit and push to the `homologacao` branch".
- **salva em main**: Explicitly commit and push to the `main` branch for deploy.
- **página de links (linkbio)**: Operational link-in-bio page served from the site itself at `/links`, distinct from the institutional pages. Its focus is quick action (WhatsApp, subscription, daily devotion, giving) rather than presentation. Source of truth after migration is the site; the former Hopp page is retired.
- **WhatsApp institucional (1:1)**: The one-to-one conversation endpoint https://wa.me/5517996195302. Distinct from the WhatsApp group (community invite) and the WhatsApp channel (broadcast subscription, "ative o sininho").

## Notes

- The site is a static HTML/CSS/JS site with no build step.
- Header and footer are duplicated across all HTML pages; changes require updating each file.
- JavaScript is limited to `js/menu.js` for mobile menu toggle and desktop dropdown menus.
- The navigation menu has three thematic dropdowns on desktop (>= 1024px): A Vitral, A Jornada, Vida Comunitária, plus a primary CTA button "Visite-nos" on the right.
- Mobile menu (hamburger drawer) is unchanged and operational.
- The `/links` page is operational by design: it does not join the main navigation and is reachable only by its directly disclosed URL (e.g. QR Code, social bio); no other site page links to it. Event registration forms are out of its permanent inventory; they join only while an event is active.
