<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.mycompany.proyecto.integrador.Pedido" %>
<%
    List<Pedido> pedidos = (List<Pedido>) request.getAttribute("pedidos");
    Integer pendientesCount = (Integer) request.getAttribute("pendientesCount");
    String mensaje = (String) request.getAttribute("mensaje");
    String error = (String) request.getAttribute("error");
    if (pedidos == null) {
        response.sendRedirect(request.getContextPath() + "/pedidos");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Pedidos - Estuchado de Azúcar Gloria</title>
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
            letter-spacing: 0.2px;
        }

        .encabezado p {
            margin: 5px 0 0;
            font-size: 13px;
            color: var(--azul-claro);
        }

        .contenedor {
            max-width: 1020px;
            margin: 26px auto;
            padding: 0 18px;
        }

        .tarjeta {
            background-color: var(--blanco);
            border: 1px solid var(--borde-azul);
            border-radius: 10px;
            padding: 20px 22px;
            margin-bottom: 20px;
            box-shadow: 0 3px 10px rgba(11, 57, 117, 0.06);
        }

        .tarjeta-titulo {
            margin: 0 0 14px;
            font-size: 16px;
            font-weight: 700;
            color: var(--azul-fuerte);
            border-bottom: 1px solid var(--azul-claro);
            padding-bottom: 8px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
            gap: 14px;
        }

        .campo {
            display: flex;
            flex-direction: column;
            gap: 5px;
        }

        .campo-completo {
            grid-column: 1 / -1;
        }

        label {
            font-size: 13px;
            font-weight: 600;
            color: var(--azul-fuerte);
        }

        input[type="text"],
        input[type="number"],
        textarea {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid var(--borde-azul);
            border-radius: 7px;
            background-color: var(--blanco);
            color: var(--texto-principal);
            font-family: var(--fuente);
            font-size: 14px;
            transition: border-color 0.2s, box-shadow 0.2s;
        }

        input[type="text"]:focus,
        input[type="number"]:focus,
        textarea:focus {
            outline: none;
            border-color: var(--azul-rey);
            box-shadow: 0 0 0 3px rgba(21, 87, 168, 0.14);
        }

        textarea {
            min-height: 70px;
            resize: vertical;
        }

        .pie-form {
            margin-top: 14px;
            display: flex;
            justify-content: flex-end;
        }

        .btn-primario,
        .btn-accion {
            background-color: var(--azul-fuerte);
            color: var(--blanco);
            border: none;
            border-radius: 7px;
            cursor: pointer;
            font-family: var(--fuente);
            font-weight: 600;
            text-decoration: none;
            display: inline-block;
            transition: background-color 0.2s;
        }

        .btn-primario {
            padding: 10px 18px;
            font-size: 14px;
        }

        .btn-primario:hover {
            background-color: var(--azul-rey);
        }

        .btn-accion {
            background-color: var(--azul-rey);
            padding: 7px 12px;
            font-size: 12px;
        }

        .btn-accion:hover {
            background-color: var(--azul-fuerte);
        }

        .barra-resumen {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 14px;
        }

        .pill-pendientes {
            background-color: var(--azul-claro);
            color: var(--azul-fuerte);
            border: 1px solid var(--borde-azul);
            padding: 6px 13px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 700;
        }

        .alerta-ok {
            background-color: var(--blanco);
            color: var(--azul-fuerte);
            border: 1px solid var(--borde-azul);
            border-left: 5px solid var(--azul-fuerte);
            padding: 11px 15px;
            border-radius: 7px;
            margin-bottom: 16px;
            font-size: 14px;
            font-weight: 500;
        }

        .alerta-error {
            background-color: #fff5f5;
            color: #991b1b;
            border: 1px solid #fecaca;
            border-left: 5px solid #dc2626;
            padding: 11px 15px;
            border-radius: 7px;
            margin-bottom: 16px;
            font-size: 14px;
            font-weight: 500;
        }

        .tabla-wrap {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background-color: var(--blanco);
        }

        thead th {
            background-color: var(--azul-fuerte);
            color: var(--blanco);
            text-align: left;
            padding: 11px 12px;
            font-size: 13px;
            font-weight: 600;
        }

        tbody td {
            padding: 11px 12px;
            border-bottom: 1px solid var(--borde-azul);
            font-size: 13px;
            color: var(--texto-principal);
        }

        tbody tr:nth-child(even) td {
            background-color: var(--azul-suave);
        }

        tbody tr:hover td {
            background-color: var(--azul-claro);
        }

        .badge-estado {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 700;
            background-color: var(--azul-claro);
            color: var(--azul-fuerte);
            border: 1px solid var(--borde-azul);
        }
    </style>
