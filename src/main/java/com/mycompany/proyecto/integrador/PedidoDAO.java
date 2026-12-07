package com.mycompany.proyecto.integrador;



import com.mycompany.proyecto.integrador.ConexionBD;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class PedidoDAO {

    public boolean existeCodigo(String codigo) {
        String sql = "SELECT 1 FROM pedidos WHERE codigo = ?";
        try (Connection conn = ConexionBD.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, codigo.trim());
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            throw new IllegalStateException("Error al consultar código en MySQL: " + e.getMessage(), e);
        }
    }

    public void insertar(Pedido pedido) {
        String sql = "INSERT INTO pedidos (codigo, cliente, presentacion_estuche, cantidad_estuches, especificaciones, estado) "
                   + "VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = ConexionBD.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, pedido.getCodigo());
            ps.setString(2, pedido.getCliente());
            ps.setString(3, pedido.getPresentacionEstuche());
            ps.setInt(4, pedido.getCantidadEstuches());
            ps.setString(5, pedido.getEspecificaciones());
            ps.setString(6, pedido.getEstado().name());
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new IllegalStateException("Error al guardar pedido en MySQL: " + e.getMessage(), e);
        }
    }

    public Optional<Pedido> buscarPorCodigo(String codigo) {
        String sql = "SELECT codigo, cliente, presentacion_estuche, cantidad_estuches, especificaciones, estado "
                   + "FROM pedidos WHERE codigo = ?";
        try (Connection conn = ConexionBD.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, codigo.trim());
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return Optional.of(mapearPedido(rs));
                }
                return Optional.empty();
            }
        } catch (SQLException e) {
            throw new IllegalStateException("Error al buscar pedido en MySQL: " + e.getMessage(), e);
        }
    }

    public List<Pedido> listarTodos() {
        String sql = "SELECT codigo, cliente, presentacion_estuche, cantidad_estuches, especificaciones, estado "
                   + "FROM pedidos";
        List<Pedido> lista = new ArrayList<>();
        try (Connection conn = ConexionBD.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(mapearPedido(rs));
            }
            return lista;
        } catch (SQLException e) {
            throw new IllegalStateException("Error al listar pedidos desde MySQL: " + e.getMessage(), e);
        }
    }

    public void actualizarEstado(String codigo, EstadoPedido nuevoEstado) {
        String sql = "UPDATE pedidos SET estado = ? WHERE codigo = ?";
        try (Connection conn = ConexionBD.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, nuevoEstado.name());
            ps.setString(2, codigo.trim());
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new IllegalStateException("Error al actualizar estatus en MySQL: " + e.getMessage(), e);
        }
    }

    private Pedido mapearPedido(ResultSet rs) throws SQLException {
        Pedido pedido = new Pedido(
                rs.getString("codigo"),
                rs.getString("cliente"),
                rs.getString("presentacion_estuche"),
                rs.getInt("cantidad_estuches"),
                rs.getString("especificaciones")
        );
        pedido.setEstado(EstadoPedido.valueOf(rs.getString("estado")));
        return pedido;
    }
}