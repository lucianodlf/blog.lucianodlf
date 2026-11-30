---
title: "Fenix App: reescribir un sistema de caja sin perder las reglas del mostrador"
date: 2026-11-29
draft: true
share: false
featured: false
toc: true
tags:
  - typescript
  - angular
  - modernizacion
  - portfolio
  - claude-code
---

Fenix App es el sistema de caja, stock y cuentas corrientes de un comercio de artículos del hogar. Lo hice entre 2021 y 2023, por etapas y sobre la base de datos del ERP que ya tenían, y estuvo en uso en el mostrador todo ese tiempo. En noviembre de 2026 lo reescribí entero para mostrarlo, con una regla que no negocié: las reglas del negocio tenían que salir iguales del otro lado.

> [!NOTE]
> PENDIENTE: video de la demo (upload de `fenix-pcaja` en GitLab).

## El sistema original

Antes de Fenix, la caja se llevaba en Excel y las cuentas corrientes con financiación propia en fichas de papel. El ERP facturaba y poco más: no llevaba stock. Fui construyendo encima, una etapa por vez y cada una en uso antes de empezar la siguiente: primero una planilla de caja pensada para el teclado de quien atiende, después stock con avisos, después cuentas corrientes con refinanciación de cuotas, un catálogo para el celular con calculadora de financiación y la sincronización con la tienda online.

Funcionaba en un Windows de mostrador con dos Postgres locales (uno de ellos, el del ERP, en versión 8.4), scripts `.bat` y un servicio de Windows. Del lado del código, Express 4 en JavaScript con routers enormes (el de cuentas corrientes pesaba 122 KB) donde convivían HTTP, SQL y reglas de negocio. El frontend era Handlebars, jQuery, W3.CSS y DataTables, con dependencias por bower.

Unos 570 commits en casi tres años. Sin tests.

## Antes de tocar nada, fijar el comportamiento

Una reescritura completa es la forma más rápida de perder reglas que nadie anotó: cómo se imputa un pago parcial, qué pasa al refinanciar cuotas vencidas, cuándo una venta queda saldada. Así que lo primero fueron tests de caracterización contra el sistema viejo, que después sirvieron de oráculo de paridad para el nuevo.

No todo tenía que salir igual. Algunos de esos tests documentaban defectos, y la decisión fue corregirlos a propósito y marcarlos como diferencias intencionales: anular un pago dos veces no puede hacer nada distinto que anularlo una vez, y el listado de deudores tenía que incluir refinanciaciones y recargos.

## La nueva arquitectura

- **Backend:** Node 24, TypeScript, Fastify y zod, organizado por dominio. Las reglas de cuotas e imputaciones quedaron como funciones puras, testeables sin HTTP ni base. SQL parametrizado con `pg`, sin ORM.
- **API:** REST `/api/v1` por recursos, con OpenAPI 3.1 generado desde los mismos esquemas que validan. El cliente TypeScript del frontend también se genera, así que si cambia el contrato, el frontend no compila.
- **Frontend:** Angular 22 con signals y Angular CDK, con componentes propios sobre tokens. El mostrador usa mucho el teclado, y una tabla densa navegable con foco no sale bien del look de Material.
- **Datos:** un solo Postgres actual con dos bases, la del sistema y una versión reducida de la del ERP, detrás de un adaptador. La frontera con el ERP sigue existiendo, solo que ya no hace falta correr un Postgres de 2009.

> [!NOTE]
> PENDIENTE: diagrama de arquitectura (`uploads/arquitectura.svg` de la Wiki de `fenix-pcaja`).

## Lo que se fue

La migración también fue una poda. Se retiraron las integraciones con WooCommerce y Tiendanube, el servicio de Windows, la importación de stock por Excel y los recibos que se subían a un hosting de imágenes (ahora hay un recibo imprimible y un enlace de WhatsApp con el texto). El saldo dejó de tener una caché que había que mantener: hay un solo cálculo y lo hace el servidor dentro de la transacción del pago.

## Datos de demo sin datos del comercio

Para mostrarlo hacía falta una base con casos reales de negocio: refinanciaciones encadenadas, pagos parciales, anulaciones. Un generador sintético difícilmente los cubre. La salida fue derivar el seed del backup real con una anonimización determinista y un chequeo automático que compara el seed contra el backup y falla si encuentra cualquier coincidencia. Los clientes de la demo se llaman `DEMO001` en adelante, y ningún nombre, producto ni monto es del comercio.

## Con quién lo hice

La modernización la hice con Claude Code. Cada decisión de arquitectura quedó como un ADR con las opciones descartadas, y el agente tuvo autonomía delegada para tomarlas dentro de ese marco. La reescritura principal se hizo entre el 17 y el 18 de noviembre (sí, dos días), con los tests de paridad como red.

![Historia del repo en diez hitos](https://gitlab.com/lucianodlf/fenix-pcaja/-/wikis/historia.png)

## Cierre

El mostrador no se enteraría del cambio: las mismas cuotas, los mismos atajos, el mismo libro de caja. Lo que cambió es todo lo que no se ve desde el mostrador.

Demo: [fenixapp-demo.lucianodlf.com.ar](https://fenixapp-demo.lucianodlf.com.ar) · Ficha del proyecto: [Fenix App](https://lucianodlf.com.ar/projects/fenix-app/) · Wiki: [gitlab.com/lucianodlf/fenix-pcaja](https://gitlab.com/lucianodlf/fenix-pcaja)
