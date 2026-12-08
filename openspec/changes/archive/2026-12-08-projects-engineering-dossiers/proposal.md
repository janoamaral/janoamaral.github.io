# Change Proposal: Projects — Engineering Dossiers

## Summary
Redesign the existing Projects section into a statically generated, bilingual (ES/EN) engineering dossier catalog in Jekyll, with deterministic pagination and one editorial project dossier per published project.

This change is scoped to project listing and project detail experiences only. Global navigation, blog structure, and existing non-project sections remain intact except for link fixes or routing alignment required to point project cards to local dossier pages.

## Problem
The current projects experience does not consistently communicate engineering depth, decision-making, and evidence quality to hiring managers and engineers. Repository links alone do not provide clear context about problem framing, architecture, trade-offs, or verifiable implementation details.

## Goals
- Provide a paginated project index (6 per page, configurable) for ES and EN.
- Provide a local dossier page per published project with clear technical narrative.
- Preserve Jekyll static rendering and existing route/permalink constraints.
- Enforce evidence-first editorial rules (no fabricated screenshots, metrics, or claims).
- Add visual signaling for Local AI projects via explicit tag (`LOCAL AI`).

## Non-Goals
- Rebuilding the whole site visual system.
- Replacing Jekyll with a frontend framework.
- Auto-deploying or auto-publishing from this change.
- Introducing runtime GitHub API calls for each visit.
- Showing project “current status” labels by default (all projects are treated active unless explicitly set otherwise by owner instruction).

## Confirmed Editorial Decisions
1. Typewriter family is represented as one editorial dossier with related repositories listed.
2. Metrics are optional and shown only when dated (`observed_at`) and sourced.
3. Do not include “projection” or “technical direction” copy framing.
4. Local AI projects are highlighted with a dedicated visual tag (`LOCAL AI`).
5. Default state is active for all projects unless explicitly marked `preview` or `coming soon` by owner.
6. Priority order starts with:
   1) tokyo-night-tmux
   2) eniac-dev-environment
   3) sparkle-cli
   4) pseudo-coder
   then remaining projects by editorial discretion and evidence readiness.

## Scope
### In scope
- Data model and content structure for project dossiers.
- ES/EN paginated index routes.
- ES/EN dossier routes and language fallback behavior.
- Dossier component/layout structure and accessibility constraints.
- Project audit artifact documenting inclusion/exclusion decisions and evidence.

### Out of scope
- Changes to home/about/blog narrative beyond project-link consistency.
- Runtime analytics integrations.
- External service dependencies for rendering projects.

## Risks
- Incomplete repository evidence may delay publication of some dossiers.
- i18n equivalence gaps can introduce fallback complexity.
- Existing Jekyll pagination/plugin constraints may require deterministic pre-generation.

## Success Criteria
- Every published project appears exactly once per language index and links to a local dossier.
- Pagination works statically without JS and handles 0/1/6/7/12/13 cases.
- Dossiers include verified technical claims and resource links.
- Local AI projects are visually identifiable.
- No regression in blog/permalinks/global navigation.
