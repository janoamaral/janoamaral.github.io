# Proposal

## Why

La página de Experiencia quedó atrás del nuevo lineamiento editorial: tres tarjetas de un párrafo, sin evidencia (logros, stack) y una nota al pie defensiva que resta autoridad. Debe ser la versión expandida y comprobable de lo que afirma la landing, para recruiters y desarrolladores.

## What Changes

- Expandir los tres roles principales con resumen propio, highlights con primera frase en `<strong>` y chips de stack (reutilizando `project-tech`).
- Nuevo bloque "Infraestructura y administración de sistemas" (h2 + intro + 4 ítems compactos con cargo en h3), rotulado como roles ejercidos en paralelo, sin presentar períodos como exclusivos.
- Reemplazar la nota defensiva por un cierre con CTA (texto + botones Contactar/LinkedIn).
- Metadatos: `<title>` "Experiencia — Alejandro Amaral" (h1 sigue siendo "Experiencia"), meta description nueva en ES/EN; JSON-LD y hreflang sin cambios.
- Autorización editorial: el documento de directivas aprueba los detalles de Taggify (eventos, ~60%, SSPs Outcon/VIOOH, OpenRTB 2.3, H3), Municipalidad (equipo, SSO, 147, RUIPABI) y Lógico (cámaras, ARBA, MikroTik), y los 4 roles administrativos paralelos (EDP Agro, Cámara, Instituto, Zerouno).
- Decisiones de integración: la landing no se toca — el include `experience-item` se extiende con flag `detail` y `_data/experience.yml` suma `detail_summary`/`highlights`/`stack` que solo la página renderiza; los roles administrativos viven en `_data/infrastructure.yml` y reutilizan el mismo patrón de tarjeta.
- Excluido por directiva: la experiencia multimedia (2003–2010) no aparece.

## Capabilities

### New Capabilities

Ninguna.

### Modified Capabilities

- `professional-portfolio`: MODIFIED "Experiencia profesional diferenciada" (períodos aprobados por el autor, incluido "04/2022 — actualidad"; mismo nivel de detalle sin mezclar organizaciones); ADDED "Roles administrativos en paralelo" (bloque rotulado, ítems compactos, sin períodos sumados ni exclusividad).

## Impact

- Archivos: `experience.markdown`, `experience-en.markdown` (reescritura), `_includes/experience-item.html` (flag `detail`), `_data/experience.yml` (campos nuevos), `_data/infrastructure.yml` (nuevo), `_layouts/page.html` (lead propio y modo `.article` opcional, sin efecto en about/proyectos), `assets/css/style.css` (`.experience-highlights` mínimo).
- Fuera de alcance: landing (sección 04 intacta, verificada), about, proyectos, blog, navegación, footer.
- Sin cambios de rutas, URLs ni dependencias.
