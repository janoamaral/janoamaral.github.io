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
    description: Selecciones en modo visual —v, V y Ctrl-v— procesadas de forma asíncrona, con un spinner flotante junto al cursor mientras el backend responde.
  - title: Backends modulares
    description: Ollama como backend local, Copilot CLI vía gh, y cualquier endpoint compatible con OpenCode; se elige por configuración.
  - title: Ediciones atómicas
    description: El prompt exige respuestas en código crudo y el reemplazo se aplica con undojoin, determinista y reversible con un solo undo.
architecture_text: >-
  pseudo-coder.nvim vive dentro de Neovim como plugin en Lua. La selección
  en modo visual se captura como pseudocódigo; el plugin arma un prompt que
  exige código crudo —sin fences de markdown— y lo envía al backend
  configurado: Ollama local, Copilot CLI con gh copilot suggest, o un
  endpoint compatible con OpenCode. La respuesta se aplica como edición
  atómica del buffer con undojoin, mientras un spinner flotante informa el
  estado sin bloquear el editor. El flujo completo es :PseudoCoderTranslate
  sobre la selección.
published: true
---

Pseudo Coder ataca una fricción que conozco bien: durante el diseño de una
función escribo pseudocódigo —la lógica ya está resuelta en mi cabeza— y el
paso a código real es mecánico pero interrumpe el razonamiento. Ese salto
de contexto es exactamente donde se pierde el hilo.

El plugin hace lo mínimo indispensable y lo hace bien: capturás la selección
de pseudocódigo en modo visual, ejecutás :PseudoCoderTranslate y la
selección se reemplaza por el código implementado. Dos decisiones de diseño
importan más que la traducción en sí.

La primera: no bloquear el editor. La petición al LLM es asíncrona y un
spinner flotante junto al cursor informa que el trabajo está en curso;
seguís editando mientras tanto. Un plugin que congela Neovim cada vez que
consulta un modelo no es una herramienta, es un obstáculo.

La segunda: la respuesta entra al buffer como edición atómica. El prompt
exige código crudo —sin fences de markdown ni explicaciones alrededor— y el
reemplazo usa undojoin, así que si la traducción no me convence, un solo
undo restaura el pseudocódigo original. Determinismo y reversibilidad:
condiciones mínimas para que un asistente de IA sea confiable en un editor.

Los backends son modulares por una razón práctica: el valor está en el
flujo, no en el proveedor. Con Ollama el modelo corre local en la propia
máquina; con Copilot CLI se usa gh copilot suggest; y cualquier endpoint
compatible con OpenCode sirve como tercera vía. Cambiar de backend es
configuración, no refactor.

Es un proyecto joven y lo presento como lo que es: la primera iteración de
una idea que uso en mi propio flujo. Sin licencia declarada todavía, con
desarrollo en la rama develop. Como experimento de local AI aplicado al
editor, me interesa más que funcione honestamente —selección clara, respuesta
cruda, undo inmediato— que prometer features que todavía no existen.
