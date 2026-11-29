# Spec Delta

## MODIFIED Requirements

### Requirement: Posicionamiento profesional inmediato
La homepage MUST identificar a Alejandro Amaral como Tech Lead orientado a backend y sistemas distribuidos con más de 15 años de experiencia, y MUST priorizar su contratación profesional sobre la oferta comercial de Lógico.

#### Scenario: Primera vista de la homepage
- **WHEN** una persona abre la homepage en español o inglés
- **THEN** puede ver el nombre, rol, propuesta de valor y enlaces a LinkedIn y GitHub sin navegar a otra página

#### Scenario: Afiliación con Lógico
- **WHEN** la homepage menciona a Lógico
- **THEN** lo presenta como afiliación secundaria y no como identidad principal ni catálogo de servicios

### Requirement: Evidencia laboral publicable
El sitio MUST publicar únicamente roles, resultados, cifras, nombres y detalles laborales aprobados por el autor; cualquier dato pendiente MUST omitirse o mostrarse sin la afirmación sensible. Los claims aprobados explícitamente por el autor en las directrices de este cambio (latencia de estadísticas `90 s → <1 s`, rediseño `~60%` a eventos, período `04/2022 — actualidad`, integraciones OpenRTB/SSP y trayectoria de cargos en Taggify) son publicables con su contexto de medición y sin presentarse como garantías independientes.

#### Scenario: Métrica aprobada
- **WHEN** una cifra de impacto cuenta con aprobación editorial y de confidencialidad
- **THEN** se muestra con contexto, intervención y atribución suficientes para no presentarla como garantía independiente

#### Scenario: Métrica no aprobada
- **WHEN** una cifra o detalle laboral no cuenta con aprobación
- **THEN** el sitio omite el dato específico y conserva una descripción general verificable o anonimizada

## ADDED Requirements

### Requirement: Franja de métricas fechadas
La homepage MUST presentar una franja de datos verificables alimentada por datos versionados (no hardcodeada en templates), con su fecha de observación visible y funcionando sin JavaScript.

#### Scenario: Datos desde la fuente
- **WHEN** se renderiza la franja de métricas
- **THEN** los valores provienen de un archivo de datos con fecha de observación y la cifra de open source es derivable de los repositorios registrados

#### Scenario: Franja accesible
- **WHEN** una persona navega la franja con lector de pantalla o sin JavaScript
- **THEN** los pares valor/etiqueta se leen en orden lógico y el layout se degrada a 2x2 en móvil sin desbordes
