# Spec Delta

## ADDED Requirements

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
