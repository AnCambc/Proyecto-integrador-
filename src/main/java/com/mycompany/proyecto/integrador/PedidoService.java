package com.mycompany.proyecto.integrador;

import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

public class PedidoService {

    private final Map<String, Pedido> pedidosPorCodigo = new LinkedHashMap<>();

    public Pedido registrarPedido(String codigo, String cliente, String presentacionEstuche,
                                  int cantidadEstuches, String especificaciones) {
        Pedido nuevoPedido = new Pedido(codigo, cliente, presentacionEstuche, cantidadEstuches, especificaciones);
        if (pedidosPorCodigo.containsKey(nuevoPedido.getCodigo())) {
            throw new IllegalArgumentException("Ya existe un pedido registrado con el código: " + nuevoPedido.getCodigo());
        }
        pedidosPorCodigo.put(nuevoPedido.getCodigo(), nuevoPedido);
        return nuevoPedido;
    }

    public Optional<Pedido> buscarPorCodigo(String codigo) {
        if (codigo == null) {
            return Optional.empty();
        }
        return Optional.ofNullable(pedidosPorCodigo.get(codigo.trim()));
    }

    public List<Pedido> listarTodos() {
        return Collections.unmodifiableList(new ArrayList<>(pedidosPorCodigo.values()));
    }

    public List<Pedido> listarPendientes() {
        List<Pedido> pendientes = new ArrayList<>();
        for (Pedido pedido : pedidosPorCodigo.values()) {
            if (pedido.getEstado() == EstadoPedido.REGISTRADO || pedido.getEstado() == EstadoPedido.EN_PROCESO) {
                pendientes.add(pedido);
            }
        }
        return pendientes;
    }

    public Pedido actualizarEstado(String codigo, EstadoPedido nuevoEstado) {
        Pedido pedido = buscarPorCodigo(codigo)
                .orElseThrow(() -> new IllegalArgumentException("No se encontró el pedido con código: " + codigo));

        if (pedido.getEstado() == EstadoPedido.COMPLETADO && nuevoEstado != EstadoPedido.COMPLETADO) {
            throw new IllegalStateException("Un pedido COMPLETADO no puede regresarse a un estado anterior.");
        }

        pedido.setEstado(nuevoEstado);
        return pedido;
    }
}