---
layout: project
project_id: gymbro
lang: en
locale: en
title: GymBro
tagline: A training log designed for the gym floor.
summary: >-
  A mobile-first web app for logging workouts, with a Next.js and
  TypeScript foundation, Neon Postgres persistence via Prisma, and a
  barbell plate calculator with unit tests as its first module.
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
    description: Computes plates per side to reach a target weight. Includes unit tests.
  - title: Playwright E2E
    description: End-to-end suite with an authentication bypass enabled only in the test environment.
architecture_text: >-
  The application uses Next.js 16 with TypeScript. Authentication is
  integrated through the Auth0 SDK, with a proxy and login and logout
  routes. Data is stored in Neon Postgres through Prisma 7.
  The plate calculator has unit tests and Playwright covers
  end-to-end flows.
published: true
---

Which plates go on each side to reach the weight for the next set?
That is the calculation handled by GymBro's first module, part of a web
application for logging strength training.

The design takes Jim Wendler's 5/3/1 method as a reference. The implemented
foundation includes Next.js with TypeScript, Auth0 authentication, and
Neon Postgres persistence through Prisma. The plate calculator sits on
top of that structure.

Phone use shapes the interface. Checking a weight or logging a set needs
to be comfortable on a small screen, in the middle of a workout.

The calculator has unit tests, and application flows are tested with
Playwright. A test-environment-only authentication bypass lets the suite
exercise the application without depending on an external login.
