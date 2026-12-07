---
layout: project
project_id: tokyo-night-tmux
lang: es
locale: es
title: Tokyo Night Tmux
tagline: Una barra de estado de tmux que se toma en serio la configuración.
summary: >-
  Tema oscuro para tmux adaptado de Tokyo Night, con widgets contextuales de
  Git, red, batería y sesión. Instalable en macOS, Arch, Ubuntu y Alpine, con
  documentación y estructura pensada para contribuidores.
category: developer-tooling
priority: 100
permalink: /proyectos/tokyo-night-tmux/
translation: /en/projects/tokyo-night-tmux/
capabilities:
  - title: Temas
    description: Variante visual adaptada del tema Tokyo Night de VS Code, con paleta y glifos Nerd Font coherentes en toda la barra.
  - title: Widgets contextuales
    description: Segmentos de Git, GitHub y GitLab junto a información de red, batería, reproducción de música e identificación de sesión.
  - title: Instalación multiplataforma
    description: Dependencias documentadas e instrucciones específicas para macOS, Arch Linux, Ubuntu/Debian y Alpine.
architecture_text: >-
  La barra de estado de tmux se compone como segmentos independientes generados
  por scripts de shell. Cada widget consulta su propia fuente de datos —git y
  jq para la información de repositorio, playerctl para la reproducción— y
  renderiza glifos de Nerd Font en la paleta del tema. El orden y los módulos
  se controlan desde la configuración de tmux, sin tocar los scripts.
published: true
---

Tokyo Night Tmux empezó como un ajuste personal y terminó siendo el proyecto
open source que más me enseño sobre mantener software para otras personas.

El problema era simple: quería una barra de estado de tmux que se sintiera
propia, con la información que realmente miro mientras trabajo —estado del
repositorio, sesión activa, contexto de red— y con una estética que no
pareciera un panel de control de los años noventa. Las opciones existentes
eran temas estáticos o barras que exigían configurar más de lo que
resolvían.

La decisión fue tratar la barra como un sistema de widgets y no como un
dibujo fijo. Cada segmento —Git, GitHub, GitLab, red, batería, música,
sesión— es un módulo con su propia lógica de datos y su propio render. Eso
hace trivial reordenar la barra, desactivar lo que no se usa o extender con
un widget nuevo. La contrapartida es honesta: el tema depende de Bash 4.2+
y de Nerd Fonts v3+, y el README documenta esas dependencias explícitamente
para macOS, Arch, Ubuntu/Debian y Alpine, porque una barra que no arranca no
es un tema, es un ticket de soporte.

Que la paleta sea una adaptación de Tokyo Night —el tema de VS Code— no es
casual: gran parte del valor de un tema de terminal es que conviva con el
resto del entorno. El README lo declara abiertamente, igual que la preview
del repo muestra el resultado real con la terminal y la fuente que uso.

Lo que más me orgullece no es la paleta sino el mantenimiento. Hay CI con
pre-commit, documentación de instalación por plataforma, capturas reales en
el repositorio y una estructura que les permite a los contribuidores
agregar widgets sin pelearse con el core. Hoy el proyecto tiene comunidad:
personas que reportan issues, envían correcciones y usan el tema en
sistemas que yo nunca probé.

Para mí, este proyecto acredita algo concreto: puedo diseñar una pequeña
arquitectura —módulos, configuración, separación de datos y render—,
documentarla para que otros la usen, y sostenerla en el tiempo. Es
ingeniería de herramienta cotidiana, la clase de trabajo que no figura en
ningún paper pero que cientos de barras de estado usan todos los días.
