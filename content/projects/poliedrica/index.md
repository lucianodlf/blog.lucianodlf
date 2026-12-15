---
# Generado por ~/Projects/portfolio (scripts/build.py poliedrica). No editar a mano.
title: "Poliédrica"
summary: "Odoo 19 para una librería, con un módulo que completa la información de cada libro con APIs, web scraping y LLMs, y un catálogo web en Astro."
kind: cliente
client: "Poliédrica Librería Nómade"
role: "Software Engineer"
period: "07/2026 – 10/2026"
date: 2026-07-01
status: en curso
featured: true
weight: 2
coverFit: contain
coverLabel: "Poliédrica"
stack: [Odoo 19, Python, PostgreSQL, LiteLLM, OpenRouter, BeautifulSoup, Astro, Vue.js, Cloudflare Workers, Docker]
links:
---

## Contexto

Una librería que llevaba el catálogo en Excel y necesitaba inventario, ventas, punto de venta, CRM y facturación en un solo sistema.

## Qué hice

Implementé Odoo 19 Community con la migración del catálogo desde Excel y un módulo propio sobre el punto de venta.

- **Ficha de cada libro asistida:** un módulo busca los datos por ISBN en Open Library y Google Books, completa con web scraping (BeautifulSoup) y búsqueda web, y genera con LLMs una propuesta de reseña.
- **Varios proveedores de LLM sin depender de uno:** la orquestación está en Python con LiteLLM, con fallback entre Gemini, Groq, Mistral y OpenRouter.
- **Revisión humana a propósito:** la reseña no se publica sola; quien dispara el proceso la lee y la aprueba, corrige o descarta.
- **Catálogo web:** sitio estático en Astro con islas Vue y búsqueda con MiniSearch, generado desde Odoo con sincronización automatizada de productos y desplegado en Cloudflare Workers.
- **Operación:** backups programados.
- **Decisión de base:** evalué FastAPI como alternativa a Odoo al empezar y elegí Odoo por cubrir inventario, ventas, punto de venta, CRM y facturación sin desarrollarlos.

## Resultado

- Odoo con el catálogo migrado, el módulo de enriquecimiento de libros y el catálogo web sincronizado.
- Resultado cualitativo: sin métricas de uso todavía.

## Evidencia

- Versión preliminar sin capturas; se suman desde la demo con datos inventados.
