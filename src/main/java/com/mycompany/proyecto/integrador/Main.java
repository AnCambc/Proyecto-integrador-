package com.mycompany.proyecto.integrador;

public class Main {

    public static void main(String[] args) {
        PedidoService pedidoService = new PedidoService();

        System.out.println("=== Sistema de Gestión de Pedidos - Estuchado de Azúcar Gloria ===");

        pedidoService.registrarPedido(
                "PED-001",
                "Planta Norte",
                "Estuche 500g",
                250,
                "Sellado térmico y lote impreso"
        );
        pedidoService.registrarPedido(
                "PED-002",
                "Distribución Centro",
                "Estuche 1kg",
                120,
                "Tarima reforzada y entrega matutina"
        );

        pedidoService.actualizarEstado("PED-001", EstadoPedido.EN_PROCESO);
        pedidoService.actualizarEstado("PED-002", EstadoPedido.COMPLETADO);

        System.out.println("\n--- Pedidos pendientes (REGISTRADO / EN_PROCESO) ---");
        for (Pedido pedido : pedidoService.listarPendientes()) {
            System.out.println(pedido);
        }

        System.out.println("\n--- Todos los pedidos registrados ---");
        for (Pedido pedido : pedidoService.listarTodos()) {
            System.out.println(pedido);
        }
    }
}