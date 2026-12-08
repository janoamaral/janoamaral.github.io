# Dossier visual implementation

## Composition

The project layout now renders a 5/7 masthead and hero, full-width numbered
capability modules and technical overview, then an 8/4 narrative/facts grid.
Below 1024px the hero stacks; below 768px the remaining grids become linear.
The existing charcoal, border, typography and orange CTA tokens are reused.
No JavaScript is required to display the diagrams.

## Asset provenance and content

All SVG paths are original illustrations authored for this site in
`_includes/projects/visual.html`, `architecture.html` and
`capability-visual.html`. They are conceptual illustrations, not screenshots,
measured infrastructure inventories, or exact product palettes. This is
explicitly stated in each hero caption and in the localized diagram descriptions.
Decorative capability icons are hidden from assistive technology.

`_data/project_visuals.yml` supplies project-specific labels and ES/EN text
equivalents. Descriptions use the public project scope in the supplied brief
and evidence URLs already recorded in `_data/projects.yml`:

| Project | Visual family | Represented scope |
| --- | --- | --- |
| Tokyo Night Tmux | Terminal | tmux configuration, Shell and widgets |
| ENIAC | Layered environment | Coder, Docker, Ubuntu and toolchain |
| Sparkle CLI | Terminal | Zsh, Bubble Tea, HTTP and Ollama; local or remote |
| Pseudo Coder | Editor | Neovim, Lua and selectable backends |
| VestaCP Node.js | Infrastructure | VestaCP, Shell, Node.js and Linux |
| Xresources Themes | Visual configuration | Configuration shared across terminal targets |
| GymBro | Web/mobile schematic | Next.js, Prisma and PostgreSQL |
| Typewriter | Visual family | Shared theme with multiple tool targets |

The palette-family technical panels branch to targets rather than implying a
sequential pipeline. Other panels show a simplified relationship among components,
not a detailed call graph. This visual pass does not constitute a new source-code
or licensing audit of those repositories.

## Verification — 2026-12-07

- `bundle exec jekyll build` passed.
- Chromium/Playwright: all 16 dossier URLs returned HTTP 200 at
  320, 375, 768, 1024, 1440 and 1920px (96 combinations).
- Those checks found no horizontal document overflow or dossier elements beyond
  the viewport, no duplicate IDs, no empty diagram node headings, and exactly
  one named hero SVG on each page.
- Keyboard smoke check: the first Tab focuses the English skip-to-content link.
- Screenshots: `/tmp/opencode/shots/revised-<project-id>-{320,1440}.png`.
  Visual review covered all five desktop visual families (including the English
  editor and application heroes) and the mobile Sparkle layout.
- These checks are not a complete WCAG audit, screen-reader test, or field
  performance measurement.

## Correction to earlier completion notes

The previous dossier implementation had no hero SVG or illustrated technical
panel. The earlier statement that visual work was complete, and that deferring
heroes was an approved divergence, was incorrect. This implementation adds
those missing visuals. Previous broader audit claims in `projects-audit.md`
should not be taken as fresh verification from this visual pass.
