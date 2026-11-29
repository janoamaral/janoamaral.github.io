# Tasks

## 1. Dependencia y configuración

- [x] 1.1 Añadir `jekyll-paginate-v2` al `Gemfile` (grupo `jekyll_plugins`), ejecutar `bundle install`, registrar el plugin en `plugins:` de `_config.yml` y verificar que el build de producción sigue funcionando sin la nueva paginación activa.
- [x] 1.2 Leer el README y código del gem instalado y fijar la sintaxis exacta: el filtro de idioma nativo es `locale` (clave de front matter), con `sort_field`/`sort_reverse`, `per_page`, `permalink: '/page/:num/'` y `page_trail` con `num`/`path`/`title`.

## 2. Índice y navegación

- [x] 2.1 Añadir el metadato `locale: es|en` al front matter de los 12 posts (una línea por archivo, junto a `lang`) y verificar con `git diff` que ningún cuerpo, `permalink`, `translation`, fecha ni título fue modificado.
- [x] 2.2 Crear `_includes/article-list.html` con las tarjetas de artículo, refactorizar la sección de artículos de la home para consumirlo con `limit=3` y verificar que `/` y `/en/` muestran los mismos 3 artículos más recientes que antes del refactor.
- [x] 2.3 Crear `blog/index.html` y `en/blog/index.html` con front matter `pagination` (per_page 3, fecha descendente, `locale` por idioma, `translation` recíproca, permalink `/page/:num/`), controles prev/next y numeración con estado accesible, y verificar que `/blog/` y `/en/blog/` listan 3 artículos del idioma correcto ordenados del más reciente al más antiguo.
- [x] 2.4 Verificar que `/blog/page/2/` y `/en/blog/page/2/` existen con los 3 artículos restantes por idioma, que los enlaces prev/next respetan el idioma activo y que las páginas hijas conservan `lang` correcto.
- [x] 2.5 Añadir botón "Ver más →" / "View more →" en la sección de artículos de la home y actualizar `_data/navigation.yml` para que "Artículos"/"Writing" apunte a `/blog/` y `/en/blog/`, y verificar que el ancla previa deja de ser el destino del menú.
- [x] 2.6 Añadir estilos de paginación (lista horizontal, foco visible, `aria-current` diferenciado) y verificar contraste y teclado sobre los controles.

## 3. Verificación y cierre

- [x] 3.1 Ejecutar el build de producción y verificar que todas las URLs existentes (home, páginas y posts) permanecen, que `feed.xml` sigue válido y que ningún cuerpo de post fue modificado.
- [x] 3.2 Ejecutar control visual Playwright (360–1920 px + zoom) sobre `/blog/` y `/en/blog/`, y verificación de accesibilidad de los controles de paginación.
- [x] 3.3 Validar el cambio con `openspec validate --strict` y entregar resumen con rutas nuevas, dependencia añadida y decisiones registradas.
