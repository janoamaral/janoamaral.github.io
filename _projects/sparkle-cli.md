---
layout: project
project_id: sparkle-cli
lang: es
locale: es
title: Sparkle CLI
tagline: Asistencia de IA sin salir de la shell.
summary: >-
  Asistente de terminal en Go sobre Bubble Tea que habla con Ollama por HTTP
  nativo, mantiene una sesión en memoria y te devuelve el comando generado
  listo para ejecutar en Zsh.
category: cli-tui
priority: 80
permalink: /proyectos/sparkle-cli/
translation: /en/projects/sparkle-cli/
capabilities:
  - title: Puente Ollama
    description: Conversación con modelos locales vía HTTP nativo, con sesión en memoria y comandos slash.
  - title: Modo directo
    description: Modo no interactivo para scripts y pipes. Resuelve slash commands, espera la respuesta y escribe solo el resultado final en stdout.
  - title: Integración Zsh
    description: El comando generado se devuelve al flujo de Zsh con ZLE habilitado, sin salir de la terminal.
architecture_text: >-
  sparkle-cli es un binario en Go con interfaz Bubble Tea. La TUI mantiene
  una sesión en memoria y se comunica con un servidor Ollama local o
  remoto a través de HTTP nativo, sin SDK intermediarios. Los comandos
  slash resuelven operaciones dentro de la sesión; el modo direct ofrece
  una vía no interactiva que espera la respuesta completa, descarta el
  razonamiento visible y escribe solo el resultado final en stdout. El
  resultado interactivo puede devolverse a Zsh como comando listo para
  editar o ejecutar.
published: true
---

Sparkle CLI junta dos cosas que aparecen bastante en mi entorno: Zsh y
Ollama. Es una TUI escrita en Go con Bubble Tea para conversar con un
modelo desde la terminal. La sesión queda en memoria y la conexión con
Ollama se hace por HTTP, tanto si corre en la misma máquina como en un
servidor remoto.

La integración con Zsh permite devolver el comando generado a la línea de
edición. Ahí lo podés revisar, modificar y ejecutar. Es un detalle útil
cuando la consulta termina en un comando que querés seguir trabajando
desde la shell.

También tiene un modo directo para scripts y pipes. Espera la respuesta
completa y escribe el resultado final en stdout, sin el razonamiento
visible. Así podés usarlo sin abrir una conversación interactiva cada vez.

Lo construí con asistencia de IA, como experimento personal. La
configuración sigue las rutas XDG y en `USER_DOCS/` están las guías de
instalación, comandos y búsqueda. Si querés probarlo, ese es el lugar
para empezar.
