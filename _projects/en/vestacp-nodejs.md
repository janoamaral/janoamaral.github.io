---
layout: project
project_id: vestacp-nodejs
lang: en
locale: en
title: VestaCP Node.js
tagline: Node.js application automation for VestaCP.
summary: >-
  A Shell tool that runs Node.js applications automatically under VestaCP
  on Linux servers.
category: automation
priority: 60
permalink: /en/projects/vestacp-nodejs/
translation: /proyectos/vestacp-nodejs/
capabilities:
  - title: Automatic execution
    description: Gets Node.js applications running under VestaCP without repeating manual steps per project.
  - title: Panel integration
    description: Works within the users, domains, and processes structure that VestaCP already administers.
  - title: Shell scripts
    description: The automation steps are written in Shell and can be read and modified in the repository.
architecture_text: >-
  VestaCP organizes hosting into users, domains, and services supervised by
  the panel. The tool leans on that structure so Node.js applications run as
  within the hosting workflow, using Shell scripts to automate
  the execution steps.
published: true
---

This project handles a specific hosting task: running Node.js applications
on a server managed with VestaCP.

The automation is written in Shell and integrates with the panel's
structure. The steps to get an application running live in scripts,
rather than being repeated by hand for every deployment.

The tool is tied to that environment. To work on it, start with the
scripts and the VestaCP configuration they use: those show what runs
and what would need adapting to the target server.
