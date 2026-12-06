# Proposal

## Why

La home documenta la adopción open source solo con cifras agregadas (estrellas y forks por proyecto, fechados). El dato público de GitHub muestra algo más persuasivo que el sitio no aprovecha: ingenieros cuyos perfiles declaran empresas globalmente reconocidas —Google (5), Meta (2), Microsoft, Apple y Netflix entre ~1.248 estrellas de los siete repos— le pusieron ★ a los proyectos. Una franja de logos estilo "Monokai Pro is used by software engineers from" convierte esa señal en prueba social visible para un recruiter: cada nombre es derivable de la API pública de GitHub y el claim de uso está autorizado editorialmente por el autor.

## What Changes

- Nueva franja al cierre de la sección 02 (Open source) de la homepage, en ES y EN, sin renumerar las secciones 03–07.
- Claim editorial de uso autorizado por el autor: "Ingenieros de estas empresas utilizan mis herramientas open source" / "Engineers from these companies use my open source tools" — inferencia autorizada explícitamente por el autor (2026-12-05) a partir de ★ públicas sobre repos originales; el requisito vigente "Métrica mostrada" sigue gobernando las cifras de estrellas de las fichas de proyecto, que la franja no muestra.
- Composición en tres líneas centradas: encabezado, fila de logos oficiales y nota de fuente resumida, centradas horizontalmente, con logos de mayor tamaño que el texto, alturas ópticamente compensadas por marca (peso visual equivalente, medido) y separadores sutiles entre logos en fila única.
- Selección curada de 5 empresas reconocibles con presencia real en los stargazers: Google, Microsoft, Meta, Apple y Netflix.
- Integridad de la atribución: el análisis cubre solo una lista explícita de repositorios originales creados por el autor o en Lógico —verificados `fork=false` y de autoría propia, sin forks ni copias de proyectos de terceros— y el dato registra la procedencia por empresa (usuario y repo concreto que respalda cada ★), auditable aunque no se renderice. Un fork ajeno (p. ej. de React) jamás podría generar atribución porque queda excluido por construcción.
- Logos oficiales de cada marca (archivos de Wikimedia Commons con licencia documentada Public domain / PD-textlogo, versionados localmente, uso nominativo de marca registrada), tratamiento monocromo atenuado con hover que aviva, sin CDNs ni llamadas de red en runtime.
- Datos versionados en `_data/stargazer_companies.yml` con fecha de observación para curación (no renderizada); como cierre, nota de fuente resumida en tercera línea: "Basado en estadísticas de GitHub" / "Based on GitHub statistics" — sin fecha ni deslindes de afiliación, que el autor considera implícitos.
- Script `scripts/analyze-stargazers.sh` (GraphQL paginado, `login` + `company` de perfiles públicos) para regenerar el análisis y re-curar cuando el autor quiera; es tooling de desarrollo, no runtime.
- `scripts/` se agrega a `exclude` de `_config.yml` para que Jekyll no lo copie al sitio generado.
- Sin JavaScript, sin dependencias nuevas, accesible por teclado (enlaces con nombre accesible, foco visible, contraste AA sobre fondo oscuro).
- La intro de Capabilities ("Sin paredes de logos") se mantiene: se refiere a presentar capacidades con logos de clientes como evidencia de dominio; la franja nueva es adopción open source pública y fechada, contexto distinto.

## Capabilities

### New Capabilities

Ninguna.

### Modified Capabilities

- `professional-portfolio`: ADDED requisito "Franja de empresas stargazers en la home" (franja al cierre de la sección 02, ES/EN, empresas desde dato versionado, composición centrada en tres líneas), ADDED requisito "Procedencia verificable de las empresas" (cada empresa respaldada por ★ reales sobre repos originales del autor o Lógico, sin forks ni copias de terceros, con procedencia registrada auditable), ADDED requisito "Claim editorial de uso de la franja" (uso autorizado explícitamente por el autor, con nota de fuente resumida "Basado en estadísticas de GitHub") y ADDED requisito "Logos oficiales monocromos accesibles y de origen compatible" (logos reales versionados con licencia documentada, teclado, AA, sin JS).

## Impact

- Archivos: `_layouts/home.html` (inserción de include al cierre de la sección 02), `_includes/stargazer-companies.html` (nuevo), `_data/stargazer_companies.yml` (nuevo), `_includes/companies/*.svg` (nuevo, 5 logos), `assets/css/style.css` (mínimo: franja y estados), `scripts/analyze-stargazers.sh` (nuevo, dev-only), `_config.yml` (exclude de `scripts`).
- Fuera de alcance: `/proyectos/` y demás páginas (la franja es solo de la home ES y EN), renumeración de secciones, automatización programada (GitHub Action), catálogo ampliado de empresas, cambios en la intro de Capabilities, modo claro.
- Sin cambios de rutas, URLs, dependencias de build ni APIs externas en runtime.
