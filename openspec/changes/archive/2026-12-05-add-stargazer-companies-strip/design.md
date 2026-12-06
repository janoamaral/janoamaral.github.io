# Design

## Context

Ver `proposal.md` (Why) y el delta de `professional-portfolio` (requisitos). Restricciones vigentes que condicionan el diseño:

- La homepage (`_layouts/home.html`) tiene secciones numeradas 01–07 con copia ES/EN vía condicionales `page.lang`; la sección 02 (Open source) cierra con la grilla de proyectos y el CTA "Ver todos los proyectos".
- El requisito "Métrica mostrada" sigue gobernando las cifras de estrellas de las fichas de proyecto; la franja no muestra estrellas ni fechas: el autor autorizó explícitamente (2026-12-05) el claim de uso "utilizan mis herramientas" como lectura editorial de las ★ públicas sobre sus repos originales.
- El requisito "Origen de activos" exige activos originales o de licencia compatible, y el sitio no introduce CDNs ni llamadas de red en runtime.
- Patrón de datos establecido: `metrics.yml` con `observed_on` y valores versionados; sitio dark-only con tokens CSS (`--subtle`, `--muted`, `--text`, `--border`).

Análisis ya ejecutado y verificado (2026-12-05, ~1.248 ★ en los 7 repos, 339 perfiles con empresa declarada): Google×5 (rmachuca89→tokyo-night-tmux, fsareshwala y gdeangelis→Xresources-themes, sebastianvera→typewriter, i3d→typewriter-vim), Microsoft×1 (penso, Microsoft AI→tokyo-night-tmux), Meta×2 (declancm→tokyo-night-tmux, jacdebug @facebook→typewriter), Apple×1 (myusuf3→tokyo-night-tmux), Netflix×1 (amir20→tokyo-night-tmux). Todos sobre repos originales del autor (`fork=false`, sin parent); ningún fork integra el análisis.

## Goals / Non-Goals

**Goals:**
- Franja de empresas reproducible: cada logo trazable a un stargazer real (análisis fechado en `_data`), regenerable con el script.
- Cero runtime nuevo: sin JS, sin red, activos locales.
- Accesible de verdad: nombre accesible por logo, foco visible, contraste AA, degradación completa sin JS.

**Non-Goals:**
- Logos a color: se mantiene el tratamiento monocromo atenuado sobre el fondo oscuro (decisión visual vigente).
- Automatización programada (Action) o PRs automáticos: re-curacion manual con el script.
- Mostrar contadores por empresa en la franja (un "×1" debilita; los conteos viven en el dato para curar).
- Ampliar el catálogo más allá de las 5 curadas o tocar otras páginas.

## Decisions

1. **Dato curado y fechado: `_data/stargazer_companies.yml`.** Estructura: `observed_on`, `method` (descripción del análisis y su universo de repos), `items` con `name`, `domain`, `icon` (slug de include), `stargazers` (conteo para curación, no se renderiza) y `backed_by` (procedencia: lista de `login` + `repo` que respalda cada empresa, para auditoría; no se renderiza). Rationale: replica `metrics.yml` (fuente versionada, no hardcode en template) y deja evidencia auditable del análisis —incluida la procedencia por empresa que exige el delta. Alternativa rechazada: volcar la salida del script directo al YAML — el script produce el análisis crudo; la selección editorial es humana.

2. **Render: `_includes/stargazer-companies.html` con SVG inline via `{% include companies/<slug>.svg %}`.** Cada item es un `<li><a>` con `aria-label="<empresa>"` como único nombre accesible (el logo oficial no lleva texto visible propio), SVG `aria-hidden` + `focusable="false"`. Inline SVG permite `fill: currentColor` y estados hover/focus con tokens, imposible de afinar con `<img>` + filtros. Alternativas rechazadas: CDN (red en runtime), `<img>` (no re-coloreable), octicons (sin logos de marca).

3. **Activos: logos oficiales de cada marca, versionados localmente desde Wikimedia Commons** (`_includes/companies/`: «Google 2015 logo», «Microsoft logo (2012)», «Meta Platforms Inc. logo», «Apple logo black», «Netflix 2015 logo»). Cada archivo declara en comentario su origen y licencia (Public domain / PD-textlogo; marca registrada de cada empresa, uso nominativo). Normalización: `viewBox` derivado de width/height cuando falta (Apple, Meta), dimensiones fijas eliminadas, `<desc>`/`<style>`/gradientes fuera, y todos los `fill`/`style` de los paths eliminados para heredar `currentColor` desde CSS — así el logo real (sus propias formas y letterforms) se renderiza monocromo atenuado. Primera versión (glifos de Simple Icons CC0 + nombre en tipografía del sitio) reemplazada a pedido del autor: logos reales, sin texto hecho por nosotros.

4. **Claim de uso autorizado con nota de fuente resumida.** Encabezado: ES "Ingenieros de estas empresas utilizan mis herramientas open source" / EN "Engineers from these companies use my open source tools" — inferencia de uso autorizada explícitamente por el autor (2026-12-05) a partir de las ★ públicas sobre sus repos originales; la procedencia por empresa queda auditada en `backed_by` del dato. Tercera línea: "Basado en estadísticas de GitHub" / "Based on GitHub statistics" — nota de fuente resumida a pedido del autor, sin fecha visible ni deslindes de afiliación (el autor considera implícito que el uso individual de una herramienta no implica aprobación de su empresa). La fecha de observación sigue versionada en el dato, solo para curación. Historial editorial: "dieron ★" con nota de descargo → uso autorizado sin nota → uso autorizado con nota resumida.

