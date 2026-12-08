---
layout: project
project_id: pseudo-coder
lang: es
locale: es
title: Pseudo Coder
tagline: Pseudocódigo a código real, dentro de Neovim.
summary: >-
  Plugin de Neovim que traduce selecciones de pseudocódigo a código
  implementado mediante LLM locales, sin bloquear el editor y con ediciones
  atómicas sobre el buffer.
category: developer-tooling
priority: 70
permalink: /proyectos/pseudo-coder/
translation: /en/projects/pseudo-coder/
capabilities:
  - title: Captura visual no bloqueante
    description: Selecciones en modo visual (v, V y Ctrl-v) procesadas de forma asíncrona, con un spinner flotante junto al cursor mientras el backend responde.
  - title: Backends modulares
    description: Ollama como backend local, Copilot CLI vía gh, y cualquier endpoint compatible con OpenCode; se elige por configuración.
  - title: Ediciones atómicas
    description: El prompt pide código sin formato Markdown y el reemplazo se agrupa con undojoin para poder deshacerlo con un solo undo.
architecture_text: >-
  pseudo-coder.nvim vive dentro de Neovim como plugin en Lua. La selección
  en modo visual se captura como pseudocódigo; el plugin arma un prompt que
  pide código sin bloques de Markdown y lo envía al backend
  configurado: Ollama local, Copilot CLI con gh copilot suggest, o un
  endpoint compatible con OpenCode. La respuesta se aplica como edición
  atómica del buffer con undojoin, mientras un spinner flotante informa el
  estado sin bloquear el editor. El flujo completo es :PseudoCoderTranslate
  sobre la selección.
published: true
---

La idea de Pseudo Coder es bastante puntual: escribir pseudocódigo en
Neovim, seleccionarlo y pedirle a un modelo que lo convierta en código.
Todo desde el mismo buffer.

Para usarlo seleccionás el texto en modo visual y ejecutás
`:PseudoCoderTranslate`. El plugin arma el prompt y hace la consulta de
forma asíncrona. Mientras espera, muestra un spinner junto al cursor y
el editor sigue respondiendo.

El prompt pide código sin bloques de Markdown ni explicaciones alrededor,
porque la respuesta va a reemplazar la selección. El cambio se agrupa con
`undojoin`: si el resultado no sirve, podés volver atrás con un undo y
ajustar el pseudocódigo antes de intentarlo otra vez.

Está escrito en Lua y permite elegir el backend por configuración.
Ollama es la opción para usar modelos locales; también hay integraciones
con Copilot CLI y endpoints compatibles con OpenCode. El comando dentro
del editor sigue siendo el mismo.
