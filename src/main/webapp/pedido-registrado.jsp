<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.proyecto.integrador.Pedido" %>
<%
    Pedido pedido = (Pedido) request.getAttribute("pedidoRegistrado");
    String mensaje = (String) request.getAttribute("mensaje");
    if (pedido == null) {
        response.sendRedirect(request.getContextPath() + "/pedidos");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pedido Registrado - Estuchado de Azúcar Gloria</title>
    <style>
        :root {
            --azul-fuerte: #0b3975;
            --azul-rey: #1557a8;
            --azul-claro: #e7f1fc;
            --azul-suave: #f5f9fe;
            --borde-azul: #bcd6f5;
            --blanco: #ffffff;
            --texto-principal: #0e2440;
            --fuente: "Century Gothic", CenturyGothic, AppleGothic, Arial, sans-serif;
        }

        * {
            box-sizing: border-box;
            font-family: var(--fuente);
        }

        body {
            margin: 0;
            background-color: var(--azul-claro);
            color: var(--texto-principal);
            font-family: var(--fuente);
        }

        .encabezado {
            background: linear-gradient(90deg, var(--azul-fuerte), var(--azul-rey));
            color: var(--blanco);
            padding: 20px 32px;
            border-bottom: 4px solid #082954;
        }

        .encabezado h1 {
            margin: 0;
            font-size: 21px;
            font-weight: 700;
        }

        .encabezado p {
            margin: 5px 0 0;
            font-size: 13px;
            color: var(--azul-claro);
        }

        .contenedor {
            max-width: 740px;
            margin: 26px auto;
            padding: 0 18px;
        }

        .tarjeta {
            background-color: var(--blanco);
            border: 1px solid var(--borde-azul);
            border-radius: 10px;
            padding: 22px 24px;
            box-shadow: 0 3px 10px rgba(11, 57, 117, 0.06);
        }

        .alerta-ok {
            background-color: var(--azul-claro);
            color: var(--azul-fuerte);
            border: 1px solid var(--borde-azul);
            border-left: 5px solid var(--azul-fuerte);
            padding: 12px 15px;
            border-radius: 7px;
            margin-bottom: 18px;
            font-size: 14px;
            font-weight: 600;
        }

        .tarjeta-titulo {
            margin: 0 0 14px;
            font-size: 17px;
            font-weight: 700;
            color: var(--azul-fuerte);
            border-bottom: 1px solid var(--azul-claro);
            padding-bottom: 8px;
        }

        .resumen-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 12px;
            margin-bottom: 20px;
        }

        .dato-caja {
            background-color: var(--azul-suave);
            border: 1px solid var(--borde-azul);
            border-radius: 8px;
            padding: 12px 14px;
        }

        .dato-caja.ancho-completo {
            grid-column: 1 / -1;
        }

        .dato-etiqueta {
            display: block;
            font-size: 12px;
            font-weight: 700;
            color: var(--azul-rey);
            margin-bottom: 4px;
        }

        .dato-valor {
            font-size: 14px;
            font-weight: 600;
            color: var(--texto-principal);
        }

        .badge-estado {
            display: inline-block;
            padding: 4px 11px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 700;
            background-color: var(--azul-claro);
            color: var(--azul-fuerte);
            border: 1px solid var(--borde-azul);
        }

        .acciones {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .btn-primario,
        .btn-secundario {
            text-decoration: none;
            border-radius: 7px;
            padding: 10px 16px;
            font-size: 14px;
            font-weight: 600;
            display: inline-block;
        }

        .btn-primario {
            background-color: var(--azul-fuerte);
            color: var(--blanco);
        }

        .btn-primario:hover {
            background-color: var(--azul-rey);
        }

        .btn-secundario {
            background-color: var(--azul-claro);
            color: var(--azul-fuerte);
            border: 1px solid var(--borde-azul);
        }
    </style>
</head>
<body>

<header class="encabezado">
    <h1>Sistema de Gestión de Pedidos — Estuchado de Azúcar Gloria</h1>
    <p>Confirmación de registro de pedido</p>
</header>

<main class="contenedor">
    <section class="tarjeta">
        <div class="alerta-ok">
            <%= mensaje != null ? mensaje : "El pedido se registró correctamente." %>
        </div>

        <h2 class="tarjeta-titulo">Resumen del pedido registrado</h2>

        <div class="resumen-grid">
            <div class="dato-caja">
                <span class="dato-etiqueta">Código de pedido</span>
                <span class="dato-valor"><%= pedido.getCodigo() %></span>
            </div>

            <div class="dato-caja">
                <span class="dato-etiqueta">Estatus inicial</span>
                <span class="badge-estado"><%= pedido.getEstado() %></span>
            </div>

            <div class="dato-caja">
                <span class="dato-etiqueta">Cliente / Área</span>
                <span class="dato-valor"><%= pedido.getCliente() %></span>
            </div>

            <div class="dato-caja">
                <span class="dato-etiqueta">Presentación del estuche</span>
                <span class="dato-valor"><%= pedido.getPresentacionEstuche() %></span>
            </div>

            <div class="dato-caja">
                <span class="dato-etiqueta">Cantidad de estuches</span>
                <span class="dato-valor"><%= pedido.getCantidadEstuches() %></span>
            </div>

            <div class="dato-caja ancho-completo">
                <span class="dato-etiqueta">Especificaciones del pedido</span>
                <span class="dato-valor"><%= pedido.getEspecificaciones() %></span>
            </div>
        </div>

        <div class="acciones">
            <a class="btn-primario" href="<%= request.getContextPath() %>/pedidos">Ver listado y registrar otro</a>
            <a class="btn-secundario" href="<%= request.getContextPath() %>/pedidos?vista=estatus&codigo=<%= pedido.getCodigo() %>">
                Actualizar estatus de este pedido
            </a>
        </div>
    </section>
</main>

</body>
</html>