# Design

## Context

El hero (`_includes/hero.html`) se renderiza sólo en `_layouts/home.html` (homepages ES y EN) dentro de un grid de dos columnas: texto `minmax(0, 1.45fr)` y figura `minmax(18rem, 0.55fr)`. La figura actual es un SVG estático 480×520 (`figure.technical-diagram`) con cuadrícula, cuatro cajas y una línea animada (`.diagram-line` + `@keyframes signal`), inglés en ambas versiones salvo `title`/`desc`. Tokens: `--bg #0b0d0e`, `--surface #171a1d`, `--border #373d41`, `--text #f1f0ec`, `--muted #a7adb1`, `--accent #e76938`, `--font-mono IBM Plex Mono`; breakpoints 900px y 540px; regla global `prefers-reduced-motion` que anula animaciones CSS. No hay archivos JS: los scripts existentes son inline en `_layouts/default.html`. Los cuatro casos aprobados ya se publican como texto en la sección 01 y la franja de métricas (ver proposal.md - Why).

## Goals / Non-Goals

**Goals:** módulo "Engineering in Practice" en el lugar de la figura actual: cuatro casos seleccionables (`PROBLEM → ENGINEERING → OUTCOME`, diagrama específico, stack, descripción), data-driven (`_data`), accesible (tabs, sin JS, reduced-motion), con tokens y breakpoints existentes y cero dependencias nuevas.

**Non-Goals:** no cambiar H1/lead/CTAs/layout del hero, navegación, franja de métricas, secciones 01–07, blog, footer, metadatos; no crear páginas de case study; no traducir las anotaciones internas del diagrama; no autoplay ni loop ambiental.

## Decisions

### 1. Composición: fila propia bajo el copy del hero, flujo horizontal en desktop
**Actualización (follow-up del autor durante la implementación):** el módulo se ubica en una fila propia debajo de los botones del hero (grid del hero a una sola columna, gap `clamp(2.5rem, 5vw, 4rem)`). Con ancho completo >900px las tres etapas se leen de izquierda a derecha (como el wireframe original del spec), con el diagrama a la derecha (`1.15fr/0.85fr`), stack + descripción bajo las etapas y selectores en una fila de 4; la clave de cada etapa se apila sobre el valor (las palabras largas como "architecture" no parten en cajas angostas). ≤900px se mantiene el apilado vertical (módulo con tope 34rem). La composición vertical en columna estrecha fue la primera iteración; el autor pidió explícitamente la fila inferior.

### 2. Datos: `_data/engineering_cases.yml` con idioma híbrido
Fuente única con id, `label.es/label.en`, `problem`, `engineering`, `outcome`, `description.es/description.en`, `stack` (lista) y `diagram` (clave). Las anotaciones del diagrama (etapas, valores, nodos, stack) son inglés simple — decisión confirmada por el autor, precedente: `REQUEST / API` ya era inglés en ambas versiones; `label`/`description` son ES/EN vía `page.lang`. Todos los valores se renderizan con `| escape` (el outcome del caso 02 contiene `<1s`); los casos y textos provienen del documento de especificación sin cambios de afirmaciones. La evidencia secundaria `~60%` se omite: ya está publicada en la franja de métricas inferior y en la sección 01 (duplicarla no suma).

### 3. Interacción: patrón tabs completo, sin mezclar patrones
`<ul role="tablist">` con cuatro botones `role="tab"` (`aria-selected`, `tabindex` roving), un `role="tabpanel"` por caso (`aria-labelledby` recíproco), flechas izq./der. y Home/End; el foco sigue a la tab activada. Alternativa `aria-pressed` + región live descartada: las tabs son el patrón canónico para paneles mutuamente excluyentes y evitan dos fuentes de verdad de estado. Anuncio del cambio: región `aria-live="polite"` breve (etiqueta + contador del caso), sin duplicar descripciones ni nodos.

### 4. Degradación sin JavaScript: caso 01 en build, selectores ocultos hasta enhancement
Los cuatro paneles se generan en build; el 01 visible y los restantes con `hidden`. El `tablist` se oculta por CSS hasta que el script inline añade `data-enhanced` al raíz del módulo: sin JS no quedan controles inertes (el spec permite no ofrecer acceso a los otros casos sin JS; la alternativa `<details>` duplicaría contenido y altura). Alternativa: links ancla a casos apilados — descartada por duplicación de contenido en el hero.

