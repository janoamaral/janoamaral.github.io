# Projects Audit — Engineering Dossiers

Reproducible audit for the `projects-engineering-dossiers` change.
Audit date: 2026-12-07. Branch: `feat/projects-engineering-dossiers`.

## Part 1 — Baseline site audit

### Stack (verified locally)

- Jekyll `~> 4.3.3`, Ruby per `.ruby-version`.
- Plugins: `jekyll-feed`, `jekyll-postcss`, `premonition`, `jekyll-octicons`, `jekyll-toc`, `jekyll-paginate-v2 ~> 3.0`.
- CSS: Tailwind via `postcss.config.js` + `tailwind.config.js` (`assets/css/style.css`).
- CI: `.github/workflows/jekyll.yml` — custom GitHub Actions build (bundle install, npm install, jekyll build) deploying to Pages. **Not native Pages**, so non-whitelisted plugins (paginate-v2) are valid.
- `.gitea/workflows/sonarqube.yml` — QA only.

### Baseline build

- `bundle exec jekyll build` → success, done in 0.401s.
- Pagination v2 active for blog: 2 pagination pages processed.
- No baseline build errors. Pre-existing `_site/` and `.jekyll-cache/` present and ignored.

### Current project routes

- ES index: `/proyectos/` (`projects.markdown`, layout `page`, `translation: /en/projects/`).
- EN index: `/en/projects/` (`projects-en.markdown`, same structure).
- No dossier pages exist: every card links directly to GitHub repositories.
- No project pagination: single unpaginated index page per language.

### Current data model (`_data/projects.yml`)

- 7 entries: `tokyo-night-tmux`, `eniac-development-environment`, `vestacp-nodejs`, `xresources-themes`, `typewriter`, `sparkle-cli`, `typewriter-vim`.
- Fields: `id`, `name`, `repository`, `category`, `featured`, `display_order`, `technologies`, `summary.{es,en}`, `metrics{stars,forks,observed_on}`, `status` (`public|archived|grouped`), optional `related_repository` / `related_metrics`.
- `pseudo-coder` is NOT present yet (candidate to add).
- No `LOCAL AI` tag concept yet.

### Established site patterns to reuse

- Blog pagination (paginate-v2) is the reference pattern: `per_page: 6`, `sort_field`, `permalink: '/page/:num/'`, trail `before/after: 2`, `aria-current="page"` on current page, prev/next `rel` links. See `blog/index.html`.
- Language switch: `page.translation` front matter + `site-header.html` renders a single reciprocal link with `hreflang`. Context preservation (page N, same project) is NOT supported by this mechanism today.
- i18n convention: parallel root files with `-en` suffix (`projects.markdown` / `projects-en.markdown`) or `/en/` mirror dirs; `page.lang` drives labels.

### Pre-existing issues found (baseline, before this change)

1. `typewriter` and `typewriter-vim` both render as separate cards in the index; the `grouped` status only labels the child card — the family appears twice in the catalog. Conflicts with the "exactly one dossier entry per family" decision.
2. Project cards link directly to GitHub; no local editorial dossier exists anywhere.
3. Projects index has no pagination despite paginate-v2 being available and used by the blog.
4. `sparkle-cli` metrics in data have `stars` but no `forks` key (card template already guards `nil`).
5. `projects.markdown` description mentions "presentadas por su valor técnico" but no per-project evidence exists in data model (no `evidence[]`, no `verified_at`).

### Implications for implementation

- Use `jekyll-paginate-v2` for a `_projects` collection (CI allows it) instead of a pre-generation script.
- Reuse blog pagination UI conventions for the projects index.
- Dossier layout must be created (`_layouts/project.html`); include set for dossier sections.
- Language switch needs a context-aware mechanism for dossiers (`translation` front matter pointing to the counterpart dossier) and for paginated index pages.

## Part 2 — Repository inventory

Method: GitHub API + authenticated `gh api` (pagination complete for `janoamaral` user and `logico` org, non-fork public repos). README evidence captured for the four priority projects and GymBro. Review date: **2026-12-07**. No private repositories were accessed.

