package com.mycompany.proyecto.integrador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "RegistroServlet", urlPatterns = {"/registro"})
public class RegistroServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/registro.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String usuario = request.getParameter("usuario");
        String contrasena = request.getParameter("contrasena");
        String confirmar = request.getParameter("confirmarContrasena");

        String usuarioLimpio = (usuario != null) ? usuario.trim() : "";
        request.setAttribute("usuarioPrevio", usuarioLimpio);

        if (usuarioLimpio.isEmpty() || contrasena == null || contrasena.isEmpty()) {
            request.setAttribute("error", "Completa el usuario y la contraseña.");
            request.getRequestDispatcher("/registro.jsp").forward(request, response);
            return;
        }

        if (!contrasena.equals(confirmar)) {
            request.setAttribute("error", "Las contraseñas no coinciden.");
            request.getRequestDispatcher("/registro.jsp").forward(request, response);
            return;
        }

        UsuarioDAO usuarioDAO = new UsuarioDAO();
        if (usuarioDAO.existeUsuario(usuarioLimpio)) {
            request.setAttribute("error", "Ese nombre de usuario ya está registrado.");
            request.getRequestDispatcher("/registro.jsp").forward(request, response);
            return;
        }

        usuarioDAO.registrarUsuario(usuarioLimpio, contrasena);

        HttpSession session = request.getSession(true);
        session.setAttribute("usuarioLogueado", usuarioLimpio);
        response.sendRedirect(request.getContextPath() + "/pedidos");
    }
}