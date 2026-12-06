Sistema de Gestión de Pedidos - Estuchado de Azúcar Gloria
# Sistema de Gestión de Pedidos - Estuchado de Azúcar Gloria

## Tabla de Contenidos
1. [Resumen Ejecutivo](#resumen-ejecutivo)
   * [Descripción](#descripción)
   * [Problema Identificado](#problema-identificado)
   * [Solución Propuesta](#solución-propuesta)
   * [Arquitectura de la Solución](#arquitectura-de-la-solución)
2. [Requerimientos e Instalación (Wiki)](https://github.com/AnCambc/Proyecto-integrador-/wiki/Requerimientos-e-Instalacion)
3. [Configuración del Producto (Wiki)](https://github.com/AnCambc/Proyecto-integrador-/wiki/Configuracion)
4. [Manual de Usuario (Wiki)](https://github.com/AnCambc/Proyecto-integrador-/wiki/Manual-de-Usuario)
5. [Guía de Contribución y Roadmap (Wiki)](https://github.com/AnCambc/Proyecto-integrador-/wiki/Contribucion-y-Roadmap)

---

## Resumen Ejecutivo

### Descripción
Este proyecto es una aplicación web diseñada para digitalizar y optimizar el flujo de trabajo de pedidos en la empresa. Este sistema permite registrar y validar cada pedido, asegurando la recepción de la solicitud y la entrega final del producto.

### Problema Identificado
No existía un sistema de gestión que pudiera llevar un control de los pedidos, realizándose este trabajo por medio de hojas de cálculo y comunicaciones como correo, lo que ocasiona dificultades para conocer en tiempo real el estado de un pedido, datos duplicados o mal capturados y retrasos.

### Solución Propuesta
La propuesta consiste en desarrollar una aplicación web en Java para centralizar la información de los pedidos, permitiendo a cada empleado visualizar los pedidos, actualizarlos y generar reportes, incluyendo:
* Una interfaz intuitiva y fácil de usar.
* Estados definidos para el control del pedido (registro, proceso, completado).
* Validaciones.
* Pruebas.
* Integración continua.

### Arquitectura de la Solución
Es una arquitectura en capas estándar:
* Controladores web con HTTP.
* Capa de negocios con lógica de la aplicación en `PedidoService`, encargada de cada validación.
* Capa de datos (repositorio) con interfaces que se comunican con la base de datos.
* Base de datos con el almacenamiento de cada usuario y pedido.
