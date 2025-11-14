package Modelo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import java.util.ArrayList;

public class GestionarCultivos {
    
    public boolean registrarCultivo(Cultivo cultivo) {
        String sql = "INSERT INTO Cultivos (fechaSiembra, nombrePlanta, tipoCultivo, zona, municipio, nombreCliente, direccionCliente, tieneMembresia) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = obtenerConexion();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            java.sql.Date fechaSQL = new java.sql.Date(cultivo.getFechaSiembra().getTime());
            ps.setDate(1, fechaSQL);
            ps.setString(2, cultivo.getNombrePlanta());
            ps.setString(3, cultivo.getTipoCultivo());
            ps.setString(4, cultivo.getZona());
            ps.setString(5, cultivo.getMunicipio());
            ps.setString(6, cultivo.getNombreCliente());
            ps.setString(7, cultivo.getDireccionCliente());
            ps.setBoolean(8, cultivo.isTieneMembresia());
            
            int filasAfectadas = ps.executeUpdate();
            return filasAfectadas > 0;
            
        } catch (SQLException e) {
            System.err.println("Error al registrar cultivo: " + e.getMessage());
            return false;
        }
    }

    public boolean editarCultivo(Cultivo cultivo) {
        return false; 
    }
    
    public boolean eliminarCultivo(int idCultivo) {
        return false; 
    }
    
    public List<Cultivo> listarCultivos() {
        return new ArrayList<>(); 
    }

    private Connection obtenerConexion() throws SQLException {

        return null;
        
    }
}