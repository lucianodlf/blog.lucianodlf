---
# Generado por ~/Projects/portfolio (scripts/build.py innovat). No editar a mano.
title: "Innovat"
summary: "Backoffice de gestión institucional de la Fundación Innovat (UVT de CONICET): subsidios, vinculación, tesorería y contabilidad."
kind: cliente
client: "INGAR (CONICET-UTN)"
role: "Software Engineer"
period: "07/2024 – 07/2026"
date: 2024-07-01
status: finalizado
featured: false
weight: 3
coverFit: contain
coverLabel: "Innovat"
stack: [Python, FastAPI, SQLAlchemy, PostgreSQL, Redis, ARQ, Pytest, Playwright, Ollama, Vue.js, TypeScript, Docker, ARCA]
links:
  post: "posts/Benchmarking IA Ollama - CPU vs GPU.md"
metrics: [{'value': '7', 'label': 'modelos OCR y de visión comparados con Ollama, CPU local contra GPU en la nube'}]
---

## Contexto

Desarrollé funcionalidades para el backoffice de gestión institucional de la Fundación Innovat (UVT de CONICET): subsidios, vinculación, tesorería y contabilidad. Trabajé dos años en el equipo de desarrollo de INGAR, junto a analistas funcionales y dueños de producto.

## Qué hice

El núcleo fue el circuito de gasto y su contabilidad: más de 700 commits propios entre 07/2024 y 06/2026.

- **Circuito de gasto:** solicitudes de adelanto, pago a proveedores, caja chica y viáticos, con la orden de servicio y la orden de pago generadas en el backend.
- **Rendición de gastos:** el algoritmo que cruza lo gastado con los adelantos sin rendir, reparte por rubro, genera solo la devolución si corresponde y registra el asiento contable.
- **Contabilidad y tesorería:** asientos automáticos al pagar, rendir y facturar, retenciones descontadas de la transferencia y movimientos bancarios al aprobar la orden de pago.
- **Bugs de lógica financiera:** los reproducía contra la base de QA (con MCP de Postgres) antes de corregirlos, por ejemplo en la conciliación entre recibos y facturas.
- **Permisos:** el alcance de los datos por rol se deriva en el backend desde el JWT firmado, no desde el estado del frontend.
- **Facturación electrónica con ARCA:** reemplacé un SDK cerrado por la base de un módulo propio y extensible (WSAA, WSFEv1 y WSCDC), con 22 tests en Pytest y probado de punta a punta en homologación.
- **Benchmark de OCR:** comparé 7 modelos OCR y de visión con Ollama, en CPU local frente a GPU en la nube, y entregué un informe con una recomendación.
- También exploré testing E2E con Playwright y browser-use; quedó como exploración.
- **Procesos en segundo plano:** ARQ y Redis para el envío de emails y otras tareas.
- **Entornos de QA:** Docker Compose con Nginx, Caddy y certbot.

## Resultado

- Circuito de gasto, rendición y contabilidad automática en producción dentro del backoffice.
- Módulo ARCA propio con tests en lugar de un SDK cerrado, y un informe de benchmark que el equipo puede repetir.
- Resultado cualitativo: el cliente pausó el proyecto en 07/2026.

## Evidencia

- Benchmark público: <https://github.com/lucianodlf/inn-ia-benchmark-pub>
- Esquemas del circuito de gasto y del benchmark; sin capturas del sistema ni datos del cliente.
