/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;


public class Usuario {
    private String nombre;
    private String cedula;
    private int edad;
    private String clave;

    public Usuario(String nombre, String cedula, int edad, String clave) {
        this.nombre = nombre;
        this.cedula = cedula;
        this.edad = edad;
        this.clave = clave;
    }
    
    public String getNombre() {
        return nombre;
    }

    public String getCedula() {
        return cedula;
    }

    public int getEdad() {
        return edad;
    }

    public String getClave() {
        return clave;
    }
    
}
