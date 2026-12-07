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
    description: Modo no interactivo para scripts y pipes — resuelve slash commands, espera la respuesta y imprime solo el resultado final en stdout.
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

Sparkle CLI nació de una fricción concreta: usar modelos locales durante el
trabajo en la terminal obligaba a cambiar de contexto —abrir un navegador,
perder el historial del shell, copiar y pegar de vuelta— justo en el
momento en que uno está razonando sobre un comando.

La premisa del proyecto es mínima: asistencia de IA sin salir de la shell.
Es una TUI escrita en Go con Bubble Tea que habla con Ollama por HTTP
nativo, mantiene la sesión en memoria y soporta comandos slash para
operar sin dejar el teclado. La pieza que más uso es la integración con
Zsh: cuando el modelo propone un comando, sparkle-cli lo devuelve al flujo
del shell para editarlo o ejecutarlo ahí mismo.

Además del modo interactivo existe un modo directo pensado para scripts y
pipes: espera la respuesta completa del modelo, descarta el razonamiento
visible y escribe solo el resultado final en stdout. Con -m normal y -m
reasoning se elige si se quiere la respuesta directa o el modo de
razonamiento. Ese doble modo —interactivo para personas, directo para
máquinas— es lo que convierte un experimento de TUI en una herramienta
componible con el resto de Unix.

Una honestidad que quiero mantener visible: el README lo declara como un
proyecto personal hecho 100% con asistencia de IA, construido para divertirse
y para servir al flujo diario. Me interesa esa transparencia —describe
exactamente cómo se hizo y no le quita valor a las decisiones de diseño: la
arquitectura de sesión, el protocolo elegido y el modo directo son
ingeniería deliberada.

El resto es disciplina de herramienta real: configuración XDG con ejemplo
listo para copiar, documentación de usuario completa en USER_DOCS/ —diez
documentos que cubren desde la instalación hasta el flujo de búsqueda—,
licencia MIT y un sitio de documentación propio. Los modelos corren local
con Ollama: nada de la sesión sale de la máquina salvo que el servidor se
configure remoto, y eso es una decisión del usuario, no del tool.
