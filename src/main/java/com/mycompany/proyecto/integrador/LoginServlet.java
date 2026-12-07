package com.mycompany.proyecto.integrador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {

    private static final String USUARIO_VALIDO = "gloria";
    private static final String CONTRASENA_VALIDA = "1234";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accion = request.getParameter("accion");
        if ("logout".equals(accion)) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("usuarioLogueado") != null) {
            response.sendRedirect(request.getContextPath() + "/pedidos");
            return;
        }

        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String usuario = request.getParameter("usuario");
        String contrasena = request.getParameter("contrasena");

        if (usuario != null && contrasena != null
                && USUARIO_VALIDO.equals(usuario.trim())
                && CONTRASENA_VALIDA.equals(contrasena)) {
            HttpSession session = request.getSession(true);
            session.setAttribute("usuarioLogueado", usuario.trim());
            response.sendRedirect(request.getContextPath() + "/pedidos");
            return;
        }

        request.setAttribute("error", "Usuario o contraseña incorrectos.");
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }
}