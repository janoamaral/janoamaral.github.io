# Proposal

## Why

El CV maestro (v1.3) incorporó formación que el sitio no refleja: la Diplomatura en Gestión de la Ciberseguridad (Universidad de Belgrano, 2026) y el título profesional de Analista de Sistemas. Integrarla con peso medio complementa la trayectoria de infraestructura y liderazgo con un marco de gobierno y gestión de riesgo, sin diluir la marca de backend de baja latencia.

## What Changes

- Nueva sección "Formación y capacitación" en `/experiencia/` y `/en/experience/` (h2 + ítems en h3 con el patrón visual de `experience-item`), entre infraestructura y el CTA: la diplomatura con denominación exacta, estado finalizado/aprobado, texto y temario como chips con rótulo visible; el título "Analista de Sistemas" como ítem compacto "Formación formal".
- `_data/education.yml` con el schema del brief (`education` + `certifications: []`); la plantilla no renderiza nada vacío ni placeholders. Título e ítem con textos por idioma (EN con glosa del nombre del programa, nunca "Master's/postgraduate").
- Landing: única frase nueva al final de la tarjeta "Plataformas e infraestructura".
- About: nueva sección "Formación" entre "Herramientas y comunidad" y "Fuera del trabajo" (ES/EN).
- Sin cambios en hero, eyebrow, títulos, meta descriptions, `jobTitle` ni JSON-LD.
- Autorización editorial: el brief aprueba la denominación "Diplomatura en Gestión de la Ciberseguridad: Organización y Control" (nunca "Curso de Posgrado"), estado "finalizada y aprobada", y el temario como contenido del programa (no credenciales).
- Fuera del sitio hasta confirmación del autor: institución/fecha del título de Analista de Sistemas, vigencia de matrícula (no usar "matriculado"), texto literal del certificado e inventario de certificaciones vencidas.

## Capabilities

### New Capabilities

Ninguna.

### Modified Capabilities

- `professional-portfolio`: ADDED "Formación y capacitación proporcionada" — formación visible solo en las tres superficies definidas, temario como chips nunca como credenciales, sin aplicación retroactiva de marcos y sin render de datos pendientes.

## Impact

- Archivos: `_data/education.yml` (nuevo), `_includes/education-item.html` (nuevo, reusa clases `experience-item`/`project-tech`/`meta`), `experience.markdown`, `experience-en.markdown` (sección), `_layouts/home.html` (una frase), `about.markdown`, `about-en.markdown` (sección).
- Sin CSS nuevo (clases existentes reutilizadas), sin cambios de rutas, URLs, dependencias ni metadatos.
