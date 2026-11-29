# Spec Delta

## MODIFIED Requirements

### Requirement: Experiencia profesional diferenciada
El sitio MUST distinguir claramente la experiencia de Taggify, Municipalidad de Bolívar y Lógico, con los períodos aprobados por el autor (incluido `04/2022 — actualidad` para Taggify) y sin atribuir trabajo de un empleo a otro; en la página de experiencia cada rol MUST expandirse con logros verificables y stack confirmado.

#### Scenario: Timeline publicado
- **WHEN** una persona consulta la experiencia
- **THEN** ve empleador, rol, período aprobado y aportes con contexto y evidencia, sin mezclar propiedad, clientes ni resultados entre organizaciones

#### Scenario: Estado laboral no confirmado
- **WHEN** la continuidad de un rol no está confirmada al publicar
- **THEN** el sitio usa la última fecha confirmada y no infiere una relación laboral futura

#### Scenario: Página expandida sin contradecir la landing
- **WHEN** una persona compara la sección 04 de la landing con la página de experiencia
- **THEN** los hechos, cifras y fechas coinciden y la página agrega detalle sin contradecir el resumen de la landing

## ADDED Requirements

### Requirement: Roles administrativos en paralelo
La página de experiencia MUST presentar los roles de administración de sistemas y redes en un bloque aparte, rotulado como ejercido en paralelo con Lógico y la Municipalidad, sin presentar esos períodos como exclusivos ni sumarlos a los roles principales.

#### Scenario: Bloque rotulado
- **WHEN** una persona consulta la página de experiencia
- **THEN** los roles administrativos aparecen bajo su propio encabezado con la aclaración de paralelismo, y ningún período se presenta como exclusivo del rol principal simultáneo

#### Scenario: Ítems compactos verificables
- **WHEN** una persona lee un ítem del bloque de administración
- **THEN** ve período, organización, cargo y aportes en un solo párrafo, sin cifras ni afirmaciones fuera de lo aprobado
