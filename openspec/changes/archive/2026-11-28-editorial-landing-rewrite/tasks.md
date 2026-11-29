# Tasks

## 1. Datos

- [x] 1.1 Crear `_data/metrics.yml` (4 pares valor/etiqueta ES/EN, `observed_on`, `stars_total: 1247`) y verificar contra `_data/projects.yml` que la suma de estrellas coincide.
- [x] 1.2 Actualizar `_data/experience.yml`: períodos, cargos y párrafos aprobados de los tres roles (ES/EN), retirar el bloque `private_impact` ya aprobado, y verificar que `/experiencia/` hereda los mismos datos sin divergencia.
- [x] 1.3 Actualizar el párrafo de Tokyo Night Tmux en `_data/projects.yml` (solo ese proyecto) y verificar métricas, fecha y demás proyectos intactos.

## 2. Landing

- [x] 2.1 Reescribir hero (eyebrow, H1, botones) y el `lead` en `_data/profile.yml`, y verificar un único `<h1>`, hrefs de LinkedIn/GitHub con `rel="me noopener"` y SVG sin cambios.
- [x] 2.2 Crear `_includes/metrics-strip.html` (dl/dt/dd con `escape`) y el CSS mínimo de la franja, insertarla entre hero y sección 01, y verificar lectura por pares y layout 4→2x2 sin JS.
- [x] 2.3 Reescribir la sección 01 con 4 ítems de impacto según la tabla aprobada, ajustar `impact-grid` a 2x2 desktop, y verificar ausencia de claims prohibidos (`Staff`, `exactly`, `alta disponibilidad`, `zero`, `DMP`).
- [x] 2.4 Reescribir la intro de open source y la sección de capacidades (título, intro y 3 párrafos), y verificar que ENIAC/VestaCP y las métricas "Observado" no cambian.
- [x] 2.5 Reescribir el resumen de about y la sección de contacto (título, intro y comentario `TODO` no activado), y verificar hrefs y que la variante no se renderiza como texto visible.

## 3. About y metadatos

- [x] 3.1 Reescribir `/about/` y `/en/about/` (lead, "Del rack al bidder", lista "Cómo trabajo", comunidad, fuera del trabajo) conservando permalinks, `translation`, enlaces finales y jerarquía h1→h2.
- [x] 3.2 Actualizar `<title>` y descripciones de landing y about (ES/EN), `description` de `_config.yml` y `jobTitle` del JSON-LD, y verificar JSON-LD parseable, feed y ausencia de "Analista de Sistemas" en las superficies de marca.

## 4. Verificación final

- [x] 4.1 Build de producción sin warnings nuevos, rutas idénticas (sin altas ni bajas), posts intactos (solo líneas `locale` del cambio anterior) y enlaces principales funcionando.
- [x] 4.2 Playwright sobre `/`, `/about/` y EN: overflow 360–1920 + zoom, franja en 360 y 1280, teclado/foco, y grep de la lista prohibida sobre el HTML generado.
- [x] 4.3 Validar `openspec validate --strict` y entregar el resumen final (archivos, desviaciones, "Analista de Sistemas" fuera de alcance, cifras verificadas).
