# Tasks

## 1. Guía de voz y datos de perfil

- [x] 1.1 Definir en `_data/profile.yml` la voz base: reescribir `lead` ES/EN en primera persona cálida y concreta (qué hago, para quién, con qué antigüedad), y verificar que no queda copy de catálogo ni muletillas de marketing en el archivo.
- [x] 1.2 Reescribir los `summary` de `_data/experience.yml` ES/EN como relato propio (qué hice/hago en cada organización, con el período ya confirmado), y verificar que los flags de aprobación y períodos existentes no cambian.

## 2. Hero y homepage en voz propia

- [x] 2.1 Reemplazar en `_includes/hero.html` la headline tipo eslogan por una afirmación propia ES/EN, ajustar el `lead` al tono humano y verificar que nombre, rol, LinkedIn y GitHub siguen visibles en la primera vista sin cambios de markup ni estilos.
- [x] 2.2 Reescribir en `_layouts/home.html` los títulos e intros de sección (impacto, OSS, capacidades, experiencia, writing, about, contacto) y los ítems de impacto en primera persona ES/EN, y verificar que la jerarquía de secciones, ids de ancla y enlaces permanecen idénticos.
- [x] 2.3 Humanizar los CTAs y etiquetas de acción (hero, contacto, tarjetas) en ambos idiomas manteniendo los `href` existentes, y verificar que ningún CTA promete disponibilidad ni datos no confirmados.

## 3. Datos de proyectos y experiencia

- [x] 3.1 Reescribir los `summary` de los siete proyectos en `_data/projects.yml` como cuentas propias usando el knowledge base (reutilización reconocida por proyectos derivados en Tokyo Night Tmux, objetivos de reproducibilidad de ENIAC, VestaCP Node.js junto a la operación de hosting de Lógico, Sparkle CLI como experimento, familia Typewriter archivada), y verificar que repositorios, métricas, `observed_on`, estados y agrupaciones quedan intactos.
- [x] 3.2 Verificar tras el pass de datos que el build no contiene claims no aprobados (`~90 s`, `<1 s`, near-real-time, estado laboral no confirmado) y que ninguna métrica pierde su fecha de observación.

## 4. About y metadatos

- [x] 4.1 Ajustar `about.markdown` y `about-en.markdown` al mismo registro humano (solo pass de tono donde suena a catálogo), y verificar que permalinks, `translation`, estructura de headings y enlaces GitHub/LinkedIn no cambian.
- [x] 4.2 Alinear las descripciones meta a la voz (front matter de `index.markdown` e `index-en.markdown`, `description` de `_config.yml`), y verificar que feed y `<meta name="description">` publican la nueva versión sin exponer contacto no aprobado.

## 5. Verificación editorial y de regresión

- [x] 5.1 Ejecutar el build de producción y una revisión anti-cliché ES/EN sobre el HTML generado (muletillas de marketing ausentes, primera persona presente en hero, secciones, proyectos y experiencia), corrigiendo cada hallazgo.
- [x] 5.2 Comparar el inventario de rutas con el estado previo al cambio y verificar que ES/EN conservan la misma jerarquía informativa, que las URLs de páginas y posts no cambiaron, y que screenshots de control (390 y 1440 px) no muestran rupturas de layout por textos más largos.

## 6. Corrección de identidad profesional (dirigida por el autor)

- [x] 6.1 Reemplazar toda autodescripción "ingeniero de software / software engineer" por "analista de sistemas / systems analyst" en hero, títulos de página, descripciones meta, about y JSON-LD, presentar el cargo de Taggify como "Desarrollador Senior / Tech Lead", y verificar que ninguna superficie editorial ni el feed publica el título de ingeniero.