### 5. Script vanilla inline, sin serialización de datos
Script inline al final del propio include, IIFE, alcance reducido al raíz `[data-eip]`, sin globals ni listeners globales. El JS no lee YAML ni JSON: sólo alterna `hidden`, `aria-selected` y `tabindex` sobre markup generado por Liquid — sin `innerHTML`, sin inyección, sin datos serializados en el script.

### 6. Animación: secuencia one-shot por selección, sin loop ambiental
Al seleccionar un caso se reproduce una secuencia explicativa breve (≤1,5 s; transiciones 150–300 ms; sólo `opacity`/`transform`, sin recálculo de layout) y el diagrama queda en estado final legible. Sin autoplay de casos. Se eliminan `.diagram-line` y `@keyframes signal` (loop ambiental del gráfico viejo); para conservar uno habría que añadir pausa y no es esencial. `prefers-reduced-motion: reduce`: la regla global CSS ya anula animaciones; el JS consulta `matchMedia` y aplica el estado final directamente, saltando la secuencia.

### 7. Diagramas: parciales SVG por caso con IDs prefijados
Cada caso renderiza su parcial (`_includes/eip-diagram-<clave>.html`) vía `{% case %}` con nombres literales (sin rutas dinámicas). Cuatro lenguajes visuales distintos: (01) servicios que consultan → bus de eventos y consumidores genéricos con pulsos; (02) camino de consulta con cuello de botella vs. camino optimizado + barras comparativas `90s` / `<1s` (barra corta = límite superior, no escala exacta); (03) servicios independientes → plataforma común con cuatro nodos-ciudad (alcance territorial, no topología física); (04) `LEGACY SSP → ADAPTER → DSP` con entrada auxiliar `AUDIENCE DATA`. Todos con `viewBox` fijo, `role="img"` + `title`/`desc` bilingües (patrón del diagrama actual) y IDs únicos prefijados por caso (los paneles ocultos permanecen en el DOM). Reutilización estricta de tokens, líneas finas y fondo con retícula de bajo contraste; nada de sombras, neón ni radios de dashboard.

### 8. CSS del módulo en `assets/css/style.css`
Sección delimitada por comentario que reemplaza exactamente `.technical-diagram`, `.diagram-line` y `@keyframes signal`; el resto del archivo intacto. Clases prefijadas `eip-*`; contenedor con `border: 1px solid var(--border)` y `background: var(--surface)` (identidad de la figura actual). Breakpoints existentes: el módulo es una fila completa en todos los anchos, con tope `max-width: 34rem` ≤900px; ≤540px los selectores apilan 1 columna; targets táctiles ≥44 px de alto con `width: 100%` (las tabs llenan su celda); foco visible heredado de `:focus-visible` global.

## Risks / Trade-offs

- [Altura del hero varía entre casos] → los cuatro paneles comparten estructura idéntica y el SVG tiene `viewBox` fijo; >900px la altura del panel la domina el diagrama (aspecto fijo) con `min-height: 5.2rem` por etapa; ≤900px se reservan `min-height` por banda (≤540: etapas 4.9rem, descripción 7.9rem, stack 2.4rem). Verificado empíricamente: matriz de alturas ES/EN en 320–1440 px con diferencia 0 entre casos.
- [IDs SVG duplicados si se copian/pegan defs] → prefijo obligatorio por caso (`eip-<clave>-…`) verificado con grep sobre el HTML generado.
- [`<1s` rompe el markup si se renderiza sin escape] → `| escape` en todos los valores del panel + verificación de `&lt;1s` en `_site`.
- [Traducciones ES nuevas (label/description)] → fiel al claim inglés aprobado, sin afirmaciones nuevas; el precedente es la sección 01, ya bilingüe. Se marca en el resumen final para revisión del autor.
- [JS inline en la homepage] → ~2 KB, sin petición extra; sin JS el caso inicial ya es útil.
- [Contraste AA] → texto sobre `--surface`: `--text` (≈13:1) y `--muted` (≈7:1) ya cumplen; el acento se reserva a líneas/resultado y nunca como único portador de información.

## Migration Plan

Sitio estático: el cambio es un único deploy de GitHub Pages (merge → build). Rollback = revert del commit; no hay migración de datos ni URLs. El `~60%` y los demás claims publicados no se tocan.

## Open Questions

- Redacción exacta ES de los cuatro selectores y descripciones (p. ej. "Sistemas distribuidos", "Ingeniería de performance"): se resuelve en la implementación con traducción fiel de los textos aprobados, sin cambios de afirmaciones.
