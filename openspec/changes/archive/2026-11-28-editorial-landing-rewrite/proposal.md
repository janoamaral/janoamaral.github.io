# Proposal

## Why

El copy actual de la landing y de About es correcto pero genérico: no muestra los resultados concretos que el autor ya validó (latencia de estadísticas, rediseño a eventos, adaptación OpenRTB, la trayectoria del rack al bidder) y la marca personal quedó en un rol vago. Una reescritura contundente, anclada al CV maestro, hace que un recruiter vea evidencia en la primera pantalla.

## What Changes

- Reescribir hero, impacto (de 3 a 4 ítems), intro de open source, capacidades, ítems de experiencia, resumen de about y contacto de la landing, en ES y EN (inglés natural, no traducción literal).
- Nueva franja de datos (4 métricas fechadas) entre hero e impacto, alimentada por `_data/metrics.yml`, sin JavaScript, con `<dl>` semántico y CSS mínimo con tokens existentes.
- Reescribir `/about/` y `/en/about/`: lead, "Del rack al bidder", lista "Cómo trabajo", comunidad y fuera del trabajo.
- Metadatos: `<title>` de landing y about, meta/OG/twitter descriptions, `description` de `_config.yml` y `jobTitle` del JSON-LD (`Tech Lead · Backend & Distributed Systems`).
- Autorización editorial: el autor aprueba explícitamente en este cambio los claims `90 s → <1 s`, `~60%`, período `04/2022 — actualidad` y detalles de integración (Outcon, VIOOH, OpenRTB 2.3), antes marcados como pendientes.
- Desviaciones anotadas del documento de directivas: (a) la home comparte `_data/experience.yml` y `_data/projects.yml` con `/experiencia/` y `/proyectos/`, por lo que actualizar la fuente única actualiza también esas páginas (se evita divergencia de cargos/períodos entre páginas); (b) el sitio es dark-only: no existe modo claro, la franja usa los tokens vigentes con contraste AA verificado; (c) el párrafo de Tokyo Night se actualiza en `_data/projects.yml` por la misma razón de fuente compartida.
- La variante de contacto "abierto a roles" queda como comentario `TODO` sin activar, pendiente de confirmación del autor.

## Capabilities

### New Capabilities

Ninguna.

### Modified Capabilities

- `professional-portfolio`: MODIFIED "Posicionamiento profesional inmediato" (identificación como Tech Lead orientado a backend y sistemas distribuidos) y "Evidencia laboral publicable" (los claims aprobados explícitamente por el autor en las directrices de este cambio pasan a ser publicables); ADDED franja de métricas fechadas alimentada por datos. Nota: este delta reemplaza el requisito de posicionamiento del delta aún no archivado de `humanize-editorial-voice`; al archivar, sincronizar en orden cronológico.

## Impact

- Archivos: `_layouts/home.html`, `_includes/hero.html`, `_includes/metrics-strip.html` (nuevo), `_data/metrics.yml` (nuevo), `_data/profile.yml`, `_data/experience.yml`, `_data/projects.yml` (solo Tokyo Night), `about.markdown`, `about-en.markdown`, `index.markdown`, `index-en.markdown`, `_config.yml`, `_includes/social-article-header.html`, `assets/css/style.css` (mínimo: franja, impact-grid 2x2, lista de about).
- Fuera de alcance: rediseño visual, navegación, blog, footer, analítica, `/proyectos/` como página (hereda solo el párrafo de Tokyo Night por fuente compartida).
- Sin cambios de rutas, URLs ni dependencias.
