---
layout: project
project_id: xresources-themes
lang: en
locale: en
title: Xresources Themes
tagline: Reusable color systems for Unix terminals.
summary: >-
  A big collection of Xresources themes for rxvt, urxvt, and xterm —
  ready-to-reuse terminal configuration, maintained since 2017 and published
  under GPL-3.0.
category: visual-themes
priority: 50
permalink: /en/projects/xresources-themes/
translation: /proyectos/xresources-themes/
capabilities:
  - title: Extensive collection
    description: A broad catalog of color schemes ready to apply to your terminal configuration.
  - title: Classic terminals
    description: Built for rxvt, urxvt, and xterm — the X ecosystem terminals that remain a Unix standard.
  - title: Direct reuse
    description: Every theme is a resource file loaded with xrdb — no dependencies, no build steps.
architecture_text: >-
  The mechanism is the classic X one — a resource file declares the palette,
  xrdb loads it into the X server, and every new terminal inherits those
  values without touching its own configuration. A single text file defines
  the terminal's complete color system — foreground, background, the sixteen
  ANSI colors, and cursor attributes.
published: true
---

Xresources Themes is the oldest project I still keep public, and that is
exactly why I like showing it — it is an honest record of how I worked
before "dotfiles" became a category with frameworks of its own.

The problem was simple and still is — every X terminal reads its palette
from the same server resource, and having thirty tested schemes ready to
load meant being able to change the workstation's mood in seconds. rxvt and
xterm have no theme manager and no marketplace — they have a text file and
a command. That sobriety is part of the design.

The collection grew because I used it — every theme was born from a real
session, a contrast I tested for weeks, a palette someone asked for. When
my own file became useful to others, it became a public repository under
GPL-3.0 — chosen deliberately so derivatives would have to be shared too.

It still receives stars years after its last commit, and that says
something I value — well-made Unix tools age differently. A 2017 resource
file loads today exactly the way it did then — no deprecations, no
migrations, no breaking changes. There is a design lesson in there that I
apply to everything else I build — simple surfaces outlast.

For this catalog, the project proves two concrete things — that I understand
the X/Unix ecosystem at its most fundamental layer, the server resources,
and that I can keep something public for almost a decade — without
abandoning it, without letting it rot — even after the world moved on to
configuration frameworks I myself use elsewhere today.
