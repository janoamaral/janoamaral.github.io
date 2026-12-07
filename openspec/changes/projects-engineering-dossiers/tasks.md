# Tasks: Projects — Engineering Dossiers

- [x] Audit current Jekyll project structure and project-related routes; document baseline build output and pre-existing issues.
- [x] Produce reproducible repository inventory in `docs/projects-audit.md`, including `janoamaral/pseudo-coder`, decisions, evidence links, and review dates.
- [ ] Define and implement project content schema in repository (shared metadata + localized dossier content), including `tags` support for `LOCAL AI`.
- [x] Migrate/create dossier content entries for initial priority set: `tokyo-night-tmux`, `eniac-dev-environment`, `sparkle-cli`, `pseudo-coder`.
- [x] Implement/adjust project index templates for bilingual static pagination (6 per page configurable), deterministic ordering, and empty/single-page behavior.
- [x] Implement/adjust dossier template structure (breadcrumb, masthead, hero, capabilities, technical panel, explanation, facts, resources) with optional fields handling.
- [ ] Add `LOCAL AI` visual tag rendering on project cards and dossier mastheads when tag is present.
- [ ] Implement language switch behavior preserving project/page when equivalent exists, with explicit fallback when it does not.
- [ ] Ensure card semantics and accessibility constraints (single link target per card, focus visibility, no hover-only critical content, localized alt text).
- [ ] Validate canonical/hreflang behavior for index/dossier pages and maintain existing site sections without regressions.
- [x] Build and verify route matrix and pagination scenarios (0,1,6,7,12,13 per language), recording outcomes.
- [ ] Capture responsive/accessibility regression checks at key breakpoints and summarize decisions, constraints, and pending editorial validations.
