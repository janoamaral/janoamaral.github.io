---
layout: project
project_id: vestacp-nodejs
lang: en
locale: en
title: VestaCP Node.js
tagline: Node.js in production, without ceremony.
summary: >-
  A Shell tool that runs Node.js applications automatically under VestaCP —
  the class of Linux hosting infrastructure I administered daily at Lógico.
category: automation
priority: 60
permalink: /en/projects/vestacp-nodejs/
translation: /proyectos/vestacp-nodejs/
capabilities:
  - title: Automatic execution
    description: Gets Node.js applications running under VestaCP without repeating manual steps per project.
  - title: Panel integration
    description: Works within the users, domains, and processes structure that VestaCP already administers.
  - title: Dependency-free Shell
    description: Written in plain Shell — less ceremony, smaller failure surface, line-by-line auditable.
architecture_text: >-
  VestaCP organizes hosting into users, domains, and services supervised by
  the panel. The tool leans on that structure so Node.js applications run as
  part of the normal hosting flow — same server, same users, same rules —
  using Shell for every step. The goal is to let a hosting environment built
  for the classic PHP stack coexist with Node.js processes without major
  surgery.
published: true
---

VestaCP Node.js was born from a concrete friction of the Lógico years: I
administered the hosting infrastructure of the systems I built — servers,
panels, deployments — and clients started asking for Node.js applications on
a platform designed for a different stack.

The options at the time were migrating the whole platform or improvising per
project. Neither worked for me — migration was disproportionate to the
value, and every manual hack was a step I would forget at the next deploy
and that would break at the next restart. The answer was automating the
repeated step: a Shell tool that integrates Node.js apps into the panel's
flow, so running them stops being an exception and becomes part of normal
operation.

Plain Shell was a deliberate decision. On hosting infrastructure, every
extra dependency is one more thing that can fail on someone else's server; a
script can be read end to end, audited line by line, and fixed with the
tools already on the box. The same philosophy I used for infrastructure —
explicit over elegant, direct over abstract.

About the stars and forks — this repository still receives them years later —
I think it's because it solves a real problem for people inheriting the same
situation — a classic panel, a modern app, zero budget for re-architecture.
It is the kind of tool you find exactly when you need it.

I present it as what it is — a tool of an era, written for the hosting stack I
administered then. It is not a statement about modern infrastructure, nor a
promise of compatibility with current VestaCP versions. It is evidence of
something I care more about proving: when real operations call, I can write
the tooling that makes existing infrastructure work — without reinventing
it, without migrating it, without asking for a budget to replace it.
