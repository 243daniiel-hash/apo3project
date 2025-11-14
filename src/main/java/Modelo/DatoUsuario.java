/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

public class DatoUsuario {
    private int id;
    private String nombre;
    private int edad;
    private String numeroIdentificacion;
    private String direccion;
    

    public DatoUsuario() {
    }

    public DatoUsuario(String nombre, int edad, String numeroIdentificacion, String direccion) {
        this.nombre = nombre;
        this.edad = edad;
        this.numeroIdentificacion = numeroIdentificacion;
        this.direccion = direccion;
    }

    public DatoUsuario(int id, String nombre, int edad, String numeroIdentificacion, String direccion) {
        this.id = id;
        this.nombre = nombre;
        this.edad = edad;
        this.numeroIdentificacion = numeroIdentificacion;
        this.direccion = direccion;
    }
    
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public String getNombre() {
        return nombre;
    }
    
    public void setNombre(String nombre) {
        this.nombre = nombre;
    }
    
    public int getEdad() {
        return edad;
    }
    
    public void setEdad(int edad) {
        this.edad = edad;
    }
    
    public String getNumeroIdentificacion() {
        return numeroIdentificacion;
    }
    
    public void setNumeroIdentificacion(String numeroIdentificacion) {
        this.numeroIdentificacion = numeroIdentificacion;
    }
    
    public String getDireccion() {
        return direccion;
    }
    
    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }
    
    public String getInformacionCompleta() {
        return String.format("Nombre: %s, Edad: %d años, Identificación: %s, Dirección: %s",
                nombre, edad, numeroIdentificacion, direccion);
    }
    
    @Override
    public String toString() {
        return "DatoUsuario{" +
                "id=" + id +
                ", nombre='" + nombre + '\'' +
                ", edad=" + edad +
                ", numeroIdentificacion='" + numeroIdentificacion + '\'' +
                ", direccion='" + direccion + '\'' +
                '}';
    }

    public boolean validarDatosCompletos() {
        throw new UnsupportedOperationException("Not supported yet.");
    }
}