</head>
<body>

<header class="encabezado">
    <h1>Sistema de Gestión de Pedidos — Estuchado de Azúcar Gloria</h1>
    <p>Registro de especificaciones y control de estatus</p>
</header>

<main class="contenedor">

    <% if (mensaje != null) { %>
        <div class="alerta-ok"><%= mensaje %></div>
    <% } %>

    <% if (error != null) { %>
        <div class="alerta-error"><%= error %></div>
    <% } %>

    <section class="tarjeta">
        <h2 class="tarjeta-titulo">Registrar nuevo pedido</h2>
        <form action="<%= request.getContextPath() %>/pedidos" method="post">
            <input type="hidden" name="accion" value="registrar">

            <div class="form-grid">
                <div class="campo">
                    <label for="codigo">Código de pedido</label>
                    <input id="codigo" type="text" name="codigo" placeholder="Ej. PED-003" required>
                </div>

                <div class="campo">
                    <label for="cliente">Cliente / Área</label>
                    <input id="cliente" type="text" name="cliente" placeholder="Ej. Planta Norte" required>
                </div>

                <div class="campo">
                    <label for="presentacionEstuche">Presentación del estuche</label>
                    <input id="presentacionEstuche" type="text" name="presentacionEstuche" placeholder="Ej. Estuche 500g" required>
                </div>

                <div class="campo">
                    <label for="cantidadEstuches">Cantidad de estuches</label>
                    <input id="cantidadEstuches" type="number" name="cantidadEstuches" min="1" placeholder="Ej. 200" required>
                </div>

                <div class="campo campo-completo">
                    <label for="especificaciones">Especificaciones del pedido</label>
                    <textarea id="especificaciones" name="especificaciones" placeholder="Ej. Sellado térmico, código de lote visible, empaque en caja master..."></textarea>
                </div>
            </div>

            <div class="pie-form">
                <button type="submit" class="btn-primario">Guardar pedido</button>
            </div>
        </form>
    </section>

    <section class="tarjeta">
        <div class="barra-resumen">
            <h2 class="tarjeta-titulo" style="margin: 0; border: none; padding: 0;">Pedidos registrados</h2>
            <span class="pill-pendientes">
                Pendientes: <%= pendientesCount != null ? pendientesCount : 0 %>
            </span>
        </div>

        <div class="tabla-wrap">
            <table>
                <thead>
                    <tr>
                        <th>Código</th>
                        <th>Cliente / Área</th>
                        <th>Presentación</th>
                        <th>Cantidad</th>
                        <th>Especificaciones</th>
                        <th>Estatus</th>
                        <th>Acción</th>
                    </tr>
                </thead>
                <tbody>
                <% for (Pedido p : pedidos) { %>
                    <tr>
                        <td><strong><%= p.getCodigo() %></strong></td>
                        <td><%= p.getCliente() %></td>
                        <td><%= p.getPresentacionEstuche() %></td>
                        <td><%= p.getCantidadEstuches() %></td>
                        <td><%= p.getEspecificaciones() %></td>
                        <td><span class="badge-estado"><%= p.getEstado() %></span></td>
                        <td>
                            <a class="btn-accion" href="<%= request.getContextPath() %>/pedidos?vista=estatus&codigo=<%= p.getCodigo() %>">
                                Actualizar estatus
                            </a>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </section>

</main>
</body>
</html>