**Catalog status (2026-12-07):** all 8 approved projects now have published bilingual dossiers (ES+EN) in `_projects/`, ordered by owner-confirmed priority; pagination is live (6 per page → 2 pages).

### Editorial priorities (owner-confirmed)

Order: `tokyo-night-tmux` > `eniac-dev-environment` > `sparkle-cli` > `pseudo-coder` > rest (curator discretion).

### Classification table

| Repo | Decision | Priority | Justification / evidence (API + README, 2026-12-07) | LOCAL AI | Metrics (observed) |
|---|---|---|---|---|---|
| [janoamaral/tokyo-night-tmux](https://github.com/janoamaral/tokyo-night-tmux) | publish | 100 | Shell tmux theme adapted from Tokyo Night VS Code; multi-platform install (macOS/Arch/Ubuntu/Alpine), Nerd Fonts v3+/Bash 4.2+ deps, CI badge, preview assets in `snaps/`, wiki as docs. Pushed 2026-08-15. | no | 584★ / 161 forks |
| [janoamaral/ENIAC-dev-environment](https://github.com/janoamaral/ENIAC-dev-environment) | publish | 90 | Reproducible Ubuntu LTS + Coder workspace image; Node.js/TypeScript/Go toolchain; non-root user; persistent `$HOME`; zsh/screen/zoxide/fzf/neovim/ripgrep; AI tooling kept outside the image layer. Pushed 2026-09-13. | no (AI-assisted tooling, not itself local AI) | 2★ / 0 forks |
| [janoamaral/sparkle-cli](https://github.com/janoamaral/sparkle-cli) | publish | 80 | Go + Bubble Tea TUI; native HTTP to **Ollama**; in-memory session; slash commands; hands commands back to Zsh; `direct` non-interactive mode (normal/reasoning); 10 USER_DOCS files; XDG config; MIT; own GH Pages site. README discloses "personal project made 100% with AI assistance". Pushed 2026-08-14. | **yes** | 2★ / 0 forks |
| [janoamaral/pseudo-coder](https://github.com/janoamaral/pseudo-coder) | publish | 70 | `pseudo-coder.nvim`: Lua plugin translating visual-mode pseudocode selections into code via **Ollama** / Copilot CLI / OpenCode backends; non-blocking floating spinner; raw-code prompt enforcement; atomic `undojoin` edits; `:PseudoCoderTranslate`. Default branch `develop`. Pushed 2026-03-13. | **yes** | 1★ / 0 forks |
| [logico/vestacp-nodejs](https://github.com/logico/vestacp-nodejs) | publish | 60 | Shell tooling to run Node.js apps under VestaCP ("Run automatically Node.JS apps in VestaCP"). Pushed 2023-04-04 (dormant, not archived). | no | 112★ / 65 forks |
| [janoamaral/Xresources-themes](https://github.com/janoamaral/Xresources-themes) | publish | 50 | rxvt/xterm terminal theme collection; GPL-3.0; pushed 2021 (dormant, not archived). | no | 318★ / 37 forks |
| [janoamaral/GymBro](https://github.com/janoamaral/GymBro) | publish (draft dossier pending owner review) | 40 | Public + recent (pushed 2026-11-02). README is scope-honest: Next.js 16 + TypeScript foundation, Neon Postgres + Prisma 7, Auth0 base, **first slice = plate loading calculator**, unit tests, Playwright E2E. Do not claim features beyond README. | no | 1★ / 0 forks |
| [logico/typewriter](https://github.com/logico/typewriter) | publish (family) | 30 | iA Writer–inspired color scheme family (vim, airline, lightline, tmux, urxvt/xterm). **Archived on GitHub (verified).** One mother dossier; related repos listed as resources. | no | 156★ / 10 forks |

Typewriter family related repositories (resources, not separate dossiers): [typewriter-vim](https://github.com/logico/typewriter-vim) (74★, MIT), [typewriter-gtk](https://github.com/logico/typewriter-gtk) (15★), [typewriter-tmux](https://github.com/logico/typewriter-tmux) (14★), [typewriter-xresources](https://github.com/logico/typewriter-xresources) (6★), [typewriter-cmus](https://github.com/logico/typewriter-cmus) (4★), [typewriter-vifm](https://github.com/logico/typewriter-vifm) (1★).

### Pending validation (proposed to owner, not in this change)

| Repo | Note |
|---|---|
| [janoamaral/H-1](https://github.com/janoamaral/H-1) | "Minimal AI Ollama UI" — LOCAL AI candidate, pushed 2024-09. Owner decision required. |
| [janoamaral/syntactic](https://github.com/janoamaral/syntactic) | "AI-powered English writing practice companion", pushed 2026-05. Owner decision required. |
| [janoamaral/tmux-configurator](https://github.com/janoamaral/tmux-configurator) | Web-based tmux config previewer; thematically adjacent to tokyo-night-tmux. Owner decision required. |

### Omitted (with reason)

- `janoamaral/janoamaral.github.io` — this site's repo (per spec).
- `dev-dots`, `vim-config`, `crkbd-janoamaral`, `Spanish-Dvorak-Layout`, `jsr`, `janoamaral` (profile) — dotfiles / keyboard configs / profile repo, no editorial dossier value.
- `personal-blog-v2`, `logico-v3`, `estoico`, `blog-personal` — previous site generations, superseded.
- `antiTechScam`, `Contactify`, `courier`, `gpucsv`, `grpc_test`, `homedash-backend`, `helix`, `jellyfinstiffy`, `jmp-backend`, `large_queries`, `logico-dev`, `LogicoTools`, `MailTo`, `swhd`, `Up`, `Watchmen`, `github-readme-stats`, `Watchmen` — demos, small utilities, legacy experiments; no strong dossier evidence or editorial value. Recorded, none discarded silently.
- Org `logico` remainder (`TextBoxX`, `Yosemite`, `yellowstone`, `logico-zsh-theme`, `pixdash`, `AfipCert`, `lazy-youtube-embed`) — trivial/legacy; omit.

### Facts to keep straight in dossiers (evidence-based)

- `sparkle-cli` is MIT, has a GitHub Pages homepage, and its README explicitly discloses AI-assisted authorship — keep that disclosure in the dossier for honesty.
- `pseudo-coder` default branch is `develop`; no license file detected in API metadata (license: null) — do not claim a license in its dossier.
- `ENIAC-dev-environment` license also null in API metadata — do not claim a license.
- `tokyo-night-tmux` license shows "Other" (NOASSERTION) in API — do not claim MIT; state license as declared in repo if a LICENSE file exists, else omit.
- `typewriter` is **archived** (GitHub flag, verified 2026-12-07): show the archived state in its dossier as confirmed fact.
- GymBro claims must stay within README scope: foundation + plate calculator slice; no claims about 5/3/1 program automation beyond description until verified in code.

## Part 3 — QA outcomes (pagination matrix)

Method: `scripts/test-pagination.sh` plus manual scenarios 0/1/13 (matrix runner cannot go below the 4 real dossiers without mutating content). per_page: 6, both languages.

| Scenario (docs/lang) | Pages | Cards | Nav controls | Outcome |
|---|---|---|---|---|
| 0 | 1 (index) | 0 | none | editorial empty state rendered in both languages ✓ |
| 1 | 1 | 1 | none | singular copy "1 ficha publicada" ✓ |
| 6 | 1 | 6 | none | single page, no controls ✓ |
| 7 | 2 | 6+1 | numbered | controls present ✓ |
| 12 | 2 | 6+6 | numbered | complete, ordered by priority desc ✓ |
| 13 | 3 | 6+6+1 | numbered | no duplicates, no omissions, `aria-current` correct, prev/next correct ✓ |
| draft (`published: false`) | — | — | — | excluded from index and generates no route ✓ |

Cross-language: ES and EN behave symmetrically in every scenario; language switch preserves page N when it exists in the other language (verified at per_page 3 with 2 pages).

### Bugs found and fixed while building (worth remembering)

1. **Liquid template cache collision (preexisting, site-wide):** Jekyll caches parsed Liquid templates by `path`; every paginate-v2 `PaginationPage` shared the same synthetic path, so ALL paginated pages rendered the first pagination template's body (the live site's `/en/blog/` has always rendered the ES blog body — invisible because both bodies are near-identical). Fix: unique `path:` front matter on each pagination template (`pagination-blog-es` etc.), which the generated pages inherit.
2. **Canonical `index.html` suffix (preexisting):** paginate-v2 page URLs carry `index.html`, leaking into canonical/og:url. Fix: strip `index.html` in `social-article-header.html` — improves blog canonicals too.
3. **`paginator.total_docs` does not exist** in jekyll-paginate-v2 3.0.0 — the correct drop key is `total_posts`.
4. **YAML `colon+space` in plain scalars** silently breaks front matter parsing (no build warning) — docs render data-less at the collection fallback URL.

## Part 4 — Responsive / accessibility verification and pending items

### Verification method and outcomes

- **Build**: `bundle exec jekyll build` clean (0 warnings) with the full 8-project catalog, both languages.
- **Screenshots generated for owner review** (headless Firefox, per spec viewports): index and two dossiers (tokyo-night-tmux, sparkle-cli) at 320/375/768/1024/1440px — 15 PNGs under `/tmp/opencode/shots/` (index-* and dossier-*). Copy them into the repo deliverable before opening the PR.
- **Static overflow analysis** (programmatic, in lieu of an image-reading browser pass):
  - No fixed pixel widths in dossier CSS blocks (the only `width` matches are `max-width` media queries).
  - All grids use `minmax(0, …)` (overflow-safe); content columns collapse to one at 767px, matching the site's breakpoint family (540/767/900).
  - No `<pre>`, `<table>`, or sized images in any dossier; no uncontrolled wide content. Defensive `overflow-wrap: anywhere` added to resource links for long repo URLs at 320px.
  - Breadcrumb and dossier actions wrap (`flex-wrap`).
- **Accessibility (verified in rendered HTML)**: single link per card (no nested links), global `:focus-visible` outline, `aria-current="page"` on pagination and breadcrumb, localized `aria-label`s (nav, breadcrumb, technologies, pagination), heading hierarchy h1→h2→h3, `prefers-reduced-motion` global guard added, skip-link inherited from default layout, no hover-only content (all dossier information is static).

### Decisions taken (documented divergences from the spec)

1. **Index templates renamed** `projects.markdown` → `projects.html` (and `-en`): the pagination templates needed distinct file handling; content is pure Liquid with no markdown prose, and `.html` matches the site's own convention (`blog/index.html`).
2. **`path:` front matter added to all four pagination templates** (blog ES/EN included) to fix a Jekyll Liquid-cache collision that made every paginated page render the first template's body. This also fixed a preexisting production bug (`/en/blog/` rendering the ES blog body).
3. **Canonical cleanup** (`index.html` suffix stripped) in the shared social header — affects blog canonicals too, as a justified global fix.
4. **GymBro published with scope-honest copy** (foundation + plate calculator per README; 5/3/1 framed as design inspiration per repo description, not as implemented automation).
5. **Typewriter archived state shown** — it is a verified GitHub fact (flag archived:true), not an invented status; it does not conflict with the "all projects active unless stated" rule, which governs invented states.
6. **Superseded by the visual implementation**: the initial dossier lacked hero graphics; deferral was not an approved completion of the visual requirements. Original conceptual SVG heroes and illustrated technical panels are now implemented. See `docs/projects-visuals.md` for provenance and verification.

### Pending editorial validations (owner review required)

- Review the 15 screenshots (or run a browser pass) to confirm visual composition expectations.
- GymBro: confirm the dossier copy matches what you want to say publicly about its current state.
- Candidates awaiting your decision (recorded in Part 2): `H-1`, `syntactic`, `tmux-configurator`.
- Hero assets + og:image per dossier: to be produced/licensed per spec §7 before public launch; social images currently fall back to the site default.
- The spec's "Señal 01" reference image could not be retrieved in this session (external link); the dossier visual language was implemented from the written spec's SIGNAL/01 description only.

