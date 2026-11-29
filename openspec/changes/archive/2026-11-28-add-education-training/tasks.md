# Tasks

## 1. Datos e include

- [x] 1.1 Crear `_data/education.yml` con el schema del brief (`education`: diplomatura con `status: completed` y `topics`, título profesional con `kind: professional_degree`; `certifications: []`), textos ES/EN (glosa EN del nombre, nunca posgrado/máster) y verificar parseo y campos por idioma.
- [x] 1.2 Crear `_includes/education-item.html` con el patrón visual de `experience-item` (período/etiqueta + institución; h3 + texto; chips `project-tech` con rótulo `meta`), tolerante a campos ausentes, y verificar que reutiliza clases sin CSS nuevo.
- [x] 1.3 Insertar la sección "Formación y capacitación" (h2) en `experience.markdown` y "Education and training" en `experience-en.markdown`, entre el bloque de infraestructura y el CTA, y verificar jerarquía h1→h2→h3 y que `certifications` vacío no renderiza nada.

## 2. Landing y About

- [x] 2.1 Añadir la única frase aprobada al final de la tarjeta "Plataformas e infraestructura" en `_layouts/home.html` (ES/EN) y verificar que ninguna otra sección de la landing cambia.
- [x] 2.2 Añadir la sección "Formación" / "Education" en `about.markdown` y `about-en.markdown` entre "Herramientas y comunidad" y "Fuera del trabajo", y verificar lead, demás secciones y metadatos intactos.

## 3. Verificación final

- [x] 3.1 Build de producción sin warnings nuevos; grep de términos prohibidos (`[Pp]osgrado`, `[Mm][áa]ster`, `especializaci`, `licenciad`, `ingenier[ií]a en`, `[Bb]achelor`, `CISO`, `\bauditor\b`, `certificad[oa] en`, `[Cc]ertified`, `experto`, `especialista en ciber`, `expert in`, `cybersecurity specialist`, `matricul`) sobre las páginas generadas, documentando las coincidencias legítimas del temario.
- [x] 3.2 Verificar hero, eyebrow, títulos, `meta description`, `jobTitle` y JSON-LD sin cambios respecto al estado previo; `openspec validate --strict`.
- [x] 3.3 Playwright sobre `/experiencia/` y `/en/experience/`: overflow 360–1920 + zoom, jerarquía, foco y screenshots de control; entregar el resumen final con los datos pendientes del autor.
