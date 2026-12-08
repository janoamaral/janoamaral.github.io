# projects-dossiers Specification

## Purpose

TBD - Created by archiving change projects-engineering-dossiers. Update Purpose after archive.

## Requirements

### Requirement: Bilingual project dossier index
The system SHALL provide a bilingual project index with static pagination for project dossiers.

#### Scenario: Render ES project index
- **WHEN** a visitor opens `/proyectos/`
- **THEN** the site renders the Spanish project dossier index
- **AND** each item links to a local Spanish dossier route
- **AND** page 1 uses canonical index URL

#### Scenario: Render EN project index
- **WHEN** a visitor opens `/en/projects/`
- **THEN** the site renders the English project dossier index
- **AND** each item links to a local English dossier route
- **AND** page 1 uses canonical index URL

#### Scenario: Render static pagination controls
- **WHEN** total published dossiers exceed configured page size
- **THEN** the index renders previous/next and numbered page links in HTML
- **AND** current page is identified with `aria-current`
- **AND** no JavaScript is required for navigation

#### Scenario: Hide pagination for single page
- **WHEN** total published dossiers fit one page
- **THEN** pagination controls are not rendered

#### Scenario: Empty state
- **WHEN** no dossiers are published for a language
- **THEN** an editorial empty state is rendered
- **AND** no empty pagination pages are created

### Requirement: One dossier per published project per language
The system SHALL render exactly one dossier per published project in each language.

#### Scenario: Unique inclusion in language index
- **WHEN** a project is marked published for a language
- **THEN** it appears exactly once in that language index
- **AND** routes resolve to a single dossier page for that language

#### Scenario: Typewriter family grouped
- **WHEN** Typewriter family repositories are published
- **THEN** they are represented by one editorial dossier entry
- **AND** related repositories are listed as resources within that dossier

### Requirement: Dossier information architecture
Each project dossier SHALL follow engineering dossier structure with verifiable technical content.

#### Scenario: Required dossier sections
- **WHEN** a dossier is rendered
- **THEN** it includes: breadcrumb, masthead, hero visual, capability modules, technical panel, editorial explanation, technical facts, and resources
- **AND** CTAs point to canonical project resources

#### Scenario: Verifiable claims only
- **WHEN** editorial content includes capabilities, architecture notes, or metrics
- **THEN** each claim is backed by repository or documentation evidence
- **AND** unverifiable claims are omitted or retained as draft-only content

### Requirement: Local AI visual tagging
The system SHALL visually distinguish projects that use local AI.

#### Scenario: Local AI tag on card and dossier
- **WHEN** a project is tagged as Local AI in content metadata
- **THEN** the project card renders a `LOCAL AI` tag
- **AND** the dossier masthead renders the same tag

### Requirement: Language switch fallback behavior
The system SHALL preserve context on language switch where equivalent content exists and provide explicit fallback otherwise.

#### Scenario: Dossier language switch with equivalent
- **WHEN** a visitor switches language from a dossier with an equivalent localized entry
- **THEN** navigation lands on the equivalent dossier

#### Scenario: Dossier language switch without equivalent
- **WHEN** a visitor switches language from a dossier without equivalent localized entry
- **THEN** navigation falls back to target-language project index
- **AND** fallback is explicit in UI

#### Scenario: Paginated index language switch
- **WHEN** a visitor switches language from page N of index
- **THEN** system navigates to page N if it exists in target language
- **AND** falls back to target-language page 1 if page N does not exist

### Requirement: Evidence-driven publication controls
The system SHALL support publication and draft control based on evidence completeness.

#### Scenario: Published project minimum evidence
- **WHEN** a project is marked published
- **THEN** it has canonical source URL, verified date, and at least one evidence reference

#### Scenario: Draft exclusion
- **WHEN** a project lacks required evidence
- **THEN** it is excluded from public index routes

### Requirement: Deterministic ordering
The system SHALL maintain deterministic ordering of dossier listings.

#### Scenario: Stable ordering by featured, priority, and tie-breaker
- **WHEN** index pages are generated
- **THEN** projects are sorted by featured descending, priority descending, then slug ascending
- **AND** the editorial priority starts with tokyo-night-tmux, eniac-dev-environment, sparkle-cli, pseudo-coder

### Requirement: Accessibility and semantic integrity
The system SHALL keep project index and dossier pages accessible and semantically correct.

#### Scenario: Card semantics
- **WHEN** index cards are rendered
- **THEN** each card is a single focusable semantic link target
- **AND** nested interactive links are not used inside card body

#### Scenario: Non-hover critical content
- **WHEN** dossier content is rendered on touch or keyboard-only navigation
- **THEN** critical information remains visible without hover interaction

#### Scenario: Visual accessibility
- **WHEN** dossier visuals and metadata are rendered
- **THEN** alt text and text contrast meet accessibility expectations
- **AND** decorative media is marked appropriately
