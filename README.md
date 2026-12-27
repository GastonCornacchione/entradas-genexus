# Venta de entradas para espectáculos (GeneXus)

Sistema para vender entradas y emitir invitaciones a espectáculos, con backoffice web y app móvil Android. Permite cargar países, lugares con sus sectores y capacidades, tipos de espectáculo y espectáculos con precio por sector. Sobre eso registra clientes, entradas, invitaciones y facturas.

Es el trabajo obligatorio del curso de **GeneXus** (Universidad ORT Uruguay, 2025), hecho en equipo por **Gastón Cornacchione y Gian**.

> Este repositorio documenta el proyecto. La base de conocimiento (KB) de GeneXus es un formato binario que necesita el IDE para abrirse, por eso no está incluida. Sí está el esquema de base de datos que GeneXus generó (`db/esquema.sql`).

## Qué hace

- **Altas, bajas y modificaciones** de países, lugares, sectores, tipos de espectáculo, espectáculos y clientes, con imágenes.
- **Venta de entradas e invitaciones** por espectáculo y sector. Las dos se unifican en una vista de "pases" para listarlas juntas.
- **Facturación** con productos asociados a un espectáculo.
- **Reportes en PDF:** ticket de entrada, factura, listado de espectáculos, listado por fechas y tipos de espectáculo.
- **Cambio masivo de precios** por sector.
- **Precarga de datos** para probar el sistema.
- **App Android** generada desde la misma KB.

## Tecnologías

- GeneXus, con generador .NET 8 para la web y generador Android para la app
- SQL Server como base de datos
- Reportes PDF, Data Providers, Business Components y Web Components de GeneXus

## Modelo de datos

```mermaid
erDiagram
    Pais ||--o{ Lugar : tiene
    Pais ||--o{ Cliente : "es de"
    Pais ||--o{ Espectaculo : "origen de"
    Lugar ||--o{ LugarSector : "se divide en"
    Lugar ||--o{ Espectaculo : aloja
    TipoEspectaculo ||--o{ Espectaculo : clasifica
    Espectaculo ||--o{ EspectaculoSector : "precio por sector"
    EspectaculoSector ||--o{ Entrada : vende
    EspectaculoSector ||--o{ Invitacion : emite
    Cliente ||--o{ Entrada : compra
    Cliente ||--o{ Invitacion : recibe
    Cliente ||--o{ Factura : "se le emite"
    Espectaculo ||--o{ Factura : factura
    Factura ||--o{ FacturaProducto : incluye
```

## Objetos principales de la KB

| Tipo | Objetos |
|---|---|
| Transacciones | Pais, Lugar (con sectores), TipoEspectaculo, Espectaculo (con sectores), Cliente, Entrada, Invitacion, Factura |
| Web panels | Principal, listado de fechas, listado de pases, cambio de precios, tipos de espectáculo |
| Procedimientos | Generar ticket, generar factura, listados en PDF, precargas, cambio de precios |
| Data Providers | Países, lugares, tipos de espectáculo, menú lateral |

## Autores

Gastón Cornacchione y Gian (trabajo en equipo).
