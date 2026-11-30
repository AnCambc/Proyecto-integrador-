package com.gloria.azucarillos.service;

import com.gloria.azucarillos.model.PedidoAzucarillo;
import org.junit.jupiter.api.Test;
import java.time.LocalDate;
import static org.junit.jupiter.api.Assertions.*;

class PedidoServiceTest {

    private final PedidoService service = new PedidoService();

    @Test
    void validarPedidoPersonalizadoValido() {
        PedidoAzucarillo pedido = new PedidoAzucarillo(
                1, "Cafetería Roma", "Mascabado", "Sobre rectangular blanco",
                5000, LocalDate.now().plusDays(5)
        );
        assertTrue(service.validarPedido(pedido));
    }

    @Test
    void rechazarPedidoConCantidadInvalida() {
        PedidoAzucarillo pedido = new PedidoAzucarillo(
                2, "Hotel Centro", "Refinada", "Sobre cuadrado kraft",
                0, LocalDate.now().plusDays(3)
        );
        assertFalse(service.validarPedido(pedido));
    }

    @Test
    void transicionEstadosEstuchadoCorrecta() {
        PedidoAzucarillo pedido = new PedidoAzucarillo(
                3, "Restaurante El Patio", "Morena", "Estuche personalizado logo",
                2500, LocalDate.now().plusDays(4)
        );
        service.avanzarEstado(pedido);
        assertEquals(PedidoAzucarillo.Estado.EN_ESTUCHADO, pedido.getEstado());

        service.avanzarEstado(pedido);
        assertEquals(PedidoAzucarillo.Estado.LISTO_ENTREGADO, pedido.getEstado());
    }
}
