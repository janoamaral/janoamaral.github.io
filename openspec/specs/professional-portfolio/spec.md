# professional-portfolio Specification

## Purpose

Define cómo el sitio presenta de forma bilingue, verificable y accesible la identidad profesional, experiencia, trabajo open source y vías de contacto de Alejandro Amaral.

## Requirements

### Requirement: Posicionamiento profesional inmediato
La homepage MUST identificar a Alejandro Amaral como Tech Lead orientado a backend y sistemas distribuidos con más de 15 años de experiencia, y MUST priorizar su contratación profesional sobre la oferta comercial de Lógico.

#### Scenario: Primera vista de la homepage
- **WHEN** una persona abre la homepage en español o inglés
- **THEN** puede ver el nombre, rol, propuesta de valor y enlaces a LinkedIn y GitHub sin navegar a otra página

#### Scenario: Afiliación con Lógico
- **WHEN** la homepage menciona a Lógico
- **THEN** lo presenta como afiliación secundaria y no como identidad principal ni catálogo de servicios

### Requirement: Homepage profesional completa
Cada homepage MUST ofrecer hero, impacto, trabajo seleccionado, open source, capacidades, experiencia, artículos, about y contacto en un orden de lectura equivalente entre idiomas.

#### Scenario: Contenido en escritorio
- **WHEN** una persona recorre la homepage en un viewport de escritorio
- **THEN** encuentra todas las secciones requeridas y puede acceder a experiencia, proyectos, artículos, About y contacto

#### Scenario: Contenido en móvil
- **WHEN** una persona recorre la homepage en un viewport de 360 a 390 px
- **THEN** recibe la misma información y enlaces importantes sin contenido oculto por razones estéticas ni desplazamiento horizontal

### Requirement: Contenido profesional bilingue
La interfaz y el contenido profesional MUST tener versiones editoriales ES y EN coherentes, con enlaces de idioma a la página equivalente cuando exista.

#### Scenario: Cambio de idioma con equivalente
- **WHEN** una persona activa el selector de idioma desde una página con traducción declarada
- **THEN** llega a la versión equivalente y el documento declara el idioma correcto

#### Scenario: Artículo sin traducción
- **WHEN** un artículo no tiene una traducción editorial existente
- **THEN** el sitio conserva el artículo original y no publica una traducción automática como contenido revisado

### Requirement: Evidencia laboral publicable
El sitio MUST publicar únicamente roles, resultados, cifras, nombres y detalles laborales aprobados por el autor; cualquier dato pendiente MUST omitirse o mostrarse sin la afirmación sensible.

#### Scenario: Claims aprobados en las directrices de reescritura
- **WHEN** el sitio publica los claims aprobados explícitamente por el autor en las directrices de reescritura (latencia de estadísticas `90 s → <1 s`, rediseño `~60%` a eventos, período `04/2022 — actualidad`, integraciones OpenRTB/SSP y trayectoria de cargos en Taggify)
- **THEN** se muestran con su contexto de medición y sin presentarse como garantías independientes

#### Scenario: Métrica aprobada
- **WHEN** una cifra de impacto cuenta con aprobación editorial y de confidencialidad
- **THEN** se muestra con contexto, intervención y atribución suficientes para no presentarla como garantía independiente

#### Scenario: Métrica no aprobada
- **WHEN** una cifra o detalle laboral no cuenta con aprobación
- **THEN** el sitio omite el dato específico y conserva una descripción general verificable o anonimizada

### Requirement: Experiencia profesional diferenciada
El sitio MUST distinguir claramente la experiencia de Taggify, Municipalidad de Bolívar y Lógico, con los períodos aprobados por el autor (incluido `04/2022 — actualidad` para Taggify) y sin atribuir trabajo de un empleo a otro; en la página de experiencia cada rol MUST expandirse con logros verificables y stack confirmado.

#### Scenario: Timeline publicado
- **WHEN** una persona consulta la experiencia
- **THEN** ve empleador, rol, período aprobado y aportes con contexto y evidencia, sin mezclar propiedad, clientes ni resultados entre organizaciones

#### Scenario: Estado laboral no confirmado
- **WHEN** la continuidad de un rol no está confirmada al publicar
- **THEN** el sitio usa la última fecha confirmada y no infiere una relación laboral futura

