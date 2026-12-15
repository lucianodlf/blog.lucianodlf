---
# Generado por ~/Projects/portfolio (scripts/build.py plantel-organigramas). No editar a mano.
title: "Plantel · Organigramas"
summary: "ABM de organigramas con Angular, CakePHP y MySQL, construido en unas 26 h con un workflow de desarrollo aumentado con agentes de IA, sobre un stack que no usaba o no conocía."
kind: propio
client: "Challenge técnico de un proceso de selección (marca ficticia)"
role: "Software Engineer: producto de punta a punta con agentes de IA"
period: "10/2026"
date: 2026-10-11
status: finalizado
featured: true
weight: 2
coverFit: contain
coverLabel: "Plantel"
stack: [Claude Code, MCP, Angular 22, Angular Material, CakePHP 5, PHP 8.4, MySQL 9.7, Docker Compose, Caddy]
links:
  repo: "https://gitlab.com/lucianodlf/plantel-organigramas"
  demo: "https://plantel-demo.lucianodlf.com.ar"
metrics: [{'value': '~26 h', 'label': 'de esfuerzo estimado en 4 días, con el proceso registrado de punta a punta'}, {'value': '121 tests', 'label': '98 de frontend y 23 de API, verdes al publicar'}]
---

## Contexto

Un challenge técnico de un proceso de selección: un ABM de organigramas para que personal de RRHH con poca experiencia en sistemas cargue empresas, empleados y a quién reporta cada uno, sobre un modelo de datos dado, con PHP (CakePHP), MySQL y Angular.

Angular y CakePHP no los había usado nunca y PHP hacía años que no lo tocaba. El desafío fue tanto el producto como demostrar un proceso de trabajo aumentado con IA, registrado de punta a punta.

## Qué hice

Construí el producto con Claude Code como par de trabajo y yo a cargo de las decisiones: qué construir, en qué orden y cuándo algo estaba terminado.

- **Prompt inicial como especificación:** objetivo, usuarios, alcance del MVP, modelo de datos, stack, herramientas y criterios de UX en un solo documento, con fuentes de pre-investigación hechas antes en otras plataformas.
- **Workflow propio (WP):** cada trabajo es un ítem con criterios de aceptación, plan, verificación con evidencia y cierre; las decisiones quedan con sus alternativas y el estado de la sesión se retoma sin reexplicar. 28 ítems en el challenge.
- **Investigar antes de implementar:** entorno de desarrollo (cuatro alternativas comparadas), dominio de organigramas y librerías de visualización, cada uno con veredicto antes de escribir código.
- **Herramientas elegidas por tecnología:** MCP de MySQL y de Angular CLI corriendo en los contenedores, MCP de documentación de la librería de diagramas, skills oficiales de Angular y la skill de diseño Impeccable.
- **UX curada:** tres alternativas interactivas de la pantalla principal, un track paralelo en Claude Design y auditorías antes de elegir la base.
- **Producto:** listado con búsqueda y paginación en servidor, árbol de empleados nominal y estructural, "Reporta a" que no permite ciclos, gráfico del organigrama e icicle por áreas, con confirmación y aviso en cada acción.
- **Versión publicable:** marca ficticia con design system propio, historial anonimizado y deploy en un VPS con un comando.

## Resultado

- MVP completo en unas 26 h de esfuerzo estimado en 4 días, contra 16 h estimadas al inicio, con cada sesión, decisión y hora trazables.
- 121 tests verdes entre frontend y API.
- El cliente elogió el trabajo y la capacidad técnica.

## Evidencia

- El repositorio incluye el prompt inicial, los ítems con su verificación, las investigaciones, los exports de las conversaciones y el informe de tiempo.
- Capturas de la demo sobre datos ficticios.
