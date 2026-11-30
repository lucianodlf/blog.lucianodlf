---
# Generado por ~/Projects/portfolio (scripts/build.py anca-udr). No editar a mano.
title: "UDR Web UI"
summary: "Interfaz web de configuración y monitoreo en tiempo real de una unidad de cinemómetro sobre Raspberry Pi."
kind: cliente
client: "Empresa de fotomultas y control vehicular"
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

> [!NOTE]
> Este proyecto fue realizado para un cliente, por lo que su código fuente no se puede publicar. Las capturas y videos corresponden a una demo con datos simulados, algunos aspectos de diseño fueron modificados y se omiten detalles técnicos de la implementación tal como estaba durante mi participación. Esta publicación describe únicamente mi trabajo, no es documentación oficial del producto ni implica respaldo del cliente, y tiene como fin dar a conocer mi experiencia como parte de mi portfolio.

## Contexto

La interfaz web de la UDR (Unidad de Registro) permite monitorear y configurar en tiempo real un cinemómetro sobre Raspberry Pi que mide la velocidad de cada vehículo y registra su captura: desde el navegador, el operador ve las capturas en vivo, configura el equipo, las cámaras y los discos, y revisa el estado de la unidad.

El cliente es una empresa de fotomultas y control vehicular. Durante mi empleo en la empresa (2016 a 2018) colaboré con el equipo de ingeniería electrónica en el diseño de la nueva unidad: un compañero hacía el bajo nivel y yo la interfaz.

No había especificación: solo el objetivo y el sistema anterior. Definí la funcionalidad de la interfaz y elegimos juntos el stack.

## Qué hice

Desarrollé la interfaz web para que los usuarios, mayormente técnicos, tengan una experiencia de uso más intuitiva, además de darle soporte a nuevas funcionalidades.
Entre 11/2020 y 06/2021 el cliente me volvió a convocar para completar la interfaz web de configuración de la UDR, agregando nuevas características y mantenimiento, y mejorando otras existentes.

- **Servidor web embebido:** Node.js con Express, Handlebars y SQLite sobre la Raspberry Pi.
- **Tiempo real:** Socket.IO en tres canales (principal, por página y externo) para reflejar el estado del equipo en la interfaz.
- **Comunicación con el bajo nivel:** IPC con el proceso de captura y con el módulo serie de la unidad metrológica.
- **Acceso:** autenticación con contraseñas hasheadas con bcrypt.
- **Herramientas de prueba:** simuladores y utilidades de laboratorio en repos aparte, para probar sin el hardware real.
- **Modernización (2026):** volví sobre el código para mostrarlo: levantar una demo local con un comando y sin hardware, frontend en Alpine.js sin jQuery ni W3.CSS, historial de capturas y un rediseño.
  - El objetivo es poner en valor el trabajo realizado mostrando el proyecto y sus características principales, manteniendo la arquitectura original.

## Resultado

- Interfaz completa y en mantenimiento durante el período, en unos 200 commits.
- En la modernización, la interfaz suma un historial de capturas con estadísticas del día y un registro de los cambios de configuración (valor anterior y nuevo, sin claves); antes solo se veía la última captura de cada carril y los cambios no dejaban registro.
- La demo corre con un comando, sin la Raspberry Pi ni el hardware de captura, con tráfico simulado y vista previa en vivo de las cámaras.

## Evidencia

- Capturas y videos de la demo local sin hardware: simuladores del módulo serie y de captura y fotos simuladas, sin datos de equipos reales.
- Wiki pública del repo original (creado en 11/2020) con los videos, el diagrama de arquitectura y la historia del repo en diez hitos.