5. **Ubicación: al final de la sección 02, tras el CTA**, como cierre de evidencia del bloque open source. Sin `section-number` propio (no renumera 03–07). Copia ES/EN con condicionales `page.lang` dentro del include, patrón de `home.html`; los nombres de marca no se traducen, por eso no hay claves es/en en el dato.

6. **CSS mínimo con tokens existentes** en `style.css`: composición en tres líneas centradas (`.stargazer-strip` en column con `align-items: center`; heading `text-align: center` con margen inferior explícito; logos `justify-content: center`; nota `text-align: center` con margen superior acotado) con wrap para anchos chicos. Reposo `color: var(--subtle)` (AA gráfico sobre `--bg`), hover/focus hacia `var(--text)` con transición `var(--ease)` (el bloque global de `prefers-reduced-motion` ya la neutraliza); separador superior `1px solid var(--border)`. Compensación óptica por marca: la tinta medida con Playwright (Meta 2334px y Netflix 1958px dominaban sobre Google 1076px y Apple 568px con altura uniforme de 2rem) se iguala con alturas diferenciadas —Apple `2.375rem` (marca compacta, se compensa en altura), Google `2rem`, Microsoft `1.75rem`, Meta y Netflix `1.7rem` (trazos densos)— llevando la banda de masa visual de 568–2334 (ratio 4.1) a 797–1713 (ratio 2.15). Separación mejorada: gap por defecto `0.9rem clamp(1.15rem, 2.5vw, 2rem)` y, solo ≥960px (fila única garantizada, sin artefactos de wrap), reglas verticales `1px × 1.5rem` en `var(--border)` entre logos vía `li + li::before` con `margin-inline: 0.75rem`.

7. **Script dev-only: `scripts/analyze-stargazers.sh` con lista explícita de repos y validación anti-fork.** El universo es una lista explícita de repos verificados como originales del autor —los 7 del catálogo del sitio (`janoamaral/tokyo-night-tmux`, `janoamaral/Xresources-themes`, `janoamaral/ENIAC-dev-environment`, `janoamaral/sparkle-cli`, `logico/typewriter`, `logico/vestacp-nodejs`, `logico/typewriter-vim`; todos `fork=false`, creados 2017–2026)—. Antes de consultar stargazers, el script valida cada entrada contra `GET /repos/{owner}/{repo}` (`fork=false`, existe, accesible) y falla si alguna es fork; el TSV de salida incluye `repo` por línea para trazabilidad. No hay autodescubrimiento: `fork=false` no distingue copias subidas como repo nuevo (casos presentes en las cuentas, p. ej. `helix` o `github-readme-stats`, que parecen copias de terceros pese a no ser forks registrados), así que la lista se cura a mano y el script solo la valida. Extender el universo exige verificar autoría de cada repo nuevo antes de sumarlo (otros originales no listados: familia typewriter en Lógico, `lazy-youtube-embed`, `Yosemite`, `Spanish-Dvorak-Layout`). Bash + `gh api graphql` (paginado, 100 por página), extrayendo `login` + `company` (excluye vacíos), deduplicando por usuario y agregando conteo por empresa. Requiere `gh` autenticado; no forma parte del build. `scripts` se agrega a `exclude` en `_config.yml` para que Jekyll no lo copie a `_site`. Alternativas rechazadas: autodescubrimiento de no-forks (contamina la atribución con copias), Action programada (decisión del autor: sin commits automáticos), Ruby/Rake (`gh`+`jq` ya validado en el análisis de este cambio).

## Risks / Trade-offs

- [Inferencia estrella→uso] → autorización editorial explícita del autor (2026-12-05); la procedencia por empresa queda auditada en `backed_by`, el universo excluye forks por construcción y las cifras de estrellas de las fichas siguen regidas por "Métrica mostrada".
- [`company` es autodeclarado y puede cambiar/borrar el usuario] → nota de fuente visible y `observed_on` versionado en el dato; el script permite re-verificar antes de re-curar.
- [`fork=false` no detecta copias subidas como repo nuevo] → sin autodescubrimiento: lista explícita curada a mano (los 7 del catálogo, autoría verificada) + validación anti-fork en el script; extender el universo exige verificación de autoría.
- [Atribución inflada por estrellas sobre forks ajenos] → excluida por construcción: ningún fork (Perplexica, searx, yellowstone, etc.) ni copia de terceros integra el universo del análisis.
- [Datos que envejecen] → dato fechado, re-curacion manual barata con el script; el conteo por empresa queda documentado en el YAML aunque no se renderice.
- [Logos oficiales de marcas registradas] → archivos de Wikimedia Commons con licencia documentada por archivo (Public domain / PD-textlogo) y comentario de procedencia; uso nominativo (referir las marcas, no sugerir patrocinio), nota de fuente visible y activos versionados localmente sin CDN.
- [Contraste en reposo] → validar ratio ≥ 3:1 (gráficos AA) de `--subtle` sobre `--bg` y ≥ 4.5:1 del texto de nota con `--muted`/`--text` durante la verificación.
- [SVG dentro de `_includes` pasa por Liquid] → los 5 archivos no contienen llaves `{{`; la normalización lo verifica.

## Migration Plan

Aditivo y reversible: insertar el include en `home.html`, archivos nuevos (`_include`, `_data`, 5 SVG, script, CSS, exclude). Rollback: quitar la línea del include y borrar los archivos; sin rutas, URLs ni dependencias afectadas.
