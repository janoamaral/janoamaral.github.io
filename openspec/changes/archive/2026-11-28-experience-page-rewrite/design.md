# Design

## Context

La página vive en `experience.markdown`/`experience-en.markdown` (layout `page`) y renderiza `_data/experience.yml` vía `_includes/experience-item.html`, compartido con la sección 04 de la landing, que no puede cambiar. El include actual muestra período, organización, cargo y `summary` (el de la landing).

## Goals / Non-Goals

**Goals:** página de experiencia como versión expandida de la landing, con highlights, stack y bloque paralelo de administración; nota defensiva reemplazada por CTA; ES/EN equivalentes.

**Non-Goals:** landing, about, proyectos, blog, navegación, footer, rediseño visual, formación académica.

## Decisions

### 1. Extensión no invasiva del include compartido

`experience-item.html` suma un flag `detail`: sin él, render idéntico al actual (la landing no lo pasa). Con él, renderiza `detail_summary`, `ul.experience-highlights` (primera frase en `<strong>`) y chips `project-tech` desde `stack`. Los datos viven en `_data/experience.yml` como campos nuevos (`detail_summary`, `highlights` con `lead`/`text` por idioma, `stack`); `summary` se conserva tal cual para la landing.

### 2. Roles administrativos en `_data/infrastructure.yml`

Cuatro ítems con el mismo patrón (período, organización, cargo, resumen de un párrafo) reutilizando `experience-item.html` con `heading_level=3` y sin `detail`. El bloque abre con h2 propio e intro que rotula el paralelismo.

### 3. Lead y title separados en el layout `page`

El layout `page` usa `page.description` como lead visible y como meta description a la vez; este brief exige textos distintos para cada uno. Se añade soporte opcional: `page.lead` (visible) con fallback a `description`, y `page.heading` (h1) con fallback a `page.title` (para separar h1 "Experiencia" del `<title>` "Experiencia — Alejandro Amaral"). About y proyectos no definen esos campos y quedan idénticos. La página marca `article: true` para que el contenedor use la clase `.article` del sistema editorial (estilos de h2/listas ya existentes).

### 4. Cierre con CTA

La nota defensiva se elimina de ambos idiomas; el cierre es un `<p>` + botones `Contactar` (ancla `/#contacto`) y `LinkedIn` (`rel="me noopener"`), reutilizando `.hero-actions` y `.button`.

### 5. Exclusión multimedia y lista prohibida

La experiencia 2003–2010 no se añade; el grep de aceptación incluye `Discord`, `Vegas`, `After Effects`, `Premiere` además de la lista habitual.

## Risks / Trade-offs

- [Compatibilidad del include compartido] → verificación de render idéntico de la landing (strings de sección 04) antes y después.
- [Saltos de encabezado] → h1 → h2 (roles) → h2 (bloque) → h3 (ítems administrativos), verificado por script de a11y.
- [Claims] → textos literales del brief; notas de veracidad respetadas (ARBA = ZIP para contador, redundancia sin "alta disponibilidad", "coordiné" en plataforma municipal).
