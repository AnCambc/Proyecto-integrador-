<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.proyecto.integrador.Pedido" %>
<%@ page import="com.mycompany.proyecto.integrador.EstadoPedido" %>
<%
    Pedido pedido = (Pedido) request.getAttribute("pedido");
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
    <title>Actualizar Estatus - Estuchado de Azúcar Gloria</title>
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
            max-width: 720px;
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

        .tarjeta-titulo {
            margin: 0 0 14px;
            font-size: 17px;
            font-weight: 700;
            color: var(--azul-fuerte);
            border-bottom: 1px solid var(--azul-claro);
            padding-bottom: 8px;
        }

        .detalle {
            background-color: var(--azul-suave);
            border: 1px solid var(--borde-azul);
            border-radius: 8px;
            padding: 14px 16px;
            margin-bottom: 18px;
            font-size: 14px;
            line-height: 1.7;
        }

        .badge {
            display: inline-block;
            padding: 3px 10px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 700;
            background-color: var(--azul-claro);
            color: var(--azul-fuerte);
            border: 1px solid var(--borde-azul);
        }

        label {
            display: block;
            font-size: 13px;
            font-weight: 700;
            color: var(--azul-fuerte);
            margin-bottom: 6px;
        }

        select {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid var(--borde-azul);
            border-radius: 7px;
            background-color: var(--blanco);
            color: var(--texto-principal);
            font-family: var(--fuente);
            font-size: 14px;
            margin-bottom: 16px;
        }

        .botones {
            display: flex;
            gap: 12px;
            align-items: center;
            flex-wrap: wrap;
        }

        button {
            background-color: var(--azul-fuerte);
            color: var(--blanco);
            border: none;
            padding: 10px 18px;
            border-radius: 7px;
            font-family: var(--fuente);
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
        }

        button:hover {
            background-color: var(--azul-rey);
        }

        .btn-volver {
            text-decoration: none;
            background-color: var(--azul-claro);
            color: var(--azul-fuerte);
            border: 1px solid var(--borde-azul);
            padding: 9px 16px;
            border-radius: 7px;
            font-size: 14px;
            font-weight: 600;
        }
    </style>
</head>
<body>

<header class="encabezado">
    <h1>Actualizar Estatus del Pedido</h1>
    <p>Estuchado de Azúcar Gloria</p>
</header>

<main class="contenedor">
    <section class="tarjeta">
        <h2 class="tarjeta-titulo">Pedido <%= pedido.getCodigo() %></h2>
        <div class="detalle">
            <strong>Cliente / Área:</strong> <%= pedido.getCliente() %><br>
            <strong>Presentación del estuche:</strong> <%= pedido.getPresentacionEstuche() %><br>
            <strong>Cantidad de estuches:</strong> <%= pedido.getCantidadEstuches() %><br>
            <strong>Especificaciones:</strong> <%= pedido.getEspecificaciones() %><br>
            <strong>Estatus actual:</strong> <span class="badge"><%= pedido.getEstado() %></span>
        </div>

        <form action="<%= request.getContextPath() %>/pedidos" method="post">
            <input type="hidden" name="accion" value="actualizar">
            <input type="hidden" name="codigo" value="<%= pedido.getCodigo() %>">

            <label for="estado">Nuevo estatus</label>
            <select id="estado" name="estado">
                <% for (EstadoPedido est : EstadoPedido.values()) { %>
                    <option value="<%= est.name() %>" <%= est == pedido.getEstado() ? "selected" : "" %>>
                        <%= est.name() %>
                    </option>
                <% } %>
            </select>

            <div class="botones">
                <button type="submit">Guardar estatus</button>
                <a class="btn-volver" href="<%= request.getContextPath() %>/pedidos">Volver al listado</a>
            </div>
        </form>
    </section>
</main>

</body>
</html>