#### Scenario: Página expandida sin contradecir la landing
- **WHEN** una persona compara la sección 04 de la landing con la página de experiencia
- **THEN** los hechos, cifras y fechas coinciden y la página agrega detalle sin contradecir el resumen de la landing

### Requirement: Catálogo open source verificable
El catálogo MUST incluir los siete proyectos definidos en el brief, con repositorio exacto, resumen, tecnologías relevantes, estado y métricas solo cuando tengan valor y fecha de observación.

#### Scenario: Proyectos destacados
- **WHEN** una persona consulta la homepage
- **THEN** ve Tokyo Night Tmux, ENIAC Development Environment y VestaCP Node.js como selección editorial con enlaces reales

#### Scenario: Catálogo completo
- **WHEN** una persona consulta la página de proyectos
- **THEN** encuentra los siete proyectos, Typewriter marcado como archivado y Typewriter Vim agrupado sin doble contabilización conceptual

#### Scenario: Métrica parcial
- **WHEN** una métrica como forks no está confirmada
- **THEN** el sitio omite ese valor en lugar de asumir cero

#### Scenario: Métrica mostrada
- **WHEN** el sitio muestra estrellas o forks
- **THEN** también muestra la fecha de captura y no los describe como usuarios, instalaciones ni prueba de dominio técnico

### Requirement: Capacidades basadas en experiencia
El sitio MUST organizar tecnologías bajo capacidades de backend, datos, plataforma y developer experience, sin afirmar el mismo nivel de dominio para cada herramienta.

#### Scenario: Presentación del stack
- **WHEN** una persona consulta la sección de capacidades
- **THEN** ve decisiones y usos aplicados antes que una pared de logotipos o una lista indiscriminada

### Requirement: Contacto profesional confirmado
El sitio MUST ofrecer LinkedIn y GitHub como vías principales y MUST publicar email, teléfono, CV o disponibilidad solo si fueron confirmados para uso público.

#### Scenario: Contacto base
- **WHEN** una persona llega al hero, header o sección final de contacto
- **THEN** puede abrir el LinkedIn y GitHub oficiales mediante enlaces accesibles

#### Scenario: Email no confirmado
- **WHEN** no existe aprobación para usar un email como contacto laboral
- **THEN** el sitio no presenta `hola@logico.com.ar` ni otro email como contacto personal

### Requirement: Identidad visual propia y accesible
La experiencia MUST usar una composición editorial industrial original, mantener contraste WCAG 2.2 AA como objetivo, foco visible, semántica, teclado y una alternativa sin movimiento no esencial.

#### Scenario: Navegación por teclado
- **WHEN** una persona recorre header, menú, selector de idioma, enlaces y controles solo con teclado
- **THEN** el foco permanece visible, el orden es lógico y todos los controles se pueden activar

#### Scenario: Movimiento reducido
- **WHEN** el sistema indica `prefers-reduced-motion: reduce`
- **THEN** las animaciones no esenciales se desactivan y ningún contenido depende de JavaScript o animación para ser visible

#### Scenario: Origen de activos
- **WHEN** se incorporan tipografías, diagramas, imágenes o iconos
- **THEN** son originales o tienen licencia compatible y no copian activos, marca, código ni contenido propietario de Palantir

### Requirement: Voz editorial en primera persona
Los textos editoriales del sitio MUST estar escritos en primera persona, con tono cálido-profesional, concreto y natural para cada idioma, y MUST evitar titulares tipo eslogan, clichés de marketing y jerga corporativa vacía.

#### Scenario: Homepage en voz propia
- **WHEN** una persona lee el hero y las intros de sección en español o inglés
- **THEN** el texto habla en primera persona de decisiones y trabajo reales en lugar de describir en abstracto o usar consignas publicitarias

#### Scenario: Resúmenes de proyectos y experiencia
- **WHEN** una persona lee las fichas de proyectos OSS o los ítems de experiencia
- **THEN** cada resumen cuenta qué construyó o hizo el autor, qué problema resuelve y suena a relato propio, no a descripción de catálogo en tercera persona

