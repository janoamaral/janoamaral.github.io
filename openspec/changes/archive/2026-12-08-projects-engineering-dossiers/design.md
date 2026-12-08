# Design: Projects — Engineering Dossiers

## Overview
This design implements a bilingual, evidence-driven projects catalog for Jekyll using static generation. It introduces a dossier-first content model and deterministic pagination without runtime data fetches.

## Architecture

### Content layers
1. **Evidence layer**: audit artifact with repository-level evidence and publication decisions.
2. **Content layer**: project metadata + localized dossier content.
3. **Presentation layer**: paginated index and dossier pages.

### Data model
Use a project content structure that separates shared metadata from localized editorial copy.

#### Shared metadata fields
- `project_id` (stable unique id)
- `slug` (stable route slug)
- `category`
- `featured` (boolean)
- `priority` (integer)
- `published` (boolean)
- `verified_at` (date)
- `tags[]` (includes `LOCAL AI` where applicable)
- `links` (source/docs/demo/articles)
- `tech[]`
- `evidence[]` (url/path + commit SHA where available)
- optional `metrics` with required `observed_at` when shown

#### Localized fields (per language)
- `title`
- `tagline`
- `summary`
- `capabilities[]` (2–4)
- `architecture_text`
- `body` (editorial explanation)
- localized alt text and labels

## Routing
Illustrative target routes (adapt to existing site conventions):
- ES index: `/proyectos/`
- ES page n: `/proyectos/pagina/<n>/`
- ES dossier: `/proyectos/<slug>/`
- EN index: `/en/projects/`
- EN page n: `/en/projects/page/<n>/`
- EN dossier: `/en/projects/<slug>/`

## Pagination
- Configurable `per_page`, default `6`.
- Static HTML controls: prev/next/numeric.
- Canonical page 1 is index route.
- No page artifacts for empty or impossible pages.

If existing pagination plugin does not support collections in current build pipeline, use deterministic pre-generation within repository-managed build process.

## Language-switch behavior
- Dossier -> same `project_id` localized entry when available.
- If unavailable, fallback to target-language index with explicit message.
- Index page N -> page N in target language when available; else page 1.

## Ordering strategy
Sort by:
1. `featured` desc
2. `priority` desc
3. `slug` asc

Initial editorial order priorities:
1. tokyo-night-tmux
2. eniac-dev-environment
3. sparkle-cli
4. pseudo-coder
5. remaining projects by evidence and editorial quality

## Visual system constraints
- Preserve global site tokens/components for header/footer.
- Dossier visuals use shared grammar, not uniform hardware styling.
- `LOCAL AI` tag appears in card and masthead where tagged.
- No default “active” status display.
- `preview` / `coming soon` only when explicitly instructed.

## Components (logical contracts)
- `project-card`
- `project-hero`
- `project-capabilities`
- `project-architecture`
- `project-facts`
- `project-resources`
- `project-pagination`

Each component must support missing optional fields gracefully.

## Evidence and audit
Add and maintain `docs/projects-audit.md` as reproducible publication ledger:
- repo
- decision (`publish`, `group`, `omit`, `draft`)
- justification
- evidence link(s)
- commit SHA
- review date
- visual direction

## Accessibility
- Full keyboard support.
- No critical hover-only information.
- Proper heading hierarchy.
- Alt text localized.
- Decorative visuals marked appropriately.

## Risks and mitigations
- **Risk**: incomplete evidence for some projects.
  - **Mitigation**: keep draft/unpublished until evidence threshold is met.
- **Risk**: i18n mismatch and route drift.
  - **Mitigation**: use stable `project_id` mapping and explicit fallback rules.
- **Risk**: plugin limitation for collection pagination.
  - **Mitigation**: deterministic pre-generation strategy scoped to projects routes.
