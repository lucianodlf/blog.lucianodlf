---
# Generado por ~/Projects/portfolio (scripts/build.py automatizacion-gastos). No editar a mano.
title: "Automatización de gastos"
summary: "Registro de gastos desde Telegram con n8n, OCR (Mistral Document AI) y Claude Code CLI, hacia una planilla de Google Sheets."
kind: propio
role: "Autor: exploración, desarrollo y documentación"
period: "2026"
date: 2026-03-26
status: experimento completo
featured: false
weight: 7
coverLabel: "gastos"
stack: [n8n, Telegram Bot API, Mistral Document AI, Claude Code, MCP, Google Sheets API, Docker]
links:
  repo: "https://github.com/lucianodlf/ia-update-gestion-personal"
  post: "posts/Exploracion Automatizacion Finanzas (p1).md"
---

## Contexto

Quería dejar de cargar a mano cada gasto en mi planilla de Google Sheets y, de paso, explorar n8n, OCR y agentes con Claude Code. Fue un experimento personal entre marzo y abril de 2026.

## Qué hice

Un bot de Telegram recibe un mensaje de texto o un comprobante (foto o PDF) y n8n orquesta el resto.

- **OCR con salida estructurada:** Mistral Document AI extrae concepto, fecha, importe y datos de trazabilidad en JSON; el caption del usuario tiene prioridad para clasificar.
- **Agente que escribe la planilla:** Claude Code CLI con un MCP de Google Sheets clasifica el gasto con reglas en `classification.json` y actualiza la fila precargada del mes o inserta una nueva, y responde por Telegram si salió bien, con dudas o con error.
- **Entender la planilla antes de tocarla:** un agente leyó la planilla real y documentó pestañas, columnas y fórmulas, para no romper las que dependen de otra columna.
- **Workflows hechos con un agente:** los construí con Claude Code vía MCP sobre la instancia de n8n, con el MCP de DeepWiki para que use la documentación vigente, validando cada tramo por separado.
- **Operación:** n8n self-hosted en Docker, túnel para los webhooks de Telegram y workflows exportados sin secretos.

## Resultado

- Funcionó de punta a punta, pero como método de uso real resultó lento, propenso a errores y caro en tokens.
- La conclusión fue que casi todo el caso es determinista: la siguiente etapa es MiTarasca, una app propia con API, CLI y MCP.

## Evidencia

- Repo público con README, workflows y video de demo: <https://github.com/lucianodlf/ia-update-gestion-personal>
- Capturas del README del repo.
