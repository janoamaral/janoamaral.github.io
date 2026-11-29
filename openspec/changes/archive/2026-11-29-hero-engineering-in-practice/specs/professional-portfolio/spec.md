# Spec Delta

## ADDED Requirements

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
