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
  por scripts de shell. Cada widget consulta su propia fuente de datos (git y
  jq para la información de repositorio, playerctl para la reproducción) y
  renderiza glifos de Nerd Font en la paleta del tema. El orden y los módulos
  se controlan desde la configuración de tmux, sin tocar los scripts.
published: true
---

Paso bastante tiempo en la terminal. Entre tmux, Zsh y Neovim, buena parte
de mi entorno termina siendo archivos de configuración y atajos de teclado.
Tokyo Night Tmux es parte de ese conjunto: una barra de estado con la paleta
de Tokyo Night y widgets para tener a mano información del repositorio,
la sesión, la red o la batería.

La barra se arma por segmentos. Cada widget tiene su script y se ocupa de
obtener y mostrar sus datos. Desde la configuración de tmux podés elegir
cuáles usar y en qué orden. Si no te interesa ver la música que está
sonando, por ejemplo, ese módulo queda afuera.

Hay algunos requisitos a tener en cuenta antes de instalarlo: Bash 4.2 o
superior y Nerd Fonts v3 o superior. Los glifos son parte de la barra, así
que la fuente importa. En el repositorio están las instrucciones para
macOS, Arch, Ubuntu/Debian y Alpine, junto con capturas para ver cómo queda.

Para probar otra distribución de la barra, empezá por las opciones de
configuración. Los scripts quedan para cuando quieras cambiar el
comportamiento de un widget o agregar uno.
