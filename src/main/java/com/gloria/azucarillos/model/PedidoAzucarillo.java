package com.gloria.azucarillos.model;

import java.time.LocalDate;

public class PedidoAzucarillo {
    public enum Estado { PENDIENTE, EN_ESTUCHADO, LISTO_ENTREGADO }

    private int id;
    private String cliente;
    private String tipoAzucar;
    private String formatoEstuche;
    private int cantidadSobres;
    private LocalDate fechaEntrega;
    private Estado estado;

    public PedidoAzucarillo(int id, String cliente, String tipoAzucar,
                            String formatoEstuche, int cantidadSobres, LocalDate fechaEntrega) {
        this.id = id;
        this.cliente = cliente;
        this.tipoAzucar = tipoAzucar;
        this.formatoEstuche = formatoEstuche;
        this.cantidadSobres = cantidadSobres;
        this.fechaEntrega = fechaEntrega;
        this.estado = Estado.PENDIENTE;
    }

    public int getId() { return id; }
    public String getCliente() { return cliente; }
    public String getTipoAzucar() { return tipoAzucar; }
    public String getFormatoEstuche() { return formatoEstuche; }
    public int getCantidadSobres() { return cantidadSobres; }
    public LocalDate getFechaEntrega() { return fechaEntrega; }
    public Estado getEstado() { return estado; }
    public void setEstado(Estado estado) { this.estado = estado; }
}
