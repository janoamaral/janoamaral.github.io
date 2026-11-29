---
layout: page
lang: es
title: Experiencia — Alejandro Amaral
heading: Experiencia
eyebrow: Alejandro Amaral / Trayectoria
lead: "Más de 15 años llevando sistemas desde el rack hasta el bidder: arquitectura, entrega y liderazgo técnico bajo restricciones reales."
description: "15+ años de arquitectura, backend e infraestructura: Tech Lead en AdTech de baja latencia, responsable técnico municipal y fundador de una empresa de software a medida."
permalink: /experiencia/
translation: /en/experience/
article: true
---

<div class="experience-list">
  {% for experience in site.data.experience %}
    {% include experience-item.html experience=experience heading_level=2 detail=true %}
  {% endfor %}
</div>

<h2>Infraestructura y administración de sistemas</h2>

<p>Roles de administración de sistemas y redes ejercidos en paralelo con Lógico y la Municipalidad. Son la base de por qué sé qué hay debajo de cada abstracción.</p>

<div class="experience-list">
  {% for item in site.data.infrastructure %}
    {% include experience-item.html experience=item heading_level=3 %}
  {% endfor %}
</div>

<h2>Formación y capacitación</h2>

{% for item in site.data.education.education %}
  {% include education-item.html item=item %}
{% endfor %}

<p>¿Querés el detalle de alguno de estos proyectos? Contame qué estás construyendo y lo conversamos.</p>

<div class="hero-actions">
  <a class="button" href="/#contacto">Contactar</a>
  <a class="button button-secondary" href="https://www.linkedin.com/in/janoamaral/" rel="me noopener">LinkedIn</a>
</div>
