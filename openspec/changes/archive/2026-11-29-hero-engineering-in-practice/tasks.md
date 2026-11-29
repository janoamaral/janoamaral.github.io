# Tasks

## 1. Datos

- [x] 1.1 Crear `_data/engineering_cases.yml` con los cuatro casos del documento de especificación (`distributed-systems`, `performance`, `infrastructure`, `systems-integration`): `label` ES/EN, `problem`, `engineering`, `outcome`, `description` ES/EN, `stack`, `diagram`; textos aprobados sin cambiar afirmaciones y descripciones ES como traducción fiel; verificar que el YAML parsea (build sin errores) y que cada caso declara las cuatro claves de contenido.
- [x] 1.2 Verificar veracidad contra el sitio publicado: `90s → <1s`, `~60%` (sólo fuera del módulo), four cities, near real-time y DSP interoperability coinciden con la sección 01 y la franja de métricas; sin percentiles, benchmarks, volúmenes ni topologías inventadas en ningún campo.

## 2. Módulo

- [x] 2.1 Crear los cuatro parciales `_includes/eip-diagram-*.html` (event-driven, query-path, platform-nodes, protocol-adapter) con `viewBox` fijo, IDs prefijados `eip-<clave>-…`, tokens y retícula existentes, líneas finas, `role="img"` + `title`/`desc` bilingües, y los cuatro lenguajes visuales distintos del design; verificar con grep que ningún ID se repite entre parciales ni con el resto del sitio.
- [x] 2.2 Sustituir el `figure.technical-diagram` de `_includes/hero.html` por el módulo `[data-eip]`: `tablist` de cuatro `tab`, un `tabpanel` por caso con cabecera `ENGINEERING IN PRACTICE` + contador `NN / 04`, etapas HTML `PROBLEM → ENGINEERING → OUTCOME` (resultado con mayor contraste), diagrama por `{% case %}`, stack y descripción con `| escape`; caso 01 sin `hidden`, 02–04 con `hidden`; verificar en el HTML generado: `&lt;1s` bien escapado, un único `<h1>` (el del hero, intacto), H1/lead/CTAs sin cambios.
- [x] 2.3 Añadir el script inline vanilla al final del include: IIFE con alcance `[data-eip]`, roving `tabindex` + flechas/Home/End, `aria-selected` y `hidden` alternados como una unidad, `aria-live="polite"` breve (etiqueta + contador), `matchMedia('(prefers-reduced-motion: reduce)')` salta la secuencia, y `data-enhanced` en el raíz al inicializar; verificar con JS deshabilitado que el caso 01 queda visible y el tablist no se muestra.

## 3. Estilos y responsive

- [x] 3.1 Reemplazar `.technical-diagram`, `.diagram-line` y `@keyframes signal` en `assets/css/style.css` por la sección delimitada `/* Engineering in practice (hero) */` (clases `eip-*`, `--surface` con borde, `align-self: end` conservado, tokens existentes); verificar con grep que no quedan referencias a las clases/animación del gráfico anterior en templates ni CSS.
- [x] 3.2 Estilos de etapas, diagrama, stack, descripción y selectores con estados de interacción; breakpoints existentes: ≤900px módulo a ancho completo bajo el texto (`max-width: 34rem`) y ≤540px tabs en 1 columna; `min-height` por breakpoint en el bloque de texto para que el cambio de caso no desplace CTAs; targets táctiles ≥44 px, transiciones 150–300 ms sólo `opacity`/`transform`; verificar en 320/375/768/1024/1440 px: sin overflow horizontal, sin clipping ni truncado, resultados visibles.
- [x] 3.3 Verificar contraste AA (4.5:1 texto normal, 3:1 texto grande y componentes) sobre `--surface`/`--bg` con los valores de token reales y que ningún estado depende sólo del color o la animación (borde + `aria-selected` + texto activo).

## 4. Animación

- [x] 4.1 Implementar las secuencias one-shot por selección (pulsos de eventos 01, recorrido comparativo 02, conexiones de plataforma 03, transformación de mensaje 04; ≤1,5 s) dejando el diagrama en estado final legible; verificar con emulación de `prefers-reduced-motion: reduce` que se muestra el estado final sin pulsos ni desplazamientos, y que no hay autoplay ni loop ambiental.

## 5. Validación final

- [x] 5.1 Ejecutar `JEKYLL_ENV=production bundle exec jekyll build` sin errores ni warnings nuevos; verificar homepage ES y EN con el módulo, rutas existentes sin altas ni bajas, cero `<script src>` nuevos y cero peticiones de red nuevas para la función.
- [x] 5.2 Verificación de accesibilidad end-to-end: navegación completa por teclado (tabs activables, foco visible, orden lógico), `aria-selected`/`tabpanel` coherentes, `aria-live` breve sin duplicar textos, y `openspec validate hero-engineering-in-practice --strict` pasa.
- [x] 5.3 Si el entorno lo permite, verificación visual ad hoc en navegador (screenshots a los anchos de 3.2 + zoom 200%, con y sin JS, con y sin movimiento reducido); si no, documentar el impedimento concreto y las verificaciones manuales realizadas en su lugar.
- [x] 5.4 Entregar el resumen final: archivos modificados, decisiones técnicas (idioma híbrido, patrón tabs, omisión de `~60%`, script inline), desviaciones del documento de especificación y limitaciones pendientes; sin deploy ni publicación remota sin autorización explícita del autor.

## 6. Reubicación del módulo (follow-up del autor)

- [x] 6.1 Mover el módulo a una fila propia bajo los botones del hero (grid del hero a 1 columna, sin `align-self`): flujo horizontal `PROBLEM → ENGINEERING → OUTCOME` con diagrama a la derecha y selectores en fila de 4 en >900px, clave apilada sobre el valor; ≤900px apilado vertical con tope 34rem; verificar módulo debajo de los botones en 320/768/1440.
- [x] 6.2 Selectores con `width: 100%` para llenar su celda (por contenido desbordaban el `li` en la columna angosta); verificar anchos uniformes por breakpoint (254/255/304 px en 1/2/4 columnas).
- [x] 6.3 Re-verificar tras la reubicación: build de producción, suite Playwright completa (overflow, clipping, teclado, no-JS, reduced-motion, red), matriz de estabilidad de altura en 10 anchos × 2 idiomas (spread 0) y actualizar proposal/design/tasks del cambio.

## Workflow follow-up

- Implementar con el workflow de apply (`openspec apply`) cuando el autor lo autorice; este cambio sólo autorizó planificación.
- Tras la implementación y revisión del autor, archivar con `openspec archive hero-engineering-in-practice` para sincronizar el delta ADDED al spec principal.
