# Tasks

## 1. Datos e include

- [x] 1.1 Extender `_data/experience.yml` con `detail_summary`, `highlights` (lead/text ES/EN) y `stack` para los tres roles, conservando `summary` intacto para la landing, y verificar parseo YAML y campos por idioma.
- [x] 1.2 Crear `_data/infrastructure.yml` con los 4 roles administrativos (período, organización, cargo, resumen ES/EN) y verificar que ningún período se solapa como exclusivo de un rol principal.
- [x] 1.3 Extender `_includes/experience-item.html` con el flag `detail` (resumen expandido, highlights con `<strong>`, chips `project-tech`) y verificar que la sección 04 de la landing renderiza exactamente los mismos strings que antes.

## 2. Páginas y estilos

- [x] 2.1 Reescribir `experience.markdown` y `experience-en.markdown` (lead propio, h1 "Experiencia", bloque de administración con h2/h3, cierre CTA, sin nota defensiva) con metadatos `title` "Experiencia — Alejandro Amaral".
- [x] 2.2 Ajustar `_layouts/page.html` con soporte opcional `lead`, `heading` y `article` (sin efecto en about/proyectos) y verificar render de esas páginas idéntico al previo.
- [x] 2.3 Añadir CSS mínimo de `.experience-highlights` (viñetas sobrias, espaciado, sin sangrías excesivas en móvil) y verificar que los chips reutilizan `project-tech` sin CSS duplicado.
- [x] 2.4 Actualizar metadatos ES/EN (`title`, `description`) y verificar OG/Twitter derivados, canonical y `hreflang` intactos.

## 3. Verificación final

- [x] 3.1 Build de producción sin warnings nuevos, grep de la lista prohibida (`Staff`, `exactly`, `alta disponibilidad`, `zero`, `DMP`, `Discord`, `Vegas`, `After Effects`, `Premiere`) en ambas páginas, y ausencia total de la nota defensiva en el repo.
- [x] 3.2 Playwright sobre `/experiencia/` y `/en/experience/`: h1 único, jerarquía sin saltos, overflow 360–1920 + zoom, teclado/foco, y screenshots de control a 360 y 1280.
- [x] 3.3 Verificar que ningún hecho contradice la landing (strings de sección 04 intactos, cifras coincidentes), validar `openspec validate --strict` y entregar el resumen final.
