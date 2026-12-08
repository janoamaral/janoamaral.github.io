---
layout: project
project_id: xresources-themes
lang: es
locale: es
title: Xresources Themes
tagline: Sistemas de color reutilizables para terminales Unix.
summary: >-
  Una colección grande de temas Xresources para rxvt, urxvt y xterm —
  configuración de terminal lista para reutilizar, mantenida desde 2017 y
  publicada bajo GPL-3.0.
category: visual-themes
priority: 50
permalink: /proyectos/xresources-themes/
translation: /en/projects/xresources-themes/
capabilities:
  - title: Colección extensa
    description: Un catálogo amplio de esquemas de color listos para aplicar sobre la configuración de terminal.
  - title: Terminales clásicas
    description: Pensada para rxvt, urxvt y xterm — las terminales del ecosistema X que siguen siendo estándar en Unix.
  - title: Reutilización directa
    description: Cada tema es un archivo de recursos que se carga con xrdb y funciona sin dependencias ni pasos de build.
architecture_text: >-
  El mecanismo es el clásico de X — un archivo de recursos declara la paleta,
  xrdb lo carga en el X server y cada terminal nueva hereda esos valores sin
  tocar su propia configuración. Un solo archivo de texto define el sistema
  de color completo de la terminal — foreground, background, los dieciséis
  colores ANSI y los atributos de cursor.
published: true
---

Xresources Themes es el proyecto más antiguo que sigo manteniendo público, y
por eso me gusta mostrarlo — es un registro honesto de cómo trabajaba antes
de que "dotfiles" fuera una categoría con frameworks propios.

El problema era simple y sigue siéndolo — cada terminal X lee su paleta del
mismo recurso del servidor, y tener treinta esquemas probados listos para
cargar significaba poder cambiar el humor de la estación de trabajo en
segundos. rxvt y xterm no tienen gestor de temas ni marketplace — tienen un
archivo de texto y un comando. Esa sobriedad es parte del diseño.

La colección creció porque yo la usaba — cada tema nació de una sesión
real, un contraste que probé durante semanas, una paleta que alguien
pidió. Cuando el archivo propio se volvió útil para otros, pasó a ser un
repositorio público con licencia GPL-3.0 — elegida deliberadamente para que
los derivados también se compartieran.

Sigue recibiendo estrellas años después de su último commit, y eso dice
algo que valoro — las herramientas Unix bien hechas envejecen distinto. Un
archivo de recursos de 2017 se carga hoy exactamente igual que entonces —
sin deprecaciones, sin migraciones, sin breaking changes. Hay una lección de
diseño ahí que aplico a todo lo demás que construyo — la superficie simple
dura más.

Para el catálogo, este proyecto acredita dos cosas concretas — que entiendo
el ecosistema X/Unix en su capa más fundamental, la de los recursos del
servidor, y que sé mantener algo público durante casi una década — sin
abandonarlo, sin dejar que se pudra — aun cuando el mundo se movió a
frameworks de configuración que yo mismo uso hoy en otros proyectos.
