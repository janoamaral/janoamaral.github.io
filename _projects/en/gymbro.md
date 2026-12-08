---
layout: project
project_id: gymbro
lang: en
locale: en
title: GymBro
tagline: A training log designed for the gym floor.
summary: >-
  A mobile-first web app for logging workouts — a modern Next.js and
  TypeScript foundation, Neon Postgres persistence via Prisma, and a
  barbell plate calculator as its first fully tested module.
category: web-mobile-app
priority: 40
permalink: /en/projects/gymbro/
translation: /proyectos/gymbro/
capabilities:
  - title: Next.js + TypeScript base
    description: Mobile-first app foundations on Next.js 16 and TypeScript, ready to grow module by module.
  - title: Postgres persistence
    description: Neon Postgres environment wired with Prisma 7, with connection variable detection and a generated client.
  - title: Plate calculator
    description: The first functional module — computes plates per side to hit a target weight, covered by unit tests.
  - title: Playwright E2E
    description: End-to-end suite with an authentication bypass enabled only in the test environment.
architecture_text: >-
  The application is a Next.js 16 + TypeScript foundation — authentication
  travels through an Auth0 SDK with a proxy boundary and dedicated login and
  logout routes, persistence is Neon Postgres through Prisma 7 with
  connection variable fallbacks, and the first functional slice — the plate
  calculator — is covered by unit tests while Playwright secures the full
  flows end to end.
published: true
---

GymBro is the project where I apply product discipline to a problem of my
own — logging strength training without wrestling the app in the middle of
a set.

The design is inspired by Jim Wendler's 5/3/1 methodology, which is the one
I follow — and I want to be honest about the actual state — the current
implementation is the foundation and the first functional module, not the
full program. The README says it plainly — Next.js 16 + TypeScript base,
Neon Postgres environment with Prisma 7, Auth0 SDK wired up, and as the
first slice a barbell plate calculator — which plates to load per side to
hit a target weight — covered by unit tests. What exists is tested; what is
missing is designed, not promised.

That way of building is deliberate, and it is the same one I apply at work
— first the skeleton that holds everything — authentication, persistence,
tests — and on top of it one complete module, end to end, before pretending
there is a product. A plate calculator sounds trivial until you use it
between sets with your hands full — that is the kind of detail you only
discover by running your own app in the real scenario.

Mobile-first is a requirement of the problem, not a fashion — the app is
used standing, one-handed, in bad lighting, between sets. Everything the
foundation does — the auth proxy, the database variable fallbacks, the E2E
suite with a test-only bypass — exists so the modules that come next inherit
serious infrastructure instead of debt.

I present it as what it is — an active, personal project, under honest
construction. For this catalog it proves modern end-to-end product work —
TypeScript, React server components, Postgres, authentication, testing at
three levels — applied to a use case I know from the inside.
