---
layout: project
project_id: xresources-themes
lang: es
locale: es
title: Xresources Themes
tagline: Sistemas de color reutilizables para terminales Unix.
summary: >-
  Colección de temas Xresources para rxvt, urxvt y xterm.
  Archivos de configuración de terminal para reutilizar y modificar,
  publicados bajo GPL-3.0.
category: visual-themes
priority: 50
permalink: /proyectos/xresources-themes/
translation: /en/projects/xresources-themes/
capabilities:
  - title: Colección extensa
    description: Un catálogo amplio de esquemas de color listos para aplicar sobre la configuración de terminal.
  - title: Terminales clásicas
    description: Configuraciones para rxvt, urxvt y xterm dentro del ecosistema X.
  - title: Reutilización directa
    description: Cada tema es un archivo de recursos que se carga con xrdb y funciona sin dependencias ni pasos de build.
architecture_text: >-
  Un archivo de recursos declara la paleta y xrdb lo carga en el servidor X.
  Las terminales que consultan esos recursos usan los valores de foreground,
  background, colores ANSI y cursor definidos en el archivo.
published: true
---

Durante años usé escritorios sobre X11, pasando por i3, dwm y bspwm.
Personalizar la terminal era parte de preparar ese entorno. Xresources
Themes reúne esquemas de color para rxvt, urxvt y xterm en archivos de
configuración que podés reutilizar.

El mecanismo es el de Xresources: el archivo declara los colores y `xrdb`
carga los recursos en el servidor X. Las terminales que los consultan
toman esos valores. Para cambiar una paleta trabajás sobre texto:
foreground, background y colores ANSI.

Podés usar un tema como viene o tomarlo como base y ajustar los valores.
La colección está publicada bajo GPL-3.0, con los archivos disponibles en
el repositorio.
