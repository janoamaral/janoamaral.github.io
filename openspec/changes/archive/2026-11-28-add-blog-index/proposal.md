# Proposal

## Why

La homepage muestra solo los 3 artículos más recientes y no existe forma de recorrer el archivo del blog: ni índice, ni paginación, ni enlace desde la sección de artículos. Con 6 artículos por idioma y crecimiento futuro, hace falta un listado completo navegable que preserve las URLs ya publicadas.

## What Changes

- Añadir botón "Ver más →" / "View more →" en la sección de artículos de la home, enlazando a las nuevas rutas.
- Crear índice de artículos en `/blog/` (ES) y `/en/blog/` (EN), ordenado en cronológico inverso y paginado (3 por página) con controles accesibles prev/next y numeración.
- Actualizar la navegación principal para que "Artículos"/"Writing" apunte al índice en lugar del ancla de la home.
- Extraer el markup de tarjeta de artículo a un include compartido, consumido por home e índice.
- Incorporar la dependencia `jekyll-paginate-v2` (paginación estática multiidioma por front matter), registrada en `Gemfile` y `plugins`.

## Capabilities

### New Capabilities

Ninguna.

### Modified Capabilities

- `content-publishing`: se agrega el requisito de índice de artículos paginado y navegable desde la home; los requisitos existentes de selección en home, URLs estables y contenido del blog no cambian.

## Impact

- Nuevos archivos: `blog/index.html`, `en/blog/index.html`, `_includes/article-list.html`; ediciones en `_layouts/home.html`, `_data/navigation.yml`, `assets/css/style.css`, `Gemfile`, `Gemfile.lock`, `_config.yml`.
- Las URLs existentes (home, About, experiencia, proyectos y todos los posts) permanecen intactas; `/blog/` y `/en/blog/` son rutas nuevas que no colisionan con los permalinks de posts.
- Nueva dependencia Ruby menor (`jekyll-paginate-v2`), instalada vía bundle con lockfile actualizado para el workflow de GitHub Pages.
- Paginación 100% estática (HTML enlaces, cero JavaScript), consistente con los requisitos de rendimiento y accesibilidad vigentes.
