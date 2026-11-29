# Spec Delta

## ADDED Requirements

### Requirement: Índice de artículos paginado
El sitio MUST ofrecer un índice de artículos en `/blog/` y `/en/blog/` con listado cronológico inverso, paginado estáticamente y navegable desde la home mediante un botón "Ver más".

#### Scenario: Índice en español
- **WHEN** una persona abre `/blog/`
- **THEN** ve los artículos en español del más reciente al más antiguo, paginados, sin mezclar artículos en inglés

#### Scenario: Índice en inglés
- **WHEN** una persona abre `/en/blog/`
- **THEN** ve los artículos en inglés del más reciente al más antiguo, paginados, sin mezclar artículos en español

#### Scenario: Página adicional
- **WHEN** el número de artículos supera el tamaño de página
- **THEN** el índice expone páginas numeradas y enlaces prev/next funcionales que respetan el idioma activo

#### Scenario: Acceso desde la home
- **WHEN** una persona está en la sección de artículos de la home
- **THEN** un botón "Ver más" lleva al índice del idioma activo y la navegación principal enlaza el índice directamente

#### Scenario: Paginación sin JavaScript
- **WHEN** una persona navega las páginas del índice sin JavaScript
- **THEN** los controles funcionan como enlaces HTML estáticos con estado actual marcado de forma accesible
