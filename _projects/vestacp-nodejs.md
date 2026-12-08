---
layout: project
project_id: vestacp-nodejs
lang: es
locale: es
title: VestaCP Node.js
tagline: Automatización de aplicaciones Node.js sobre VestaCP.
summary: >-
  Herramienta Shell para ejecutar aplicaciones Node.js de forma automática
  sobre VestaCP en servidores Linux.
category: automation
priority: 60
permalink: /proyectos/vestacp-nodejs/
translation: /en/projects/vestacp-nodejs/
capabilities:
  - title: Ejecución automática
    description: Pone las aplicaciones Node.js a correr bajo VestaCP sin repetir pasos manuales por proyecto.
  - title: Integración con el panel
    description: Opera dentro de la estructura de usuarios, dominios y procesos que VestaCP ya administra.
  - title: Scripts Shell
    description: Los pasos de automatización están escritos en Shell y se pueden consultar y modificar en el repositorio.
architecture_text: >-
  VestaCP organiza el hosting en usuarios, dominios y servicios supervisados
  por el panel. La herramienta se apoya en esa estructura para que las
  aplicaciones Node.js se ejecuten dentro del flujo de hosting,
  usando scripts Shell para automatizar los pasos de ejecución.
published: true
---

Este proyecto resuelve una tarea concreta de hosting: ejecutar aplicaciones
Node.js en un servidor administrado con VestaCP.

La automatización está escrita en Shell y se integra con la estructura
del panel. Los pasos para poner una aplicación a correr quedan en scripts,
en lugar de repetirlos a mano para cada despliegue.

Es una herramienta ligada a ese entorno. Para trabajar sobre ella conviene
empezar por los scripts y la configuración de VestaCP que usan: ahí se ve
qué se ejecuta y qué habría que adaptar al servidor de destino.