#### Scenario: Revisión anti-cliché
- **WHEN** se revisa el copy publicado buscando muletillas de marketing (por ejemplo "apasionado por", "soluciones innovadoras", "sinergia", "guru", "rockstar")
- **THEN** ninguna superficie editorial ES/EN las contiene y la equivalencia de registro entre idiomas se mantiene

### Requirement: Narrativa de contratación con evidencia
La voz humana MUST acompañarse de evidencia útil para quien evalúa una contratación: alcance, antigüedad y resultados concretos originados en el knowledge base, sin debilitar las reglas de publicabilidad ya vigentes.

#### Scenario: Seniorio legible por un recruiter
- **WHEN** una persona recorre hero, experiencia y proyectos
- **THEN** puede dimensionar los 15+ años de trayectoria y el tipo de sistemas trabajados a partir del propio relato, sin depender de listas de tecnologías sueltas

#### Scenario: Proyecto OSS con contexto propio
- **WHEN** una persona lee la ficha de un proyecto destacado
- **THEN** el resumen menciona el problema que el autor se resolvió y qué demuestra el proyecto, usando hechos verificables como la reutilización comunitaria de Tokyo Night Tmux reconocida por proyectos derivados, los objetivos de reproducibilidad de ENIAC o el vínculo de VestaCP Node.js con la operación de hosting de Lógico

#### Scenario: Métricas y claims durante el pass de copy
- **WHEN** se reescribe cualquier texto que mencione cifras o resultados laborales
- **THEN** se conservan las fechas de observación de métricas, el estado archivado de Typewriter y la omisión de claims no aprobados exigida por los requisitos existentes

### Requirement: Franja de métricas fechadas
La homepage MUST presentar una franja de datos verificables alimentada por datos versionados (no hardcodeada en templates), con su fecha de observación visible y funcionando sin JavaScript.

#### Scenario: Datos desde la fuente
- **WHEN** se renderiza la franja de métricas
- **THEN** los valores provienen de un archivo de datos con fecha de observación y la cifra de open source es derivable de los repositorios registrados

#### Scenario: Franja accesible
- **WHEN** una persona navega la franja con lector de pantalla o sin JavaScript
- **THEN** los pares valor/etiqueta se leen en orden lógico y el layout se degrada a 2x2 en móvil sin desbordes

### Requirement: Roles administrativos en paralelo
La página de experiencia MUST presentar los roles de administración de sistemas y redes en un bloque aparte, rotulado como ejercido en paralelo con Lógico y la Municipalidad, sin presentar esos períodos como exclusivos ni sumarlos a los roles principales.

#### Scenario: Bloque rotulado
- **WHEN** una persona consulta la página de experiencia
- **THEN** los roles administrativos aparecen bajo su propio encabezado con la aclaración de paralelismo, y ningún período se presenta como exclusivo del rol principal simultáneo

#### Scenario: Ítems compactos verificables
- **WHEN** una persona lee un ítem del bloque de administración
- **THEN** ve período, organización, cargo y aportes en un solo párrafo, sin cifras ni afirmaciones fuera de lo aprobado

### Requirement: Formación y capacitación proporcionada
El sitio MUST presentar la formación (diplomatura en ciberseguridad y título profesional de Analista de Sistemas) únicamente en la sección de formación de la página de experiencia, una sección de "Formación" en About y una frase en la tarjeta de plataformas de la landing, sin alterar hero, metadatos, `jobTitle` ni JSON-LD; el temario MUST aparecer como chips de contenido del programa, nunca como credenciales acreditadas por separado ni con aplicación retroactiva a roles previos.

#### Scenario: Diplomatura publicada con denominación exacta
- **WHEN** una persona consulta la sección de formación
- **THEN** la diplomatura figura como "Diplomatura en Gestión de la Ciberseguridad: Organización y Control" de la Universidad de Belgrano, 2026, con estado finalizada y aprobada, y en inglés con glosa del nombre y "completed and passed", sin equipararla a posgrado, máster ni certificación

#### Scenario: Temario como contenido del programa
- **WHEN** una persona lee los chips del temario
- **THEN** aparecen rotulados como marcos y temas del programa, sin presentarlos como certificaciones ni atribuir su aplicación a Taggify, la Municipalidad u otro rol

