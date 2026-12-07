---
layout: project
project_id: pseudo-coder
lang: en
locale: en
title: Pseudo Coder
tagline: Pseudocode to real code, inside Neovim.
summary: >-
  A Neovim plugin that translates visual-mode pseudocode selections into
  implemented code via local LLMs, without blocking the editor and with
  atomic buffer edits.
category: developer-tooling
priority: 70
permalink: /en/projects/pseudo-coder/
translation: /proyectos/pseudo-coder/
capabilities:
  - title: Non-blocking visual capture
    description: Visual-mode selections —v, V, and Ctrl-v— processed asynchronously, with a floating spinner near the cursor while the backend responds.
  - title: Modular backends
    description: Ollama as the local backend, Copilot CLI via gh, and any OpenCode-compatible endpoint; chosen through configuration.
  - title: Atomic edits
    description: The prompt enforces raw-code responses and the replacement is applied with undojoin — deterministic and reversible with a single undo.
architecture_text: >-
  pseudo-coder.nvim lives inside Neovim as a Lua plugin. The visual-mode
  selection is captured as pseudocode; the plugin builds a prompt that
  demands raw code —no markdown fences— and sends it to the configured
  backend: local Ollama, Copilot CLI through gh copilot suggest, or an
  OpenCode-compatible endpoint. The response lands as an atomic buffer edit
  with undojoin, while a floating spinner reports status without blocking
  the editor. The whole flow is :PseudoCoderTranslate over the selection.
published: true
---

Pseudo Coder attacks a friction I know well: while designing a function I
write pseudocode —the logic is already solved in my head— and the step to
real code is mechanical, yet it breaks the reasoning. That context switch
is exactly where the thread gets lost.

The plugin does the minimum indispensable and does it well: you capture the
pseudocode selection in visual mode, run :PseudoCoderTranslate, and the
selection is replaced by the implemented code. Two design decisions matter
more than the translation itself.

The first: never block the editor. The LLM request is asynchronous and a
floating spinner near the cursor reports that work is in progress; you keep
editing in the meantime. A plugin that freezes Neovim every time it queries
a model is not a tool, it's an obstacle.

The second: the response enters the buffer as an atomic edit. The prompt
enforces raw code —no markdown fences, no explanations around it— and the
replacement uses undojoin, so if the translation doesn't convince me, a
single undo restores the original pseudocode. Determinism and
reversibility: the minimum conditions for an AI assistant to be trustworthy
inside an editor.

The backends are modular for a practical reason: the value lives in the
flow, not in the provider. With Ollama the model runs locally on your own
machine; with Copilot CLI it uses gh copilot suggest; and any
OpenCode-compatible endpoint works as the third path. Switching backends is
configuration, not refactoring.

It is a young project and I present it as what it is: the first iteration of
an idea I use in my own flow. No license declared yet, development on the
develop branch. As a local AI experiment applied to the editor, I care more
about it working honestly —clear selection, raw response, immediate undo—
than about promising features that don't exist yet.
