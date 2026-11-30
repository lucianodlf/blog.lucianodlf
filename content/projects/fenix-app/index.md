---
# Generado por ~/Projects/portfolio (scripts/build.py fenix-app). No editar a mano.
title: "Fenix App"
summary: "Sistema web de cuentas corrientes, caja y stock para un comercio de artículos del hogar, integrado a su ERP y a su tienda online."
kind: cliente
client: "Comercio de artículos del hogar"
role: "Software Engineer (freelance)"
period: "01/2021 – 12/2023"
date: 2021-01-01
status: finalizado
featured: false
weight: 4
coverFit: contain
coverLabel: "Fenix App"
stack: [Node.js, TypeScript, Fastify, OpenAPI, Angular, PostgreSQL, Docker, GCP, WordPress, WooCommerce REST API]
links:
  demo: "https://fenixapp-demo.lucianodlf.com.ar"
  repo: "https://gitlab.com/lucianodlf/fenix-pcaja"
  repoLabel: "Wiki en GitLab"
  post: "/posts/fenix-app"
metrics: [{'value': 'horas → minutos', 'label': 'revisión de deudores, antes sobre fichas de papel'}]
media:
- tipo: video
  src: https://gitlab.com/-/project/23417820/uploads/297ca23c6f4c95d80c5dd5cbda6f5c1c/fenix-demo.mp4
  titulo: Recorrida de la demo.
- tipo: imagen
  src: https://gitlab.com/lucianodlf/fenix-pcaja/-/wikis/uploads/arquitectura.png
  titulo: Arquitectura de la versión de 2026 y su relación con el ERP.
- tipo: imagen
  src: https://gitlab.com/lucianodlf/fenix-pcaja/-/wikis/uploads/historia.png
  titulo: Historia del repo en diez hitos, de 2021 a 2026.
---

## Contexto

La caja se llevaba en Excel y las cuentas corrientes con financiación propia en fichas de papel, con cobros incorrectos y confusiones. El ERP existente solo servía para facturar y no llevaba stock.

Fui el responsable del producto de punta a punta: relevamiento, arquitectura, desarrollo, pruebas y puesta en marcha.

## Qué hice

Lo construí por etapas, sobre la base de datos del ERP, cada una en uso antes de empezar la siguiente.

- **Caja pensada para quien atiende:** planilla con tabulación fluida, atajos de teclado, búsqueda por código o descripción y autocompletado, con totales por medio de pago y categoría.
- **Stock** con avisos de productos por agotarse.
- **Cuentas corrientes** integradas a caja y stock, con los casos reales del negocio: refinanciar cuotas impagas y revisión mensual de deudores.
- **Catálogo mobile en la intranet:** reemplazó la lista de precios impresa, con calculadora de cuotas según la financiación, para atender desde el celular.
- **Tienda online:** sincronización de productos, stock y precios hacia WordPress y WooCommerce por su API REST; aprendí WordPress y le enseñé al dueño a administrarla.
- **Modernización (2026):** reescritura sobre el mismo modelo de datos con API REST tipada (TypeScript, Fastify, OpenAPI), frontend Angular 22, stack en contenedores y tests de paridad contra el sistema anterior antes de retirarlo.

## Resultado

- El cierre de caja pasó a ser más ágil y con menos errores, sobre todo en temporadas de alta demanda.
- La revisión de deudores, que eran horas sobre fichas de papel, pasó a minutos; el stock y el precio con financiación se saben en el momento.
- Una persona sin experiencia pudo atender desde el celular, y llegaron pedidos online de fuera del barrio.

## Evidencia

- Capturas de la demo sobre el seed anonimizado: ningún nombre, producto ni monto del comercio.
- Wiki pública del repo en GitLab con la historia del repo en diez hitos; el código y el historial no son públicos.
