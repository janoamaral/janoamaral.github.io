---
layout: project
project_id: sparkle-cli
lang: en
locale: en
title: Sparkle CLI
tagline: AI assistance without leaving the shell.
summary: >-
  A Go terminal assistant built on Bubble Tea that talks to Ollama over
  native HTTP, keeps a session in memory, and hands the generated command
  back to Zsh, ready to run.
category: cli-tui
priority: 80
permalink: /en/projects/sparkle-cli/
translation: /proyectos/sparkle-cli/
capabilities:
  - title: Ollama bridge
    description: Conversation with local models over native HTTP, with an in-memory session and slash commands.
  - title: Direct mode
    description: A non-interactive mode for scripts and pipes — resolves slash commands, waits for the response, and prints only the final answer to stdout.
  - title: Zsh integration
    description: The generated command is handed back into the Zsh flow with ZLE enabled, without leaving the terminal.
architecture_text: >-
  sparkle-cli is a Go binary with a Bubble Tea interface. The TUI keeps a
  session in memory and talks to a local or remote Ollama server through
  native HTTP, without intermediary SDKs. Slash commands resolve operations
  inside the session; direct mode provides a non-interactive path that waits
  for the full response, strips visible reasoning, and writes only the
  final answer to stdout. The interactive result can be handed back to Zsh
  as a command ready to edit or execute.
published: true
---

Sparkle CLI was born from a concrete friction: using local models while
working in the terminal forced a context switch —open a browser, lose the
shell history, copy and paste back— exactly at the moment you are reasoning
about a command.

The premise of the project is minimal: AI assistance without leaving the
shell. It is a TUI written in Go with Bubble Tea that talks to Ollama over
native HTTP, keeps the session in memory, and supports slash commands to
operate without leaving the keyboard. The piece I use the most is the Zsh
integration: when the model proposes a command, sparkle-cli hands it back
into the shell flow to edit or run right there.

Beyond the interactive mode there is a direct mode designed for scripts and
pipes: it waits for the model's full response, strips the visible
reasoning, and writes only the final answer to stdout. With -m normal and
-m reasoning you choose between the straight answer or the reasoning mode.
That dual mode —interactive for people, direct for machines— is what turns
a TUI experiment into a tool that composes with the rest of Unix.

One honesty I want to keep visible: the README declares it a personal
project made 100% with AI assistance, built to have fun and to serve my
daily flow. I care about that transparency —it describes exactly how it
was built— and it takes nothing away from the design decisions: the session
architecture, the chosen protocol, and the direct mode are deliberate
engineering.

The rest is real tool discipline: XDG configuration with a ready-to-copy
example, complete end-user documentation in USER_DOCS/ —ten documents
covering everything from installation to the search workflow—, an MIT
license, and its own documentation site. Models run locally with Ollama:
nothing in the session leaves the machine unless the server is configured
remote, and that is the user's decision, not the tool's.
