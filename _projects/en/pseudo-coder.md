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
    description: Visual-mode selections (v, V, and Ctrl-v) processed asynchronously, with a floating spinner near the cursor while the backend responds.
  - title: Modular backends
    description: Ollama as the local backend, Copilot CLI via gh, and any OpenCode-compatible endpoint; chosen through configuration.
  - title: Atomic edits
    description: The prompt requests code without Markdown formatting and the replacement is grouped with undojoin so it can be reverted with a single undo.
architecture_text: >-
  pseudo-coder.nvim lives inside Neovim as a Lua plugin. The visual-mode
  selection is captured as pseudocode; the plugin builds a prompt that
  requests code without Markdown fences and sends it to the configured
  backend: local Ollama, Copilot CLI through gh copilot suggest, or an
  OpenCode-compatible endpoint. The response lands as an atomic buffer edit
  with undojoin, while a floating spinner reports status without blocking
  the editor. The whole flow is :PseudoCoderTranslate over the selection.
published: true
---

Pseudo Coder has a narrow focus: write pseudocode in Neovim, select it,
and ask a model to turn it into code. All in the same buffer.

Select the text in visual mode and run `:PseudoCoderTranslate`. The
plugin builds the prompt and makes an asynchronous request. While it
waits, a spinner appears near the cursor and the editor stays responsive.

The prompt asks for code without Markdown fences or surrounding
explanations, because the response will replace the selection. The change
is grouped with `undojoin`: if the result doesn't work, you can undo it
and adjust the pseudocode before trying again.

The plugin is written in Lua, and you choose the backend through
configuration. Ollama is the option for local models; there are also
integrations with Copilot CLI and OpenCode-compatible endpoints.
The command inside the editor stays the same.
