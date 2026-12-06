# Tasks

## 1. Datos y procedencia

- [x] 1.1 Crear `_data/stargazer_companies.yml` con `observed_on: '2026-12-05'`, `method` (universo: los 7 repos originales del catálogo, perfiles públicos de GitHub) y los 5 items curados (Google, Microsoft, Meta, Apple, Netflix) con `name`, `domain`, `icon`, `stargazers` y `backed_by` (login + repo de cada ★ según el análisis verificado del design), y verificar que cada item tiene al menos un respaldo, que los dominios son oficiales y que ningún dato está hardcodeado en plantilla.
- [x] 1.2 Crear `scripts/analyze-stargazers.sh`: lista explícita de los 7 repos originales, validación anti-fork por repo vía `gh api repos/{owner}/{repo}` (falla con mensaje si `fork=true`, inexistente o inaccesible), GraphQL paginado extrayendo `login` + `company`, TSV de salida con `repo` por línea y encabezado documentando requisitos (`gh` autenticado, dev-only), y verificar que corre sobre el universo actual, que falla al agregar un fork de prueba (p. ej. `logico/yellowstone`) y que su salida reproduce los conteos del design (Google 5, Meta 2, Microsoft 1, Apple 1, Netflix 1).
- [x] 1.3 Agregar `scripts` a `exclude` en `_config.yml` y verificar con un build que `scripts/` no aparece en `_site/`.

## 2. Activos y franja

- [x] 2.1 Versionar los 5 SVG de Simple Icons en `_includes/companies/` (`google`, `microsoft`, `meta`, `apple`, `netflix`) normalizados (sin `<title>`, sin `width`/`height` fijos, path sin `fill` para heredar `currentColor`, sin llaves Liquid), y verificar que cada archivo parsea como XML y renderiza monocromo al referenciarlo.
- [x] 2.2 Crear `_includes/stargazer-companies.html`: `<ul>` con un `<li><a>` por empresa, `aria-label` con el nombre como único nombre accesible, logo oficial inline `aria-hidden="true"` + `focusable="false"`, encabezado y nota ES/EN vía `page.lang`, y verificar con grep sobre el HTML generado que ambas variantes renderizan el claim de uso autorizado y las 5 empresas desde el dato versionado.
- [x] 2.3 Insertar el include al cierre de la sección 02 en `_layouts/home.html` (tras el CTA "Ver todos los proyectos") y verificar que la franja aparece en `/` y `/en/`, que las empresas son idénticas entre idiomas y que las secciones 03–07 conservan su numeración.
- [x] 2.4 Agregar el CSS mínimo a `assets/css/style.css`: lista flex con wrap y gap, reposo `var(--subtle)`, hover/focus hacia `var(--text)`, transición bajo `prefers-reduced-motion`, separador superior `var(--border)`, altura uniforme de logos, y verificar contraste AA (≥3:1 logos como gráficos, ≥4.5:1 texto de nota) sobre `--bg` en reposo y hover.

## 3. Verificación final

- [x] 3.1 Build de producción sin warnings nuevos, rutas idénticas (sin altas ni bajas), `scripts/` ausente de `_site`, y franja renderizada en `/` y `/en/` desde `_data/stargazer_companies.yml` (las 5 empresas en ambos idiomas, sin JS).
- [x] 3.2 Playwright sobre `/` y `/en/` en 360–1920: franja sin overflow horizontal ni contenido oculto, wrap correcto en 360 px, foco visible por teclado en cada logo, y nombres accesibles presentes en el HTML servido.
- [x] 3.3 `openspec validate --strict` pasa, y una corrida fresca de `scripts/analyze-stargazers.sh` reproduce los `backed_by` del YAML (procedencia reproducible antes de archivar).

## 4. Revisión editorial y visual del autor

- [x] 4.1 Revisar la línea editorial a pedido del autor (2026-12-05): encabezado "Ingenieros de estas empresas utilizan mis herramientas open source" / "Engineers from these companies use my open source tools", eliminar la nota de perfiles públicos/fecha/no-afiliación (el uso individual de una herramienta no implica aprobación de la empresa), retirar el CSS huérfano de la nota, alinear spec/design/proposal con la autorización editorial, y re-verificar el render en `/` y `/en/`.
- [x] 4.2 Composición en dos líneas centradas a pedido del autor: encabezado arriba y fila de logos abajo, ambos centrados horizontalmente, logos (`2rem`) de mayor tamaño que el texto, y re-verificar con Playwright en 360–1920 en ambos idiomas (centrado Δ<1px, sin overflow, wrap correcto).

## 5. Logos oficiales y nota resumida

- [x] 5.1 Reemplazar glifos + texto por logos oficiales de cada marca a pedido del autor (2026-12-05): archivos de Wikimedia Commons con licencia documentada (Public domain / PD-textlogo, uso nominativo), normalizados monocromos (viewBox derivado donde faltaba, sin fills/dimensiones/desc/gradientes, `aria-hidden` + `focusable`), quitar el `<span>` con nombre propio del sitio, y verificar XML válido, renders monocromos, `aria-label` como único nombre accesible y foco por teclado.
- [x] 5.2 Re-agregar el disclaimer resumido como tercera línea a pedido del autor: "Basado en estadísticas de GitHub" / "Based on GitHub statistics" (sin fecha ni deslindes de afiliación), alinear spec/design/proposal con la decisión, y re-verificar con Playwright 360–1920 en ambos idiomas (3 líneas centradas Δ<1px, sin overflow, wrap correcto) más `openspec validate --strict`.
- [x] 5.3 Igualar el peso visual de los logos y mejorar la separación a pedido del autor (2026-12-05): medir la tinta de cada logo con Playwright (Meta 2334px y Netflix 1958px dominaban sobre Google 1076px y Apple 568px a altura uniforme), aplicar alturas ópticas por marca (Apple `2.375rem`, Google `2rem`, Microsoft `1.75rem`, Meta y Netflix `1.7rem`) vía clases modificadoras, ampliar el gap y agregar reglas sutiles `1px` en `var(--border)` solo ≥960px (fila única, sin artefactos de wrap), y re-verificar masa visual (banda 797–1713), 3 líneas centradas, sin overflow 360–1920 y separadores ausentes bajo 960px.
