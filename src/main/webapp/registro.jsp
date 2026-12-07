<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Crear Cuenta - Estuchado de Azúcar Gloria</title>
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
            min-height: 100vh;
            display: flex;
            flex-direction: column;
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

        .registro-wrap {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px 16px;
        }

        .tarjeta-registro {
            width: 100%;
            max-width: 430px;
            background-color: var(--blanco);
            border: 1px solid var(--borde-azul);
            border-radius: 10px;
            padding: 24px;
            box-shadow: 0 3px 10px rgba(11, 57, 117, 0.08);
        }

        .tarjeta-registro h2 {
            margin: 0 0 16px;
            font-size: 18px;
            font-weight: 700;
            color: var(--azul-fuerte);
            border-bottom: 1px solid var(--azul-claro);
            padding-bottom: 8px;
        }

        .campo {
            display: flex;
            flex-direction: column;
            gap: 5px;
            margin-bottom: 14px;
        }

        label {
            font-size: 13px;
            font-weight: 700;
            color: var(--azul-fuerte);
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid var(--borde-azul);
            border-radius: 7px;
            background-color: var(--blanco);
            color: var(--texto-principal);
            font-family: var(--fuente);
            font-size: 14px;
        }

        input[type="text"]:focus,
        input[type="password"]:focus {
            outline: none;
            border-color: var(--azul-rey);
            box-shadow: 0 0 0 3px rgba(21, 87, 168, 0.14);
        }

        .btn-registro {
            width: 100%;
            background-color: var(--azul-fuerte);
            color: var(--blanco);
            border: none;
            border-radius: 7px;
            padding: 11px 16px;
            font-family: var(--fuente);
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            margin-top: 4px;
        }

        .btn-registro:hover {
            background-color: var(--azul-rey);
        }

        .alerta-error {
            background-color: #fff5f5;
            color: #991b1b;
            border: 1px solid #fecaca;
            border-left: 5px solid #dc2626;
            padding: 10px 13px;
            border-radius: 7px;
            margin-bottom: 14px;
            font-size: 13px;
            font-weight: 600;
        }

        .pie-enlace {
            margin-top: 14px;
            text-align: center;
            font-size: 13px;
        }

        .pie-enlace a {
            color: var(--azul-rey);
            font-weight: 700;
            text-decoration: none;
        }

        .pie-enlace a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<header class="encabezado">
    <h1>Sistema de Gestión de Pedidos — Estuchado de Azúcar Gloria</h1>
    <p>Registro de nuevo usuario</p>
</header>

<main class="registro-wrap">
    <section class="tarjeta-registro">
        <h2>Registrarse</h2>

        <% if (error != null) { %>
            <div class="alerta-error"><%= error %></div>
        <% } %>

        <form action="<%= request.getContextPath() %>/registro" method="post">
            <div class="campo">
                <label for="usuario">Usuario</label>
                <input id="usuario" type="text" name="usuario" placeholder="Elige un usuario" required>
            </div>

            <div class="campo">
                <label for="contrasena">Contraseña</label>
                <input id="contrasena" type="password" name="contrasena" placeholder="Crea una contraseña" required>
            </div>

            <div class="campo">
                <label for="confirmarContrasena">Confirmar contraseña</label>
                <input id="confirmarContrasena" type="password" name="confirmarContrasena" placeholder="Repite la contraseña" required>
            </div>

            <button type="submit" class="btn-registro">Registrarme</button>
        </form>

        <div class="pie-enlace">
            ¿Ya tienes cuenta? <a href="<%= request.getContextPath() %>/login">Inicia sesión aquí</a>
        </div>
    </section>
</main>

</body>
</html>