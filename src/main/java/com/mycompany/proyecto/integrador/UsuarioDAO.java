package com.mycompany.proyecto.integrador;



import com.mycompany.proyecto.integrador.ConexionBD;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UsuarioDAO {

    public boolean validarCredenciales(String usuario, String contrasena) {
        String sql = "SELECT 1 FROM usuarios WHERE usuario = ? AND contrasena = ?";
        try (Connection conn = ConexionBD.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, usuario.trim());
            ps.setString(2, contrasena);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            throw new IllegalStateException("Error al validar usuario en MySQL: " + e.getMessage(), e);
        }
    }

    public boolean existeUsuario(String usuario) {
        String sql = "SELECT 1 FROM usuarios WHERE usuario = ?";
        try (Connection conn = ConexionBD.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, usuario.trim());
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            throw new IllegalStateException("Error al consultar usuario en MySQL: " + e.getMessage(), e);
        }
    }

    public void registrarUsuario(String usuario, String contrasena) {
        String sql = "INSERT INTO usuarios (usuario, contrasena) VALUES (?, ?)";
        try (Connection conn = ConexionBD.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, usuario.trim());
            ps.setString(2, contrasena);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new IllegalStateException("Error al registrar usuario en MySQL: " + e.getMessage(), e);
        }
    }
}