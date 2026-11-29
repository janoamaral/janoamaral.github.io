# Spec Delta

## MODIFIED Requirements

### Requirement: Posicionamiento profesional inmediato
La homepage MUST identificar a Alejandro Amaral como Analista de Sistemas y Tech Lead con más de 15 años de experiencia, y MUST priorizar su contratación profesional sobre la oferta comercial de Lógico.

#### Scenario: Primera vista de la homepage
- **WHEN** una persona abre la homepage en español o inglés
- **THEN** puede ver el nombre, rol, propuesta de valor y enlaces a LinkedIn y GitHub sin navegar a otra página

#### Scenario: Afiliación con Lógico
- **WHEN** la homepage menciona a Lógico
- **THEN** lo presenta como afiliación secundaria y no como identidad principal ni catálogo de servicios

## ADDED Requirements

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
