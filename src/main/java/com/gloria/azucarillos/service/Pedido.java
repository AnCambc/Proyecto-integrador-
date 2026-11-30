package com.gloria.azucarillos.service;

import com.gloria.azucarillos.model.PedidoAzucarillo;
import java.time.LocalDate;

public class PedidoService {

    public boolean validarPedido(PedidoAzucarillo pedido) {
        if (pedido == null) return false;
        if (pedido.getCliente() == null || pedido.getCliente().isBlank()) return false;
        if (pedido.getTipoAzucar() == null || pedido.getTipoAzucar().isBlank()) return false;
        if (pedido.getFormatoEstuche() == null || pedido.getFormatoEstuche().isBlank()) return false;
        if (pedido.getCantidadSobres() <= 0) return false;
        if (pedido.getFechaEntrega() == null || pedido.getFechaEntrega().isBefore(LocalDate.now())) {
            return false;
        }
        return true;
    }

    public void avanzarEstado(PedidoAzucarillo pedido) {
        if (pedido.getEstado() == PedidoAzucarillo.Estado.PENDIENTE) {
            pedido.setEstado(PedidoAzucarillo.Estado.EN_ESTUCHADO);
        } else if (pedido.getEstado() == PedidoAzucarillo.Estado.EN_ESTUCHADO) {
            pedido.setEstado(PedidoAzucarillo.Estado.LISTO_ENTREGADO);
        } else {
            throw new IllegalStateException("El pedido ya fue entregado y no puede avanzar más.");
        }
    }
}
