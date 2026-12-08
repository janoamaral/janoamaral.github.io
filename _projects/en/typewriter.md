---
layout: project
project_id: typewriter
lang: en
locale: en
title: Typewriter
tagline: A restrained visual environment, inspired by iA Writer.
summary: >-
  An iA Writer–inspired color scheme family for Vim, airline, lightline,
  tmux, and rxvt/xterm terminals. Archived today — kept public because it
  is still part of the journey.
category: visual-themes
priority: 30
permalink: /en/projects/typewriter/
translation: /proyectos/typewriter/
capabilities:
  - title: Editor to terminal
    description: The same visual language across Vim, vim-airline, vim-lightline, tmux, and urxvt/xterm — one theme for the whole environment.
  - title: Simple anatomy
    description: Pure configuration schemes in each tool's native format — no plugins to maintain, no build steps.
  - title: Repository family
    description: Variants for GTK, cmus, vifm, and Xresources under the organization's umbrella, linked as resources.
architecture_text: >-
  Each family variant is the same palette translated into its tool's native
  format — a colorscheme file for Vim, theme variables for tmux, resource
  values for the terminals. There is no build and no indirection — the
  color definition you see in the file is the one running on screen, and
  applying the theme is simply loading the right file.
published: true
---

Typewriter was born from a question about work aesthetics — what would
happen if the entire development environment had the typographic composure
of iA Writer — the editor that best understood that writing is thinking,
and that the software around that task should disappear.

The answer was a family — not a theme, but the same color system translated
into each piece's native format — Vim and its statuslines, tmux, the urxvt
and xterm terminals, and later the variants the community asked for — GTK
for desktop apps, cmus for music, vifm for files. A continuous visual
language from the first line of code to the last commit of the day.

Choosing each tool's native format was the central design decision — no
abstraction layer, no generator, no build. A Vim colorscheme can be read in
five minutes and modified in thirty seconds — that low friction is what
keeps a theme alive instead of turning it into a side project heavier than
the problem it solves.

The main repository is archived today — a verifiable GitHub fact, and I
show it without spin. I archived it when I stopped using that specific
tool composition, and I did not want to fake maintenance that no longer
existed. But I keep it public because it is still part of the journey — it
was my first piece of software with a real community — issues, pull
requests, people using something I built to think better while writing.

For this catalog, Typewriter proves visual design applied with a system
mindset — consistency across pieces, native formats, honest maintenance —
and a decision I value as much as any feature — knowing how to close —
archiving without deleting, stepping back without lying about a project's
real state.
