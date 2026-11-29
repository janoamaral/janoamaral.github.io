# Design

## Context

La landing es `_layouts/home.html` (copy inline bilingüe) + `_includes/hero.html`; About son páginas de contenido; los metadatos y JSON-LD viven en `_includes/social-article-header.html`. Los ítems de experiencia y las cards de proyectos se renderizan desde `_data` compartidos con `/experiencia/` y `/proyectos/`.

## Goals / Non-Goals

**Goals:** aplicar el copy aprobado del documento de directivas en ES y EN con una franja de datos nueva, data-driven y accesible, actualizando metadatos y JSON-LD.

**Non-Goals:** rediseño visual, navegación, blog, footer, analítica, activar la variante "abierto a roles".

## Decisions

### 1. Fuente única de datos para experiencia y Tokyo Night

Las directivas piden cambiar cargos, períodos y párrafos de experiencia en la home "sin tocar `/experiencia/`", y el párrafo de la card Tokyo Night "sin tocar `/proyectos/`". En este repo home e interior comparten `_data/experience.yml` y `_data/projects.yml`. Se actualiza la fuente única (evita divergencias de cargo/período entre páginas, peor que la herencia) y se anota en el resumen final.

### 2. Franja de datos: `<dl>` + `_data/metrics.yml`

Estructura `<dl>` con `<div>` por par (dt valor, dd etiqueta) para lectura lógica; valores con filtro `escape` (el `90 s → <1 s` contiene `<`). Grid 4→2x2 por breakpoint existente (900px). La suma de estrellas (1.247 al 18/11/2026) queda registrada en `stars_total` y se verifica contra `_data/projects.yml` en el build; el display editorial es `1.200+ ★` (ES) / `1,200+ ★` (EN) según las directivas.

### 3. `impact-grid` a 2x2 en desktop

Con 4 ítems, `repeat(3, ...)` deja una fila huérfana; se cambia a `repeat(2, ...)` (la directiva permite ajuste mínimo de CSS). Móvil ya es 1 columna.

### 4. Lista "Cómo trabajo" en About

Tailwind preflight elimina los bullets por defecto; la lista lleva clase `about-list` con CSS mínimo (disc, indentación) — único CSS adicional a franja e impact-grid.

### 5. Modo claro inexistente

Las directivas piden soporte claro/oscuro "como el resto del sitio"; el sitio es dark-only con tokens fijos. La franja reutiliza tokens y se verifica contraste AA sobre el fondo real.

### 6. Variante de contacto no activada

El texto "abierto a roles" queda como comentario HTML `TODO` en la sección de contacto de ambos idiomas, sin renderizar en copy visible.

## Risks / Trade-offs

- [Claims antes no aprobados] → la aprobación es explícita en el documento de directivas; el delta MODIFIED la registra y el grep de criterios de aceptación controla la lista prohibida.
- [`<` en valores de la franja] → `escape` en el template + verificación de HTML generado.
- [Conflicto con el delta activo de `humanize-editorial-voice`] → este cambio reemplaza su requisito de posicionamiento; al archivar, sincronizar en orden cronológico (humanize primero).
- [Períodos "actualidad"] → aprobado explícitamente; se mantiene `translation` y las fechas confirmadas del CV en el resto.
