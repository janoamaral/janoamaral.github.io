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
    description: El primer módulo funcional — calcula los discos por lado para armar un peso objetivo, con pruebas unitarias.
  - title: E2E con Playwright
    description: Suite de pruebas end-to-end con bypass de autenticación habilitado solo en el entorno de pruebas.
architecture_text: >-
  La aplicación es una fundación Next.js 16 con TypeScript — la autenticación
  viaja por un SDK de Auth0 con boundary de proxy y rutas propias de login y
  logout, la persistencia es Neon Postgres a través de Prisma 7 con fallback
  de variables de conexión, y el primer slice funcional — la calculadora de
  cargas — está cubierto por pruebas unitarias mientras Playwright asegura
  los flujos completos en E2E.
published: true
---

GymBro es el proyecto donde aplico disciplina de producto a un problema
propio — registrar entrenamientos de fuerza sin pelear con la app en medio
de una serie.

El diseño está inspirado en la metodología 5/3/1 de Jim Wendler, que es la
que sigo — y quiero ser honesto sobre el estado real — la implementación
actual es la fundación y el primer módulo funcional, no el programa
completo. El README lo dice sin adornos — base Next.js 16 + TypeScript,
entorno Neon Postgres con Prisma 7, SDK de Auth0 cableado, y como primer
slice una calculadora de carga de barbell — qué discos poner por lado para
llegar al peso objetivo — cubierta por pruebas unitarias. Lo que existe
está probado; lo que falta está diseñado, no prometido.

Esa forma de construir es deliberada y es la misma que aplico en el trabajo
— primero el esqueleto que sostiene todo — autenticación, persistencia,
tests — y encima un módulo completo de punta a punta antes de fingir que
hay un producto. Una calculadora de discos suena trivial hasta que la usás
entre series con las manos ocupadas — es el tipo de detalle que solo se
descubre usando la propia app en el escenario real.

Mobile-first también es un requisito del problema, no una moda — la app se
usa de pie, con una mano, con poca luz, entre series. Todo lo que hace la
fundación — proxy de autenticación, fallbacks de variables de base de datos,
E2E con bypass solo en pruebas — existe para que los módulos que vienen
hereden infraestructura seria en lugar de deuda.

Lo presento como lo que es — un proyecto activo y personal, en construcción
honesta. Para el catálogo acredita producto end-to-end moderno — TypeScript,
React server components, Postgres, autenticación, testing en tres niveles —
aplicado a un caso de uso que conozco desde adentro.
