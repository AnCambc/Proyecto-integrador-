package com.mycompany.proyecto.integrador;

import java.io.IOException;
import java.util.Optional;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "PedidoServlet", urlPatterns = {"/pedidos"})
public class PedidoServlet extends HttpServlet {

    private PedidoService obtenerServicio(HttpServletRequest request) {
        HttpSession session = request.getSession(true);
        PedidoService service = (PedidoService) session.getAttribute("pedidoService");
        if (service == null) {
            service = new PedidoService();
            service.registrarPedido(
                    "PED-001",
                    "Planta Norte",
                    "Estuche 500g",
                    250,
                    "Sellado térmico y lote impreso"
            );
            service.registrarPedido(
                    "PED-002",
                    "Distribución Centro",
                    "Estuche 1kg",
                    120,
                    "Tarima reforzada y entrega matutina"
            );
            service.actualizarEstado("PED-002", EstadoPedido.EN_PROCESO);
            session.setAttribute("pedidoService", service);
        }
        return service;
    }

    private boolean estaAutenticado(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("usuarioLogueado") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return false;
        }
        return true;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!estaAutenticado(request, response)) {
            return;
        }

        request.setCharacterEncoding("UTF-8");
        PedidoService service = obtenerServicio(request);
        String vista = request.getParameter("vista");

        if ("estatus".equals(vista)) {
            String codigo = request.getParameter("codigo");
            Optional<Pedido> encontrado = service.buscarPorCodigo(codigo);
            if (encontrado.isEmpty()) {
                request.setAttribute("error", "No se encontró el pedido con código: " + codigo);
                request.setAttribute("pedidos", service.listarTodos());
                request.setAttribute("pendientesCount", service.listarPendientes().size());
                request.getRequestDispatcher("/index.jsp").forward(request, response);
                return;
            }
            request.setAttribute("pedido", encontrado.get());
            request.getRequestDispatcher("/actualizar-estado.jsp").forward(request, response);
            return;
        }

        request.setAttribute("pedidos", service.listarTodos());
        request.setAttribute("pendientesCount", service.listarPendientes().size());
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!estaAutenticado(request, response)) {
            return;
        }

        request.setCharacterEncoding("UTF-8");
        PedidoService service = obtenerServicio(request);
        String accion = request.getParameter("accion");

        try {
            if ("registrar".equals(accion)) {
                String codigo = request.getParameter("codigo");
                String cliente = request.getParameter("cliente");
                String presentacion = request.getParameter("presentacionEstuche");
                String cantidadTexto = request.getParameter("cantidadEstuches");
                String especificaciones = request.getParameter("especificaciones");

                if (cantidadTexto == null || cantidadTexto.isBlank()) {
                    throw new IllegalArgumentException("La cantidad de estuches es obligatoria.");
                }

                int cantidad = Integer.parseInt(cantidadTexto.trim());
                Pedido registrado = service.registrarPedido(codigo, cliente, presentacion, cantidad, especificaciones);

                request.setAttribute("pedidoRegistrado", registrado);
                request.setAttribute("mensaje", "Pedido " + registrado.getCodigo() + " registrado con éxito.");
                request.getRequestDispatcher("/pedido-registrado.jsp").forward(request, response);
                return;

            } else if ("actualizar".equals(accion)) {
                String codigo = request.getParameter("codigo");
                String estadoTexto = request.getParameter("estado");
                if (estadoTexto == null || estadoTexto.isBlank()) {
                    throw new IllegalArgumentException("Debes seleccionar un estatus válido.");
                }

                EstadoPedido nuevoEstado = EstadoPedido.valueOf(estadoTexto.trim());
                EstadoPedido anterior = service.buscarPorCodigo(codigo)
                        .map(Pedido::getEstado)
                        .orElse(nuevoEstado);

                Pedido actualizado = service.actualizarEstado(codigo, nuevoEstado);

                request.setAttribute("pedidoActualizado", actualizado);
                request.setAttribute("estadoAnterior", anterior);
                request.setAttribute(
                        "mensaje",
                        "Estatus del pedido " + actualizado.getCodigo() + " actualizado a " + actualizado.getEstado() + "."
                );
                request.getRequestDispatcher("/estatus-actualizado.jsp").forward(request, response);
                return;
            }
        } catch (NumberFormatException ex) {
            request.setAttribute("error", "La cantidad de estuches debe ser un número entero válido.");
        } catch (IllegalArgumentException | IllegalStateException ex) {
            request.setAttribute("error", ex.getMessage());
        }

        request.setAttribute("pedidos", service.listarTodos());
        request.setAttribute("pendientesCount", service.listarPendientes().size());
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}