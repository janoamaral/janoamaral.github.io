# Proposal

## Why

La primera pantalla del sitio muestra un diagrama técnico genérico (`REQUEST / API → EVENT STREAM → SERVICES → DATA / SIGNAL`) que ilustra una arquitectura abstracta en lugar de evidenciar la experiencia real del autor. Los cuatro casos reales ya aprobados (rediseño a eventos, `90 s → <1 s`, plataforma municipal de cuatro ciudades, adaptador OpenRTB) existen como texto en la sección 01 "Engineering impact" y en la franja de métricas, pero el hero no los comunica: un visitante o recruiter no ve problema → intervención → resultado en los primeros segundos. El gráfico debe demostrar capacidad de resolución de problemas, no representar una arquitectura ficticia.

## What Changes

- Sustituir el `figure.technical-diagram` de `_includes/hero.html` por un módulo **Engineering in Practice**: cuatro casos reales seleccionables, cada uno con flujo `PROBLEM → ENGINEERING → OUTCOME`, diagrama SVG específico por caso, stack y descripción breve. El H1, lead y CTAs no cambian; el grid del hero pasa a una sola columna y el módulo ocupa una fila propia debajo de los botones (reubicación pedida por el autor durante la implementación; primera iteración: columna lateral estrecha).
- Crear `_data/engineering_cases.yml` como fuente única de contenido (id, selectores ES/EN, problema, intervención, resultado, descripción ES/EN, stack, tipo de diagrama), con los textos aprobados del documento de especificación de `engineering-in-practice`.
- Idioma híbrido (decisión confirmada por el autor): las anotaciones técnicas del diagrama (etiquetas de etapa, valores, nodos, stack) permanecen en inglés, como en el gráfico actual (`REQUEST / API` ya era inglés en ambas versiones); selectores, descripción y textos accesibles ES/EN vía `page.lang`.
- Selección manual accesible con patrón tabs (`aria-selected`/`tabpanel` + navegación por flechas); el caso 01 se renderiza en build y es útil sin JavaScript; `prefers-reduced-motion` muestra el estado final sin animación; sin autoplay.
- Reemplazar en `assets/css/style.css` la sección `.technical-diagram`/`.diagram-line` (y `@keyframes signal`) por los estilos del módulo, reutilizando tokens y breakpoints existentes (900px/540px); script vanilla inline en el propio include. Sin nuevas dependencias, sin llamadas de red en tiempo de ejecución, sin cambios de rutas ni URLs.

## Capabilities

### New Capabilities

Ninguna.

### Modified Capabilities

- `professional-portfolio`: ADDED requisito **"Casos de ingeniería seleccionables en el hero"**: la primera pantalla MUST evidenciar problemas de ingeniería reales resueltos (problema → intervención → resultado) mediante un módulo interactivo accesible, alimentado por datos versionados, operativo sin JavaScript y sin movimiento no esencial ni afirmaciones no aprobadas.

## Impact

- **Archivos**: `_includes/hero.html` (el nuevo módulo sustituye al figure técnico; texto y acciones del hero intactos), `_data/engineering_cases.yml` (nuevo), `assets/css/style.css` (sección del diagrama reemplazada; sin tocar estilos globales), script vanilla inline dentro del include.
- **Alcance estricto**: sin cambios en layout del hero, navegación, franja de métricas, secciones 01–07, blog, footer ni metadatos; sin enlaces a case studies (los destinos no existen).
- **Veracidad**: sólo claims ya aprobados y publicados en el sitio (sección 01 y franja de métricas). La evidencia secundaria `~60%` se omite dentro del módulo porque la franja de métricas inferior ya la muestra; el porcentaje refiere al rediseño arquitectónico global, no exclusivamente a la migración a Kafka.
- **Dependencias**: ninguna nueva. Build Jekyll/PostCSS existente, compatible con GitHub Pages; validación con `JEKYLL_ENV=production bundle exec jekyll build`.
