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
    description: Usuario de desarrollo no-root y home persistente al usar Coder — repositorios, configuración y caches sobreviven al rebuild.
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

ENIAC es mi respuesta a un problema que atravesé varias veces: el día que
una máquina de desarrollo se rompe —o simplemente la cambio— reconstruir
el entorno cuesta más que el hardware.

La idea central es separar lo que debe ser idéntico de lo que debe
sobrevivir. Lo idéntico —Ubuntu LTS, Node.js, TypeScript, Go, Neovim, Zsh,
git, fzf, zoxide— vive en una imagen Docker reproducible que se reconstruye
igual en cualquier máquina. Lo que debe sobrevivir —repositorios,
configuración, caches, historial— vive en un home persistente que Coder
monta en cada workspace. El usuario de desarrollo no es root: la imagen
queda siendo una capa desechable y el trabajo una capa durable.

Detalles que parecen menores y no lo son: GNU Screen está incluido
principalmente para sostener sesiones remotas persistentes al conectarse a
Coder por SSH, porque una conexión que se corta no debería cortar el
trabajo; fd se expone como /usr/local/bin/fd porque Ubuntu lo instala como
fdfind y las herramientas esperan el nombre convencional. Esa clase de
ajustes es la diferencia entre un entorno reproducible y un entorno que se
siente reproducible.

Una decisión deliberada: el tooling de IA —Codex, OpenCode, Ponytail,
CodeGraph, OpenSpec— se administra separado de la imagen base, en el home
persistente. Las herramientas de IA cambian rápido; la base del sistema no
debería recompilarse cada vez que una de ellas actualiza. Mantener la
imagen mínima y estable hace que rebuild sea una operación de minutos, no
una decisión arquitectónica.

Trabajo así todos los días: la terminal local es cada vez más un cliente
liviano y el workspace real vive remoto. ENIAC es la pieza que hace que eso
sea una ventaja —puedo destruir y recrear el entorno sin miedo— en lugar de
un punto único de fallo. Es infraestructura personal tratada con el mismo
criterio que la infraestructura de producción: capas claras, estado
separado, reconstrucción barata.
