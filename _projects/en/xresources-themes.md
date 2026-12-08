---
layout: project
project_id: xresources-themes
lang: en
locale: en
title: Xresources Themes
tagline: Reusable color systems for Unix terminals.
summary: >-
  A collection of Xresources themes for rxvt, urxvt, and xterm.
  Terminal configuration files to reuse and modify, published under GPL-3.0.
category: visual-themes
priority: 50
permalink: /en/projects/xresources-themes/
translation: /proyectos/xresources-themes/
capabilities:
  - title: Extensive collection
    description: A broad catalog of color schemes ready to apply to your terminal configuration.
  - title: Classic terminals
    description: Configurations for rxvt, urxvt, and xterm within the X ecosystem.
  - title: Direct reuse
    description: Each theme is a resource file loaded with xrdb, without a build step.
architecture_text: >-
  A resource file declares the palette and xrdb loads it into the X server.
  Terminals that query those resources use the foreground, background,
  ANSI color, and cursor values defined in the file.
published: true
---

I used X11 desktops for years, moving through i3, dwm, and bspwm.
Customizing the terminal was part of setting up that environment.
Xresources Themes collects color schemes for rxvt, urxvt, and xterm
in reusable configuration files.

It uses the Xresources mechanism: a file declares the colors and `xrdb`
loads the resources into the X server. Terminals that query those
resources use the values. Changing a palette means editing text:
foreground, background, and ANSI colors.

You can use a theme as it comes or take it as a starting point and
adjust the values. The collection is published under GPL-3.0, with
the files available in the repository.
