---
# Generado por ~/Projects/portfolio (scripts/build.py anca-udr). No editar a mano.
title: "ANCA · UDR Web UI"
summary: "Interfaz web de configuración y monitoreo en tiempo real de una unidad de cinemómetro sobre Raspberry Pi, modernizada en 2026."
kind: cliente
client: "ANCA S.R.L."
role: "Full Stack Developer (freelance)"
period: "11/2020 – 06/2021"
date: 2020-11-01
status: finalizado
featured: false
weight: 5
coverFit: contain
coverLabel: "UDR Web UI"
stack: [Node.js, Express, Handlebars, Socket.IO, Alpine.js, SQLite, Raspberry Pi, Linux]
links:
  repo: "https://gitlab.com/lucianodlf/udrui"
  repoLabel: "Wiki en GitLab"
  post: "/posts/udr-web-ui"
media:
- tipo: video
  src: https://gitlab.com/-/project/22266115/uploads/68b9066b274cf1ad992b95509a5a240d/udr-demo.mp4
  titulo: 'Recorrida de la demo: capturas en vivo, Probar cámara y tráfico simulado.'
- tipo: video
  src: https://gitlab.com/-/project/22266115/uploads/39a7a0bff9950eede210021000fe2ee9/udr-camaras.mp4
  titulo: Cámaras con tráfico simulado y vista previa en vivo.
- tipo: imagen
  src: https://gitlab.com/lucianodlf/udrui/-/wikis/uploads/arquitectura.svg
  titulo: 'Arquitectura: componentes y flujo de una captura, del módulo de captura al navegador.'
- tipo: imagen
  src: https://gitlab.com/lucianodlf/udrui/-/wikis/uploads/historia.png
  titulo: Historia del repo en diez hitos, de 2020 a 2026.
---

## Contexto

ANCA es una empresa de fotomultas y control vehicular. Durante mi empleo ahí (2016 a 2018) colaboré con el equipo de ingeniería electrónica en el diseño de una nueva unidad de cinemómetro sobre Raspberry Pi (la UDR): un compañero hacía el bajo nivel y yo la interfaz.

No había especificación: solo el objetivo y el sistema anterior. Definí la funcionalidad de la interfaz y elegimos juntos el stack.

## Qué hice

Entre 11/2020 y 06/2021 ANCA me volvió a convocar para completar la interfaz web de configuración de la UDR, con nuevas funcionalidades y mantenimiento.

- **Servidor web embebido:** Node.js con Express, Handlebars y SQLite sobre la Raspberry Pi.
- **Tiempo real:** Socket.IO en tres canales (principal, por página y externo) para reflejar el estado del equipo en la interfaz.
- **Comunicación con el bajo nivel:** IPC con el proceso de captura y con el módulo serie de la unidad metrológica.
- **Acceso:** autenticación con contraseñas hasheadas con bcrypt.
- **Herramientas de prueba:** simuladores y utilidades de laboratorio en repos aparte, para probar sin el hardware.
- **Modernización (2026):** volví sobre el código para mostrarlo: demo local con un comando y sin hardware, backend por capas con autorización de escrituras, frontend en Alpine.js sin jQuery ni W3.CSS, historial de capturas y auditoría de configuración en SQLite, y un rediseño propio sin la marca de ANCA.

## Resultado

- Interfaz completa y en mantenimiento durante el período, en unos 200 commits.
- Resultado cualitativo: ANCA me volvió a convocar porque conocía el sistema desde su diseño.
- En la modernización, el frontend bajó de 64 456 a 45 950 bytes gzip y el backend sumó tests.

## Evidencia

- Capturas y videos de la demo local sin hardware: simuladores del módulo serie y de captura y fotos simuladas, sin datos de equipos reales.
- Wiki pública del repo original (creado en 11/2020) con los videos, el diagrama de arquitectura y la historia del repo en diez hitos.
