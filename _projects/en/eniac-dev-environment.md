---
layout: project
project_id: eniac-dev-environment
lang: en
locale: en
title: ENIAC Development Environment
tagline: Rebuild the workspace without rebuilding your life.
summary: >-
  A reproducible Ubuntu LTS image for Coder workspaces: a shared toolchain
  for Node.js, TypeScript, and Go, a non-root user, and a persistent home —
  with AI tooling managed outside the immutable layer.
category: platform-infra
priority: 90
permalink: /en/projects/eniac-dev-environment/
translation: /proyectos/eniac-dev-environment/
capabilities:
  - title: Reproducible base
    description: Ubuntu LTS as the base system with a common toolchain for Node.js, TypeScript, and Go, fast to recreate.
  - title: Controlled persistence
    description: A non-root development user and a persistent home under Coder — repositories, configuration, and caches survive a rebuild.
  - title: Terminal tooling
    description: Zsh, GNU Screen, zoxide, fzf, Neovim, and ripgrep included, with screen aimed at persistent remote sessions over SSH.
architecture_text: >-
  The local terminal connects over SSH to the Coder workspace. Inside the
  workspace two worlds coexist: the immutable Docker image with the system
  and the toolchain, and the persistent home holding repositories, user
  configuration, caches, and AI tools managed outside the base layer.
  Recreating the workspace never touches the home: the README's stated goal
  is rebuild the workspace without rebuilding your life.
published: true
---

ENIAC is my answer to a problem I went through several times: the day a
development machine breaks —or I simply change it— rebuilding the
environment costs more than the hardware.

The core idea is to separate what must be identical from what must
survive. The identical part —Ubuntu LTS, Node.js, TypeScript, Go, Neovim,
Zsh, git, fzf, zoxide— lives in a reproducible Docker image that rebuilds
the same on any machine. The surviving part —repositories, configuration,
caches, history— lives in a persistent home that Coder mounts into every
workspace. The development user is not root: the image stays a disposable
layer and the work stays a durable layer.

Details that look minor and are not: GNU Screen is included primarily to
sustain persistent remote sessions when connecting to Coder over SSH,
because a dropped connection should not drop the work; fd is exposed as
/usr/local/bin/fd because Ubuntu installs it as fdfind and tools expect the
conventional name. That kind of adjustment is the difference between a
reproducible environment and one that merely feels reproducible.

One deliberate decision: AI tooling —Codex, OpenCode, Ponytail, CodeGraph,
OpenSpec— is managed separately from the base image, in the persistent
home. AI tools change fast; the system base should not recompile every time
one of them updates. Keeping the image minimal and stable turns a rebuild
into a minutes-long operation, not an architectural decision.

I work this way every day: my local terminal is increasingly a thin client
and the real workspace lives remotely. ENIAC is the piece that makes that an
advantage —I can destroy and recreate the environment without fear— instead
of a single point of failure. It is personal infrastructure treated with
the same criteria as production infrastructure: clear layers, separated
state, cheap rebuilds.
