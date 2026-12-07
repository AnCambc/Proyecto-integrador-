<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Iniciar Sesión - Estuchado de Azúcar Gloria</title>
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

        .login-wrap {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px 16px;
        }

        .tarjeta-login {
            width: 100%;
            max-width: 420px;
            background-color: var(--blanco);
            border: 1px solid var(--borde-azul);
            border-radius: 10px;
            padding: 24px;
            box-shadow: 0 3px 10px rgba(11, 57, 117, 0.08);
        }

        .tarjeta-login h2 {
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

        .btn-login {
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

        .btn-login:hover {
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

        .enlace-registro {
            margin-top: 14px;
            text-align: center;
            font-size: 13px;
        }

        .enlace-registro a {
            color: var(--azul-fuerte);
            font-weight: 700;
            text-decoration: none;
        }

        .enlace-registro a:hover {
            text-decoration: underline;
        }

        .ayuda {
            margin-top: 14px;
            background-color: var(--azul-suave);
            border: 1px solid var(--borde-azul);
            border-radius: 7px;
            padding: 10px 12px;
            font-size: 12px;
            color: var(--texto-principal);
        }
    </style>
</head>
<body>

<header class="encabezado">
    <h1>Sistema de Gestión de Pedidos — Estuchado de Azúcar Gloria</h1>
    <p>Acceso al panel de control</p>
</header>

<main class="login-wrap">
    <section class="tarjeta-login">
        <h2>Iniciar sesión</h2>

        <% if (error != null) { %>
            <div class="alerta-error"><%= error %></div>
        <% } %>

        <form action="<%= request.getContextPath() %>/login" method="post">
            <div class="campo">
                <label for="usuario">Usuario</label>
                <input id="usuario" type="text" name="usuario" placeholder="Ingresa tu usuario" required>
            </div>

            <div class="campo">
                <label for="contrasena">Contraseña</label>
                <input id="contrasena" type="password" name="contrasena" placeholder="Ingresa tu contraseña" required>
            </div>

            <button type="submit" class="btn-login">Entrar</button>
        </form>

        <div class="enlace-registro">
            ¿No tienes cuenta? <a href="<%= request.getContextPath() %>/registro">Crear cuenta aquí</a>
        </div>

        <div class="ayuda">
            <strong>Demo:</strong> usuario <code>gloria</code> / contraseña <code>1234</code>
        </div>
    </section>
</main>

</body>
</html>