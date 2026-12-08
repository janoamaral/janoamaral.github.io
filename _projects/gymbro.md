---
layout: project
project_id: gymbro
lang: es
locale: es
title: GymBro
tagline: Un registro de entrenamientos pensado para el piso del gimnasio.
summary: >-
  Aplicación web mobile-first para registrar entrenamientos, con base
  moderna en Next.js y TypeScript, persistencia Neon Postgres vía Prisma, y
  una calculadora de cargas de barbell como primer módulo probado.
category: web-mobile-app
priority: 40
permalink: /proyectos/gymbro/
translation: /en/projects/gymbro/
capabilities:
  - title: Base Next.js + TypeScript
    description: Fundaciones de una app mobile-first sobre Next.js 16 y TypeScript, listas para crecer por módulos.
  - title: Persistencia Postgres
    description: Entorno Neon Postgres cableado con Prisma 7, con detección de variables de conexión y cliente generado.
  - title: Calculadora de cargas
    description: Calcula los discos por lado para armar un peso objetivo. Incluye pruebas unitarias.
  - title: E2E con Playwright
    description: Suite de pruebas end-to-end con bypass de autenticación habilitado solo en el entorno de pruebas.
architecture_text: >-
  La aplicación usa Next.js 16 con TypeScript. La autenticación se integra
  mediante el SDK de Auth0, con un proxy y rutas de login y logout.
  Los datos se almacenan en Neon Postgres a través de Prisma 7.
  La calculadora de cargas tiene pruebas unitarias y Playwright cubre
  los flujos end-to-end.
published: true
---

¿Qué discos hay que poner de cada lado para llegar al peso de la próxima
serie? Esa es la cuenta que resuelve el primer módulo de GymBro, una
aplicación web orientada al registro de entrenamientos de fuerza.

El diseño toma como referencia el método 5/3/1 de Jim Wendler. La base
implementada incluye Next.js con TypeScript, autenticación con Auth0 y
persistencia en Neon Postgres mediante Prisma. Sobre esa estructura está
la calculadora de cargas.

El uso desde el teléfono marca el diseño de la interfaz. Consultar un
peso o cargar una serie tiene que resultar cómodo en una pantalla chica,
en medio del entrenamiento.

La calculadora tiene pruebas unitarias y los flujos de la aplicación se
prueban con Playwright. Para esas pruebas hay un bypass de autenticación
limitado al entorno de testing, de modo que la suite pueda recorrer la
aplicación sin depender de un login externo.
