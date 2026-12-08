---
layout: page
lang: en
title: Experience | Alejandro Amaral
heading: Experience
eyebrow: Alejandro Amaral / Career
lead: "15+ years taking systems from the rack to the bidder: architecture, delivery, and technical leadership under real constraints."
description: "15+ years of architecture, backend, and infrastructure: Tech Lead in low-latency AdTech, municipal technical lead, and founder of a custom software company."
permalink: /en/experience/
translation: /experiencia/
article: true
---

<div class="experience-list">
  {% for experience in site.data.experience %}
    {% include experience-item.html experience=experience heading_level=2 detail=true %}
  {% endfor %}
</div>

<h2>Infrastructure and systems administration</h2>

<p>Systems and network administration roles held in parallel with Lógico and the Municipality. They are why I know what sits underneath every abstraction.</p>

<div class="experience-list">
  {% for item in site.data.infrastructure %}
    {% include experience-item.html experience=item heading_level=3 %}
  {% endfor %}
</div>

<h2>Education and training</h2>

{% for item in site.data.education.education %}
  {% include education-item.html item=item %}
{% endfor %}

<p>Want the detail on any of these projects? Tell me what you are building and we can talk it through.</p>

<div class="hero-actions">
  <a class="button" href="/en/#contact">Contact</a>
  <a class="button button-secondary" href="https://www.linkedin.com/in/janoamaral/" rel="me noopener">LinkedIn</a>
</div>
