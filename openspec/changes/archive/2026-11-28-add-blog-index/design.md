# Design

## Context

La home lista los 3 posts más recientes por idioma (Jekyll ordena `site.posts` en cronológico inverso por defecto). No existe índice de archivo. Los posts ES usan URLs derivadas de categoría/fecha/slug bajo `/blog/...` y los EN usan `permalink` bajo `/en/blog/...`, con `lang` explícito en el front matter de cada post.

## Goals / Non-Goals

**Goals:**

- Índice completo por idioma en `/blog/` y `/en/blog/`, cronológico inverso, paginado y accesible.
- Paginación estática pura (enlaces HTML, cero JS) consistente con la spec de rendimiento.
- Reutilizar el markup de tarjeta de artículo entre home e índice.

**Non-Goals:**

- No se cambia el contenido, URLs ni layout de los artículos existentes.
- No se agregan filtros por categoría, búsqueda ni RSS por idioma.
- No se paginan otras colecciones.

## Decisions

### 1. Paginación con `jekyll-paginate-v2`

Alternativas: `jekyll-paginate` (clásico) solo pagina el `index.html` raíz y no filtra por front matter — inservible para índices bilingües; paginación client-side con JS viola el requisito sin-JS; páginas duplicadas manuales no escalan. `jekyll-paginate-v2` pagina cualquier página vía front matter, soporta filtrado por `lang`, sort por fecha y rutas hijas `/blog/page/N/`. Es una gema compatible con Jekyll 4.3.4 y se instala vía bundle con lockfile, igual que el resto de los plugins ya usados por el workflow de GitHub Pages.

### 2. Páginas físicas `blog/index.html` y `en/blog/index.html`

Sin `permalink` custom: las páginas hijas de la paginación (`page/2/`) se generan relativas al directorio de la página fuente, que coincide con la ruta deseada. `/blog/` convive con los posts ES (subrutas `/blog/general/...`); `/en/blog/` convive con los permalinks EN. Ambas declaran `translation` recíproca para el selector de idioma y `hreflang`.

### 3. Tamaño de página 3

Mantiene la grilla de 3 columnas del sistema editorial, coincide con la sección de la home (3 artículos) y con 6 posts por idioma genera exactamente 2 páginas equilibradas hoy; el mecanismo escala solo con contenido nuevo.

### 4. Config por página, orden explícito y metadato `locale`

Cada índice declara en front matter `pagination: { enabled: true, per_page: 3, sort_field: 'date', sort_reverse: true, locale: es|en, permalink: '/page/:num/', trail: 2/2 }`, sin defaults globales en `_config.yml`. El plugin filtra idioma por la clave `locale` del front matter de cada post (clave documentada; no existe filtro genérico por `lang`), por lo que los 12 posts reciben una línea `locale: es|en` junto a su `lang` existente — cambio de metadato únicamente, sin tocar cuerpos, URLs ni fechas. El orden y el filtro quedan visibles en la propia página que los usa.

### 5. Include compartido `_includes/article-list.html`

Home e índice consumen el mismo include para las tarjetas; la home pasa `limit=3` y el índice pasa la página del paginator. Elimina la duplicación que existía inline en la home sin crear un design system mayor.

## Risks / Trade-offs

- [Sintaxis de `filter` de paginate-v2 varía por versión] → verificado contra el código del gem 3.0.0: solo filtra por `category`/`tag`/`locale`; se usa `locale` y se añade el metadato a los posts sin tocar sus cuerpos.
- [Editar archivos de posts, aun solo metadato, es zona sensible] → `git diff` debe mostrar exactamente una línea añadida por post (`locale:`) y ninguna modificación en cuerpos, `permalink`, `lang`, `translation`, fechas ni títulos; verificación con conteo de archivos y diff.
- [Páginas hijas pueden no heredar `lang`] → verificar `html lang` y `hreflang` en `/blog/page/2/`; si el plugin no propaga front matter, aceptar la limitación documentada (hijas sin hreflang) porque el canonical sigue siendo correcto.
- [Lockfile cambia] → `bundle install` actualiza `Gemfile.lock` localmente; el workflow de Pages ya hace `bundler-cache: true`, por lo que CI reproduce el lock sin pasos extra.
- [Botón "Ver más" alarga la home] → mismo patrón visual que "Ver todos los proyectos"; verificación de overflow en 360/390/1440.
