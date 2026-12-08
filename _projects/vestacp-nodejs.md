---
layout: project
project_id: vestacp-nodejs
lang: es
locale: es
title: VestaCP Node.js
tagline: Node.js en producción, sin ceremonias.
summary: >-
  Herramienta Shell para ejecutar aplicaciones Node.js de forma automática
  sobre VestaCP, la clase de infraestructura de hosting Linux que administraba
  día a día con Lógico.
category: automation
priority: 60
permalink: /proyectos/vestacp-nodejs/
translation: /en/projects/vestacp-nodejs/
capabilities:
  - title: Ejecución automática
    description: Pone las aplicaciones Node.js a correr bajo VestaCP sin repetir pasos manuales por proyecto.
  - title: Integración con el panel
    description: Opera dentro de la estructura de usuarios, dominios y procesos que VestaCP ya administra.
  - title: Shell sin dependencias
    description: Escrita en Shell puro — menos ceremonia, menor superficie de fallo, audit línea por línea.
architecture_text: >-
  VestaCP organiza el hosting en usuarios, dominios y servicios supervisados
  por el panel. La herramienta se apoya en esa estructura para que las
  aplicaciones Node.js se ejecuten como parte del flujo normal de hosting —
  mismo servidor, mismos usuarios, mismas reglas — usando Shell para cada
  paso. El objetivo es que un entorno de hosting pensado para PHP clásico
  conviva con procesos Node.js sin cirugía mayor.
published: true
---

VestaCP Node.js nació de una fricción concreta de la época de Lógico: yo
administraba la infraestructura de hosting de los sistemas que construía —
servidores VPS, paneles, despliegues — y los clientes empezaban a pedir
aplicaciones Node.js sobre una plataforma pensada para otro stack.

Las opciones de ese momento eran migrar la plataforma entera o hacer
chapuzas por proyecto. Ninguna me servía — la migración era desproporcionada
para el valor que daba, y cada chapuza manual era un paso que olvidaría en el
próximo despliegue y rompería en el próximo reinicio. La respuesta fue
automatizar el paso repetido: una herramienta Shell que integra las apps
Node.js al flujo del panel, para que ejecutarlas deje de ser una excepción y
pase a ser parte de la operación normal.

Shell puro fue una decisión deliberada. En infraestructura de hosting, cada
dependencia extra es una cosa más que puede fallar en un servidor ajeno; un
script se lee completo, se audita línea por línea y se arregla con las
herramientas que ya están en el servidor. La misma filosofía con la que
administraba la infraestructura — explícito sobre elegante, directo sobre
abstracto.

Sobre las estrellas y los forks — este repositorio los sigue recibiendo años
después — creo que se explican porque resuelve un problema real para gente
que hereda la misma situación — un panel clásico, una app moderna, cero
presupuesto para re-arquitectura. Es la clase de herramienta que uno
encuentra justo cuando la necesita.

Lo presento como lo que es — una herramienta de una era, escrita para el
stack de hosting que administraba entonces. No es una recomendación sobre
infraestructura moderna ni una promesa de compatibilidad vigente con
versiones actuales de VestaCP. Es evidencia de algo que me importa más
acreditar: cuando la operación real manda, puedo escribir el tooling que
hace que la infraestructura existente funcione — sin reinventarla, sin
mudarla, sin pedir presupuesto para reemplazarla.
