package Modelo;

import java.util.Date;

public class Cultivo {
    private int idCultivo;
    private Date fechaSiembra;
    private String nombrePlanta;
    private String tipoCultivo;
    private String zona;
    private String municipio;
    private String nombreCliente;
    private String direccionCliente;
    private boolean tieneMembresia;
    
    public Cultivo() {
    }

    public Cultivo(int idCultivo, Date fechaSiembra, String nombrePlanta, String tipoCultivo, 
                   String zona, String municipio, String nombreCliente, String direccionCliente, 
                   boolean tieneMembresia) {
        this.idCultivo = idCultivo;
        this.fechaSiembra = fechaSiembra;
        this.nombrePlanta = nombrePlanta;
        this.tipoCultivo = tipoCultivo;
        this.zona = zona;
        this.municipio = municipio;
        this.nombreCliente = nombreCliente;
        this.direccionCliente = direccionCliente;
        this.tieneMembresia = tieneMembresia;
    }
    
    public int getIdCultivo() {
        return idCultivo;
    }

    public void setIdCultivo(int idCultivo) {
        this.idCultivo = idCultivo;
    }

    public Date getFechaSiembra() {
        return fechaSiembra;
    }

    public void setFechaSiembra(Date fechaSiembra) {
        this.fechaSiembra = fechaSiembra;
    }

    public String getNombrePlanta() {
        return nombrePlanta;
    }

    public void setNombrePlanta(String nombrePlanta) {
        this.nombrePlanta = nombrePlanta;
    }

    public String getTipoCultivo() {
        return tipoCultivo;
    }

    public void setTipoCultivo(String tipoCultivo) {
        this.tipoCultivo = tipoCultivo;
    }

    public String getZona() {
        return zona;
    }

    public void setZona(String zona) {
        this.zona = zona;
    }

    public String getMunicipio() {
        return municipio;
    }

    public void setMunicipio(String municipio) {
        this.municipio = municipio;
    }

    public String getNombreCliente() {
        return nombreCliente;
    }

    public void setNombreCliente(String nombreCliente) {
        this.nombreCliente = nombreCliente;
    }

    public String getDireccionCliente() {
        return direccionCliente;
    }

    public void setDireccionCliente(String direccionCliente) {
        this.direccionCliente = direccionCliente;
    }

    public boolean isTieneMembresia() {
        return tieneMembresia;
    }

    public void setTieneMembresia(boolean tieneMembresia) {
        this.tieneMembresia = tieneMembresia;
    }
}