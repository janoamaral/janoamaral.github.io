---
layout: project
project_id: eniac-dev-environment
lang: en
locale: en
title: ENIAC Development Environment
tagline: Rebuild the workspace without rebuilding your life.
summary: >-
  A reproducible Ubuntu LTS image for Coder workspaces: a shared toolchain
  for Node.js, TypeScript, and Go, a non-root user, and a persistent home,
  with AI tooling managed outside the immutable layer.
category: platform-infra
priority: 90
permalink: /en/projects/eniac-dev-environment/
translation: /proyectos/eniac-dev-environment/
capabilities:
  - title: Reproducible base
    description: Ubuntu LTS as the base system with a common toolchain for Node.js, TypeScript, and Go, fast to recreate.
  - title: Controlled persistence
    description: A non-root development user and a persistent home under Coder. Repositories, configuration, and caches are retained when recreating the workspace.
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

A while ago I started moving my development environment to a remote
server. I wanted to connect from different machines and keep processes
running after shutting down my laptop. I first tried Coder in a virtual
machine, adjusted the configuration as I went, and ENIAC grew out of that.

The base is Ubuntu LTS inside a Docker image, with Node.js, TypeScript,
Go, Neovim, Zsh, and terminal tools. Coder creates the workspace and mounts
a persistent home for repositories, configuration, and history. That lets
you recreate the container without setting up your working environment
all over again.

AI tools are handled separately. Codex, OpenCode, and the rest change too
quickly to put every update into the base image. They are managed in the
home directory, while the system and toolchain follow their own update
schedule.

Working this way has its complications: you can feel the latency when
typing, the server has a monthly cost, and it needs maintenance. For me,
keeping processes running through an internet or power outage makes a
big difference. I wrote about the experiments, costs, and decisions in
[the post about my workstation]({% post_url blog/general/2026-09-11-my-workstation-is-becoming-a-dumb-terminal-and-thats-a-good-thing-en %}).
