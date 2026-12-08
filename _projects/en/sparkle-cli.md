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
    description: A non-interactive mode for scripts and pipes. Resolves slash commands, waits for the response, and writes only the final answer to stdout.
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

Sparkle CLI brings together two familiar parts of my setup: Zsh and
Ollama. It is a TUI written in Go with Bubble Tea for talking to a model
from the terminal. The session stays in memory and the connection to
Ollama uses HTTP, whether it runs on the same machine or a remote server.

The Zsh integration sends the generated command back to the editing line.
You can review it, change it, and run it there. That is useful when a
conversation ends with a command you want to keep working on in the shell.

There is also a direct mode for scripts and pipes. It waits for the full
response and writes the final answer to stdout, without the visible
reasoning. You can use it without opening an interactive conversation
each time.

I built it with AI assistance as a personal experiment. Configuration
follows XDG paths, and `USER_DOCS/` contains the installation, command,
and search guides. If you want to try it, start there.