#### Scenario: Título profesional acotado a formación
- **WHEN** una persona busca el título "Analista de Sistemas"
- **THEN** aparece solo en las secciones de formación (experiencia y about), sin volver a cargos laborales, hero ni metadatos de marca, y sin equipararlo a licenciatura o ingeniería

#### Scenario: Datos pendientes no renderizados
- **WHEN** faltan institución, fechas, matrícula confirmada o el inventario de certificaciones está vacío
- **THEN** la plantilla no renderiza placeholders, ni secciones vacías, ni número de matrícula, ni la palabra "matriculado"

#### Scenario: Proporción en superficies de marca
- **WHEN** una persona recorre hero, franja de datos, impacto y metadatos
- **THEN** la formación no ocupa ninguno de esos lugares y la landing solo la menciona como frase final de la tarjeta de plataformas

### Requirement: Casos de ingeniería seleccionables en el hero
La homepage MUST presentar, en el lugar del gráfico técnico genérico, un módulo de casos reales de ingeniería seleccionables donde cada caso comunica problema, intervención y resultado con su diagrama específico, stack y descripción. El contenido MUST provenir de datos versionados y limitarse a afirmaciones ya aprobadas por el autor.

#### Scenario: Caso inicial sin interacción
- **WHEN** una persona abre la homepage en español o inglés
- **THEN** el caso inicial comunica problema, intervención y resultado sin interacción previa, y ese contenido está presente en el HTML generado por Jekyll

#### Scenario: Selección coherente de caso
- **WHEN** una persona selecciona otro de los cuatro casos
- **THEN** contador, descripción, stack y diagrama reflejan siempre el mismo caso, sin cambios apreciables de altura ni desplazamiento del texto o CTAs vecinos del hero

#### Scenario: Diagramas con significado distinto
- **WHEN** una persona compara los diagramas de los cuatro casos
- **THEN** difieren semánticamente entre sí (flujo hacia un bus de eventos, comparación de caminos de consulta, plataforma común entre nodos, traducción de protocolo) y no sólo en etiquetas

#### Scenario: Veracidad de las cifras
- **WHEN** el módulo muestra cifras como `90s → <1s` o el alcance de cuatro ciudades
- **THEN** usa las afirmaciones aprobadas con escape HTML correcto para `<1s`, sin precisión adicional, percentiles, benchmarks ni métricas ficticias

#### Scenario: Idioma híbrido del módulo
- **WHEN** la homepage se sirve en español y en inglés
- **THEN** selectores y descripción tienen versiones editoriales ES y EN coherentes, y las anotaciones técnicas del diagrama (etapas, valores, nodos, stack) permanecen en inglés como en el gráfico que reemplaza

### Requirement: Interacción accesible del módulo de casos
El módulo MUST ser operable por teclado y touch, degradar sin JavaScript mostrando el caso inicial sin controles inertes, y MUST respetar `prefers-reduced-motion` mostrando un estado final informativo. El módulo MUST funcionar sin nuevas dependencias ni llamadas de red.

#### Scenario: Navegación por teclado
- **WHEN** una persona opera los selectores sólo con teclado
- **THEN** puede activar cada caso, el foco permanece visible, el estado activo se expone mediante un único patrón de tabs y la activación no mezcla patrones

#### Scenario: Sin JavaScript
- **WHEN** el navegador tiene JavaScript deshabilitado
- **THEN** el caso inicial sigue visible y legible y no quedan controles no funcionales

#### Scenario: Movimiento reducido
- **WHEN** el sistema indica `prefers-reduced-motion: reduce`
- **THEN** el diagrama muestra directamente el estado final informativo, sin pulsos ni desplazamientos animados

#### Scenario: Ancho móvil mínimo
- **WHEN** una persona consulta la homepage en un ancho de 320 CSS px
- **THEN** las etapas se apilan en vertical sin scroll horizontal, sin texto truncado y sin ocultar el resultado

#### Scenario: Sin dependencias nuevas
- **WHEN** se carga la homepage con el módulo
- **THEN** no se introducen bibliotecas, CDNs, telemetría ni llamadas de red en tiempo de ejecución para esta función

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
