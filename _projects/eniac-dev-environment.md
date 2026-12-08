---
layout: project
project_id: eniac-dev-environment
lang: es
locale: es
title: ENIAC Development Environment
tagline: Reconstruir el workspace sin reconstruir la vida.
summary: >-
  Imagen reproducible de Ubuntu LTS para workspaces de Coder: toolchain
  compartida para Node.js, TypeScript y Go, usuario no-root y home
  persistente, con el tooling de IA administrado fuera de la capa inmutable.
category: platform-infra
priority: 90
permalink: /proyectos/eniac-dev-environment/
translation: /en/projects/eniac-dev-environment/
capabilities:
  - title: Base reproducible
    description: Ubuntu LTS como sistema base con toolchain común para Node.js, TypeScript y Go, reconstruible de forma rápida.
  - title: Persistencia controlada
    description: Usuario de desarrollo no-root y home persistente al usar Coder. Los repositorios, la configuración y los caches se conservan al recrear el workspace.
  - title: Herramientas de terminal
    description: Zsh, GNU Screen, zoxide, fzf, Neovim y ripgrep incluidos, con screen orientado a sesiones remotas persistentes vía SSH.
architecture_text: >-
  La terminal local se conecta por SSH al workspace de Coder. Dentro del
  workspace conviven dos mundos: la imagen Docker inmutable con el sistema y
  la toolchain, y el home persistente con repositorios, configuración de
  usuario, caches y herramientas de IA administradas fuera de la capa base.
  Recrear el workspace no toca el home: el objetivo del README es rebuild
  the workspace without rebuilding your life.
published: true
---

Hace un tiempo empecé a mover mi entorno de desarrollo a un servidor
remoto. Quería conectarme desde distintas máquinas y que los procesos
siguieran corriendo aunque apagara la notebook. Primero probé Coder en una
máquina virtual, fui ajustando la configuración y de ahí salió ENIAC.

La base es Ubuntu LTS dentro de una imagen Docker, con Node.js, TypeScript,
Go, Neovim, Zsh y las herramientas de terminal. Coder crea el workspace y
monta un home persistente donde quedan los repositorios, la configuración
y el historial. Eso permite recrear el contenedor sin volver a preparar
todo el entorno de trabajo.

Las herramientas de IA van por separado. Codex, OpenCode y compañía
cambian demasiado rápido como para meter cada actualización en la imagen
base. Se administran en el home, mientras el sistema y la toolchain
mantienen su propio ritmo de actualización.

Trabajar así también tiene sus vueltas: la latencia se siente al escribir,
el servidor tiene un costo mensual y hay que mantenerlo. En mi caso, poder
dejar procesos corriendo aunque se corte internet o la energía hace una
diferencia importante. Conté las pruebas, los costos y esas decisiones en
[el post sobre mi workstation]({% post_url blog/general/2026-09-11-my-workstation-is-becoming-a-dumb-terminal-and-thats-a-good-thing %}).
