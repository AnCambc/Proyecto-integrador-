package com.mycompany.proyecto.integrador;

import java.util.Objects;

public class Pedido {

    private String codigo;
    private String cliente;
    private String presentacionEstuche;
    private int cantidadEstuches;
    private String especificaciones;
    private EstadoPedido estado;

    public Pedido(String codigo, String cliente, String presentacionEstuche, int cantidadEstuches, String especificaciones) {
        if (codigo == null || codigo.isBlank()) {
            throw new IllegalArgumentException("El código del pedido es obligatorio.");
        }
        if (cliente == null || cliente.isBlank()) {
            throw new IllegalArgumentException("El cliente o área solicitante es obligatorio.");
        }
        if (presentacionEstuche == null || presentacionEstuche.isBlank()) {
            throw new IllegalArgumentException("La presentación del estuche es obligatoria.");
        }
        if (cantidadEstuches <= 0) {
            throw new IllegalArgumentException("La cantidad de estuches debe ser mayor a cero.");
        }

        this.codigo = codigo.trim();
        this.cliente = cliente.trim();
        this.presentacionEstuche = presentacionEstuche.trim();
        this.cantidadEstuches = cantidadEstuches;
        this.especificaciones = (especificaciones == null || especificaciones.isBlank())
                ? "Estándar"
                : especificaciones.trim();
        this.estado = EstadoPedido.REGISTRADO;
    }

    public String getCodigo() {
        return codigo;
    }

    public String getCliente() {
        return cliente;
    }

    public String getPresentacionEstuche() {
        return presentacionEstuche;
    }

    public int getCantidadEstuches() {
        return cantidadEstuches;
    }

    public String getEspecificaciones() {
        return especificaciones;
    }

    public EstadoPedido getEstado() {
        return estado;
    }

    public void setEstado(EstadoPedido estado) {
        this.estado = Objects.requireNonNull(estado, "El estado no puede ser nulo.");
    }

    @Override
    public String toString() {
        return "Pedido{" +
                "codigo='" + codigo + '\'' +
                ", cliente='" + cliente + '\'' +
                ", presentacionEstuche='" + presentacionEstuche + '\'' +
                ", cantidadEstuches=" + cantidadEstuches +
                ", especificaciones='" + especificaciones + '\'' +
                ", estado=" + estado +
                '}';
    }
}