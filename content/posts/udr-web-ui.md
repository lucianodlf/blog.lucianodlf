---
title: "Volver a la UDR: modernizar en 2026 una interfaz embebida de 2021"
date: 2026-11-29
draft: true
share: false
featured: false
toc: true
tags:
  - nodejs
  - raspberry-pi
  - modernizacion
  - portfolio
  - claude-code
---

La UDR es una Unidad de Registro: un cinemómetro sobre Raspberry Pi que mide la velocidad de cada vehículo y guarda su captura. Yo hice la interfaz web, la que usa el operador desde el navegador para ver las capturas en vivo y configurar el equipo, las cámaras y los discos. La terminé en junio de 2021 para ANCA, una empresa de fotomultas y control vehicular, y el repo quedó dormido.

En noviembre de 2026 quise mostrarla en el portfolio y me encontré con tres problemas. El código es de un cliente, así que no se publica. El hardware no lo tengo. Y el código, leído cinco años después, no era algo que quisiera mostrar tal cual.

<video controls preload="metadata" playsinline src="https://gitlab.com/-/project/22266115/uploads/68b9066b274cf1ad992b95509a5a240d/udr-demo.mp4#t=0.5" aria-label="Recorrida de la demo de UDR Web UI"></video>

## De dónde venía

No había especificación. Había un objetivo (una unidad nueva que reemplazara a la anterior) y el sistema viejo como referencia. Un compañero de ingeniería electrónica hacía el bajo nivel, los procesos que hablan con el módulo serie y con las cámaras, y yo la interfaz: Node.js con Express y Handlebars corriendo en la propia Raspberry Pi, Socket.IO para el tiempo real, jQuery y W3.CSS del lado del navegador.

Funcionaba. ANCA me volvió a llamar justamente porque yo conocía el sistema desde su diseño. Pero entre 2020 y 2021 la prioridad era que el equipo saliera a la ruta, no que el código fuera lindo de leer.

## Primero, que corra sin hardware

Ya existían simuladores del módulo serie y del módulo de captura en un repo aparte (`udrui-tools`), que había escrito para probar sin el equipo. El primer paso fue juntar los repos en uno solo, conservando la historia, y después lograr que todo levantara en mi máquina.

Ahí apareció lo previsible: rutas absolutas que apuntaban a mi propio home de 2021, Node 14 fijado en el código (tengo Node 22) y llamadas a cosas que solo existen en la Raspberry Pi, como `systemctl`, `sudo` y el montaje de discos. La salida fue un adaptador de plataforma con dos implementaciones, `rpi` y `demo`, y una configuración de una sola fuente por variables de entorno. Hoy `npm run demo` levanta la app y los simuladores con un comando.

## Leer el código de 2021 con ojos de 2026

Con la demo corriendo, el diagnóstico fue bastante claro (y un poco incómodo). Cada archivo de rutas mezclaba HTTP, sockets, lectura de configuración y llamadas a procesos. Los comandos del sistema se armaban como strings de shell y algunas llamadas bloqueaban el event loop. El protocolo con el módulo serie estaba copiado casi igual en dos archivos de unas 300 líneas cada uno. Y la autorización de escrituras era un estado global del módulo, no de cada sesión.

Tests, ninguno.

Lo resolví por capas: rutas por pantalla, servicios, un adaptador de plataforma y una librería compartida con los simuladores. Los comandos pasaron a `execFile` sin shell. La autorización de escrituras quedó ligada a la sesión del socket, que ya era la sesión del flujo de autorización. Y sumé tests con `node:test`, sin dependencias. Reescribir en Fastify o NestJS estuvo sobre la mesa y lo descarté: no resolvía el acoplamiento y en la Raspberry Pi no ganaba nada.

## Un frontend que no pese

La restricción del equipo sigue siendo la misma: la página la sirve una Raspberry Pi y se usa por la red local. Pesa más lo que cuesta servirla que lo que cuesta renderizarla. Probé prototipos con Alpine.js y con Preact contra la demo, y miré htmx, petite-vue, Vue, Svelte y Lit.

Ganó Alpine.js sobre las mismas vistas Handlebars, con Socket.IO 4 y `<dialog>` nativo. Preact pesaba un poco menos, pero obligaba a pasar todo el markup a componentes (y eso ya es otro proyecto). Socket.IO se quedó porque hay clientes externos que dependen de él. Resultado: de 64 456 a 45 950 bytes gzip, sin jQuery ni W3.CSS.

## Lo que la demo no tenía

Con la base ordenada, sumé dos cosas que en 2021 no existían. Un historial de capturas con estadísticas del día y una auditoría de cambios de configuración, en SQLite con `node:sqlite` (sin binario nativo que compilar en la Raspberry Pi). Los archivos de configuración siguen siendo el contrato con el bajo nivel, la base no los reemplaza.

La otra fue tráfico simulado. Antes el simulador tiraba capturas al azar con una imagen estática. Ahora los autos se mueven, la foto de cada captura es el cuadro de ese instante y la vista de Cámaras muestra la escena en vivo.

<video controls preload="metadata" playsinline src="https://gitlab.com/-/project/22266115/uploads/39a7a0bff9950eede210021000fe2ee9/udr-camaras.mp4#t=0.5" aria-label="Cámaras con tráfico simulado"></video>

El rediseño visual partió de una pregunta: cómo se ve un equipo que vive al costado de la ruta. La respuesta fue "mojón kilométrico y banquina": asfalto, placa blanca y el ámbar de los reflectores como único acento, con un isotipo propio y sin la marca de ANCA.

![Arquitectura: componentes y flujo de una captura](https://gitlab.com/lucianodlf/udrui/-/wikis/uploads/arquitectura.svg)

## Mostrar sin publicar el código

Quedaba el problema del principio. El repo original en GitLab se creó el 6 de noviembre de 2020, y esa fecha es parte de la credibilidad del proyecto. Lo pasé a público con el código y el historial restringidos a miembros, y la Wiki abierta como vitrina: videos, diagrama de arquitectura y una historia del repo resumida en diez hitos, cada uno con su hash y su fecha.

![Historia del repo en diez hitos](https://gitlab.com/lucianodlf/udrui/-/wikis/uploads/historia.png)

Lo que no esperaba: la Wiki de GitLab es un repo git con historial público. La primera versión del diagrama tenía más detalle interno del que quería mostrar, así que la reemplacé con un force push sobre una rama huérfana, para dejar un solo commit. El historial nuevo se veía limpio, pero la versión vieja seguía respondiendo por su `version_id` hasta que GitLab limpiara los objetos sin rama. Reescribir el historial no lo borra.

Todo esto lo hice con Claude Code como par: cada paso fue un ítem con su alcance y su verificación, y las decisiones quedaron registradas con la alternativa descartada.

## Cierre

La interfaz hace lo mismo que en 2021 y habla con el mismo bajo nivel. Lo que cambió es que ahora se puede correr sin el equipo, leer sin vergüenza y mostrar sin publicar una línea del cliente.

Ficha del proyecto: [UDR Web UI](https://lucianodlf.com.ar/projects/anca-udr/) · Wiki: [gitlab.com/lucianodlf/udrui](https://gitlab.com/lucianodlf/udrui)
