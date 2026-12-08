---
layout: project
project_id: typewriter
lang: es
locale: es
title: Typewriter
tagline: Un entorno visual sobrio, inspirado en iA Writer.
summary: >-
  Familia de esquemas de color inspirada en iA Writer para Vim, airline,
  lightline, tmux y terminales rxvt/xterm. Hoy está archivada — la dejo
  pública porque sigue siendo parte del recorrido.
category: visual-themes
priority: 30
permalink: /proyectos/typewriter/
translation: /en/projects/typewriter/
capabilities:
  - title: De editor a terminal
    description: El mismo lenguaje visual en Vim, vim-airline, vim-lightline, tmux y urxvt/xterm — un solo tema para todo el entorno.
  - title: Anatomía simple
    description: Esquemas puros de configuración, en el formato nativo de cada herramienta — sin plugins que mantener ni pasos de build.
  - title: Familia de repositorios
    description: Variantes para GTK, cmus, vifm y Xresources bajo el paraguas de la organización, enlazadas como recursos.
architecture_text: >-
  Cada variante de la familia es la misma paleta traducida al formato nativo
  de su herramienta — un archivo de colorscheme para Vim, variables de tema
  para tmux, valores de recurso para las terminales. No hay build ni
  indirección — la definición de color que ves en el archivo es la que corre
  en pantalla, y aplicar el tema es simplemente cargar el archivo correcto.
published: true
---

Typewriter nació de una pregunta de estética de trabajo — qué pasaría si el
entorno entero de desarrollo tuviera la compostura tipográfica de iA
Writer — el editor que mejor entendió que escribir es pensar, y que el
software alrededor de esa tarea debería desaparecer.

La respuesta fue una familia — no un tema, sino el mismo sistema de color
traducido al formato nativo de cada pieza del entorno — Vim y sus
statuslines, tmux, las terminales urxvt y xterm, y después las variantes
que la comunidad pidió — GTK para las apps del escritorio, cmus para la
música, vifm para los archivos. Un lenguaje visual continuo de la primera
línea de código al último commit del día.

Elegir el formato nativo de cada herramienta fue la decisión de diseño
central — sin capa de abstracción, sin generador, sin build. Un colorscheme
de Vim se lee en cinco minutos y se modifica en treinta segundos — esa
fricción baja es la que hace que un tema se mantenga vivo en lugar de
convertirse en un proyecto aparte más pesado que el problema que resuelve.

El repositorio principal está archivado hoy — es un hecho verificable en
GitHub y lo muestro sin vueltas. Lo archivé cuando dejé de usar esa
composición concreta de herramientas, y no quise fingir mantenimiento que no
existía. Pero lo dejo público porque sigue siendo parte del recorrido —
fue mi primera pieza de software con comunidad real — issues, pull
requests, personas usando algo que hice para pensar mejor mientras
escribía.

Para el catálogo, Typewriter acredita diseño visual aplicado con criterio
de sistema — consistencia entre piezas, formato nativo, mantenimiento
honesto — y una decisión que valoro tanto como cualquier feature — saber
cerrar — archivar sin borrar, retirarse sin mentir sobre el estado real de
un proyecto.
