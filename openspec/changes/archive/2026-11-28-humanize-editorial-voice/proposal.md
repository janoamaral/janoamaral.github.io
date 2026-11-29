# Proposal

## Why

Tras el rediseño, el sitio comunica credibilidad técnica pero con una voz fría: titulares tipo eslogan, resúmenes de proyecto en tercera persona tipo catálogo y secciones que describen en abstracto en lugar de contar lo que Alejandro hizo y por qué importa. Para un recruiter el sitio debe sonar como una persona senior contando su trabajo, no como una landing; la voz humana es además el diferencial frente a portfolios genéricos generados con la misma estética.

## What Changes

- Reescribir los textos editoriales ES/EN en primera persona, tono cálido-profesional y concreto: hero, intros de sección, impacto, capacidades, experiencia, about, contacto y CTAs.
- Reescribir los resúmenes de `_data/projects.yml` y `_data/experience.yml` como relatos propios (qué construí, qué problema resuelve, qué demuestra), usando los hechos del knowledge base: proyectos derivados que citan Tokyo Night Tmux como fuente, objetivos técnicos de ENIAC, VestaCP Node.js como complemento de la experiencia de hosting de Lógico.
- Reemplazar titulares-slogan por afirmaciones personales verificables (p. ej. pasar de "DISEÑO SISTEMAS. CONSTRUYO SOLUCIONES." a una headline en primera persona) manteniendo la jerarquía visual existente.
- Ajustar descripciones meta (`_config.yml`, front matter de index) a la misma voz.
- Conservar intactos: estructura de páginas, rutas/permalinks, estilos y tokens, datos de contacto, reglas de evidencia (métricas con fecha, claims no aprobados ocultos, Typewriter archivado) y la equivalencia informativa ES/EN.
- No se agregan secciones, componentes, dependencias ni cambios visuales; es un cambio de contenido editorial sobre las superficies existentes.
- Corrección de identidad dirigida por el autor durante la implementación: toda autodescripción profesional pasa de "ingeniero de software / software engineer" a "analista de sistemas / systems analyst" (hero, títulos, metadatos y JSON-LD); el cargo de Taggify se presenta como "Desarrollador Senior / Tech Lead" para conservar la seniority sin el título de ingeniero.

## Capabilities

### New Capabilities

Ninguna.

### Modified Capabilities

- `professional-portfolio`: se agregan requisitos de voz editorial (primera persona, concreto, sin clichés de marketing) y de narrativa orientada a contratación (contar trabajo propio con contexto y evidencia, manteniendo las reglas de publicabilidad ya especificadas).

## Impact

- Afecta `_layouts/home.html` (strings editoriales), `_includes/hero.html` (headline/lead), `_data/profile.yml`, `_data/experience.yml`, `_data/projects.yml`, `about.markdown`, `about-en.markdown`, front matter de `index.markdown`/`index-en.markdown` y `description` de `_config.yml`.
- No afecta `content-publishing`: URLs, build, metadatos técnicos, feed y accesibilidad permanecen sin cambios de comportamiento.
- No requiere nuevas dependencias, plugins ni assets.
- Riesgo editorial: la reescritura no debe introducir claims laborales no aprobados ni métricas sin fecha; las reglas existentes de la spec siguen vigentes durante el pass de copy.
