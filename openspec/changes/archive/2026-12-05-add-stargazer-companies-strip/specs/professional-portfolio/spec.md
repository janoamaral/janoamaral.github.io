# Spec Delta

## ADDED Requirements

### Requirement: Franja de empresas stargazers en la home
La homepage MUST presentar, al cierre de la sección de open source (02) y sin renumerar las secciones siguientes, una franja con los logos de un conjunto curado de empresas reconocibles cuyos ingenieros dieron ★ a los proyectos open source, con copia editorial ES y EN y empresas idénticas entre idiomas.

#### Scenario: Cierre de la sección de open source
- **WHEN** una persona recorre la homepage en español o inglés
- **THEN** la franja aparece tras la grilla de proyectos destacados y antes de la sección de capacidades, y la numeración de las secciones 03 a 07 no cambia

#### Scenario: Empresas desde datos versionados
- **WHEN** se renderiza la franja
- **THEN** las empresas, dominios y referencias de logo provienen de un archivo de datos versionado con su fecha de observación, no hardcodeadas en la plantilla

#### Scenario: Selección curada reconocible
- **WHEN** una persona ve la franja
- **THEN** ve exactamente las empresas curadas de mayor reconocimiento con presencia real entre los stargazers (Google, Microsoft, Meta, Apple y Netflix) y ninguna empresa sin verificación

#### Scenario: Composición centrada en tres líneas
- **WHEN** la franja se renderiza en cualquier ancho de pantalla
- **THEN** el encabezado, la fila de logos y la nota de fuente forman tres líneas apiladas centradas horizontalmente, con los logos de mayor tamaño que el texto

### Requirement: Procedencia verificable de las empresas
Cada empresa mostrada MUST estar respaldada por stargazers reales sobre repositorios creados por el autor o por Lógico —sin forks ni copias de proyectos de terceros—, y el archivo de datos MUST registrar la procedencia por empresa (usuarios y repositorios concretos de cada ★), disponible para auditoría aunque no se renderice en la franja.

#### Scenario: Trazabilidad por empresa
- **WHEN** se audita el dato de una empresa de la franja
- **THEN** identifica los usuarios concretos y el repositorio original (creado por el autor o en Lógico) donde cada ★ fue dada, y ninguna empresa aparece sin ese respaldo

#### Scenario: Repos cubiertos sin forks ni copias
- **WHEN** el análisis de stargazers delimita su universo de repositorios
- **THEN** usa una lista explícita de repositorios originales verificados (validados `fork=false` y de autoría propia) y los forks o copias de proyectos de terceros quedan excluidos por construcción, sin autodescubrimiento

### Requirement: Claim editorial de uso de la franja
La franja MUST afirmar que ingenieros de esas empresas utilizan las herramientas open source del autor (inferencia de uso autorizada explícitamente por el autor, basada en ★ públicas sobre sus repositorios originales) y MUST cerrar con una nota de fuente resumida, sin fecha visible ni deslindes de afiliación.

#### Scenario: Claim de uso visible
- **WHEN** una persona lee el encabezado de la franja en español o inglés
- **THEN** afirma que ingenieros de esas empresas utilizan las herramientas open source del autor ("Ingenieros de estas empresas utilizan mis herramientas open source" / "Engineers from these companies use my open source tools")

#### Scenario: Nota de fuente resumida
- **WHEN** una persona recorre la franja completa
- **THEN** una tercera línea dice "Basado en estadísticas de GitHub" / "Based on GitHub statistics", sin fecha visible ni aclaración de afiliación (el autor considera implícito que el uso individual de una herramienta no implica aprobación de su empresa); la fecha de observación y la procedencia por empresa siguen versionadas en el dato para curación y auditoría

### Requirement: Logos oficiales monocromos accesibles y de origen compatible
La franja MUST usar los logos oficiales de cada marca —no texto propio del sitio—, versionados localmente y de licencia documentada compatible, renderizados monocromos y atenuados sobre el fondo oscuro, operables por teclado y comprensibles con lector de pantalla, sin JavaScript ni llamadas de red en runtime.

#### Scenario: Origen de activos
- **WHEN** se incorporan los logos de las empresas
- **THEN** son los logos oficiales de cada marca (archivos locales del repo obtenidos de Wikimedia Commons con licencia documentada Public domain / PD-textlogo, uso nominativo de marca registrada), sin CDN, telemetría ni descarga en runtime

#### Scenario: Navegación y contraste
- **WHEN** una persona recorre la franja con teclado o lector de pantalla
- **THEN** cada logo es un enlace con nombre accesible (nombre de la empresa), foco visible y contraste AA sobre el fondo oscuro en reposo y en hover

#### Scenario: Peso visual compensado por marca
- **WHEN** la fila de logos se renderiza
- **THEN** las alturas por marca compensan el peso visual de cada logo para una impresión de tamaño equivalente, con reglas sutiles separando los logos cuando el ancho garantiza una sola fila y espacio adicional cuando la fila envuelve

#### Scenario: Sin JavaScript
- **WHEN** el navegador tiene JavaScript deshabilitado
- **THEN** la franja se muestra completa con sus logos y enlaces
