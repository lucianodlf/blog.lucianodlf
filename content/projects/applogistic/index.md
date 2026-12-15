---
# Generado por ~/Projects/portfolio (scripts/build.py applogistic). No editar a mano.
title: "AppLogistic"
summary: "Plataforma de logística para planificar rutas de recolección, con backoffice web y app mobile, para un cliente que planificaba en papel y Excel."
kind: cliente
client: "INGAR (CONICET-UTN)"
role: "Software Engineer"
period: "04/2026 – 07/2026"
date: 2026-04-01
status: finalizado
featured: true
weight: 1
coverLabel: "AppLogistic"
stack: [Python, FastAPI, SQLAlchemy, PostgreSQL, Redis, ARQ, MILP, Pyomo, HiGHS, Vue.js, TypeScript, Tailwind, shadcn-vue, Docker]
links:
metrics: [{'value': '51', 'label': 'issues resueltos en 9 fases'}, {'value': '2 de 3', 'label': 'meses: alcance entregado antes de lo planificado'}, {'value': "20' → 10'", 'label': 'escenario de 44 clientes: de no resolver a una solución válida'}]
---

## Contexto

El cliente planificaba las rutas de recolección en papel y Excel. El proyecto era una plataforma con backoffice web y app mobile, sobre un modelo de optimización MILP del equipo de matemática.

El alcance era un único documento de tareas; con el líder técnico decidimos usar este proyecto para aplicar un flujo completo de desarrollo asistido por IA.

## Qué hice

Trabajé todo el proyecto con un workflow propio, spec-driven y aumentado con IA: generé el backlog de issues a partir del documento de alcance y del código, y resolví 51 issues en 9 fases, cada uno con investigación, plan, implementación y validación. La IA escribió la mayor parte del código; yo decidía qué construir, revisaba y validaba funcional y visualmente.

- **Optimización:** propuse una heurística constructiva (cheapest insertion) como punto de partida del solver HiGHS y armé un benchmark de solvers y configuraciones sobre datos reales, documentado para que el equipo lo repita.
- **Bugs que el benchmark destapó:** el límite de tiempo del solver nunca había funcionado en producción (el parámetro era de GLPK, no de HiGHS); lo hice configurable y guardé las métricas de cada corrida.
- **Cálculo largo sin bloquear la API:** implementé la ejecución del modelo como tarea asíncrona con ARQ y Redis.
- **Frontend renovado:** migré de Vuero y Bulma a Tailwind y shadcn-vue, y desarrollé el planificador semanal de rutas con drag and drop entre días, clientes, vehículos y conductores, con validaciones según el estado de cada ruta.
- **Coordinación:** trabajé con producto y negocio, analistas funcionales y el equipo de matemática para definir alcance, priorizar y validar las mejoras.

## Resultado

- Entregué en dos meses un alcance planificado para tres, con la renovación de la interfaz y el benchmark como extras.
- En el escenario de 44 clientes, el modelo pasó de no encontrar solución en 20 minutos a dar una válida en 10.

## Evidencia

- Versión preliminar sin capturas; se suman con datos de demo, sin datos del cliente.
