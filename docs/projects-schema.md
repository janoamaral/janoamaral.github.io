# Projects Content Schema

Contract for the `projects-engineering-dossiers` change. Two content layers, one presentation layer.

## Layer 1 — Shared facts: `_data/projects.yml`

One entry per project, keyed by `id`. Facts only — no editorial narrative. Fields:

| Field | Required | Notes |
|---|---|---|
| `id` | yes | Stable unique key; also used as dossier `project_id` and (usually) route slug |
| `name` | yes | Display name |
| `repository` | yes | Canonical source URL |
| `category` | yes | One of `_data/taxonomy.yml` category ids |
| `featured` | yes | Editorial flag (home selection); ordering uses `priority` |
| `priority` | yes | **Unique integer**; higher renders earlier. Invariant: uniqueness makes ordering deterministic (featured band, then priority desc, slug asc as unreachable tie-break) |
| `display_order` | legacy | Mirrors `priority`; removed when index switches to collection pagination (Task 5) |
| `technologies` | yes | List; cards show up to 3 |
| `tags` | yes | May include `local-ai` → renders `LOCAL AI` badge (Task 7) |
| `license` | yes | SPDX id or `null` (never guess; `NOASSERTION` when GitHub cannot resolve) |
| `verified_at` | yes | ISO date of last evidence review |
| `evidence` | yes | List of `{note, url}`; minimum one entry; notes state the fact, URL points at it |
| `status` | yes | `public` or `archived` — **factual GitHub state only**; no invented states. Default presentation is active; `archived` shown only when GitHub-confirmed (typewriter) |
| `homepage` | optional | Docs/demo/site URL |
| `related_repositories` | optional | Family repos, `{name, url}` (typewriter family) |
| `metrics` | optional | `{stars, forks, observed_on}` — rendering ignores metrics without `observed_on`; `forks` may be absent |
| `summary.es` / `summary.en` | legacy | Kept until Task 5 removes the legacy index render |

## Layer 2 — Localized dossiers: `_projects/` collection

One Markdown file per project **per language**. ES at `_projects/<slug>.md`, EN at `_projects/en/<slug>.md`. Same `project_id`, same slug, reciprocal `translation` front matter.

```yaml
---
layout: project
project_id: tokyo-night-tmux      # joins to Layer 1 via site.data.projects
lang: es
locale: es                        # paginate-v2 language filter
title: Tokyo Night Tmux           # localized display name
tagline: One-line editorial claim
summary: 40–80 words, what it does and for whom
category: developer-tooling       # duplicated from Layer 1 for pagination-level sorting only
priority: 100                      # MUST equal Layer 1 priority (pagination sort key)
permalink: /proyectos/tokyo-night-tmux/
translation: /en/projects/tokyo-night-tmux/
hero:
  src: /assets/projects/tokyo-night-tmux/hero.png   # optional until assets exist
  alt: localized alt text
  kind: screenshot | diagram | concept            # concept must be labeled as such
capabilities:                     # 2–4 modules, each a real evidenced capability
  - title: ...
    description: ...
architecture_text: Accessible equivalent of the technical panel/diagram
published: true                   # false → excluded from index and not linked
---

Editorial body (250–600 words): problem, approach, verified decisions,
current state, author contribution.
```

Rules:

- `published: false` dossiers are excluded from the paginated index and must not be linked from anywhere public (draft control per spec).
- **YAML pitfall (learned the hard way):** a `colon+space` inside an unquoted plain scalar (e.g. `description: ... for pipes: resolves ...`) silently breaks front matter parsing. Jekyll renders the doc as data-less raw content at the collection template URL and prints no warning. Keep `: ` out of plain scalars; use sentences, semicolons, or quote the string. `>-` block scalars (summaries, `architecture_text`) tolerate colons. Follow `docs/editorial-voice.md` for project copy.
- `priority` in a collection doc MUST equal the shared-data `priority` — the schema depends on it for deterministic pagination.
- Claims in `capabilities`, `architecture_text`, and body must be traceable to `evidence` in Layer 1 or to the repo README; unverifiable claims are removed, not softened.
- Conceptual (non-screenshot) heroes must set `kind: concept`; never present generated or conceptual images as real captures.
- Typewriter family: ONE dossier (`typewriter`); sibling repos render from `related_repositories` in the resources section only.

## Layer 3 — Presentation

- Index: `/proyectos/` (ES) and `/en/projects/` (EN), paginated over the `projects` collection filtered by `locale`, 6 per page (configurable via pagination front matter).
- Dossier routes: `/proyectos/<slug>/` and `/en/projects/<slug>/`.
- Language switch: dossier → counterpart `translation` URL; paginated index page N → page N in the other language when it exists, else that language's page 1 (implemented via per-page `translation` front matter, Task 8).
- Cards link to the local dossier URL (never directly to GitHub).

## Maintenance

- Metrics refresh is a manual, diff-reviewed data edit: update values + `observed_on` together. No runtime GitHub fetches.
- New evidence → append to `evidence` + bump `verified_at`.
- New categories require a taxonomy edit (`_data/taxonomy.yml`); the category set is closed.
