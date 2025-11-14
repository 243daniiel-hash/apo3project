/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

import java.io.BufferedReader;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.io.PrintWriter;

/**
 *
 * @author Asus VivoBook
 */
public class GestionarUsuario {

    public boolean registrarUsuario(Usuario user, String rutaArchivo) {
        try (PrintWriter escritor = new PrintWriter(new FileWriter(rutaArchivo, true))) {
            String datosUsuario = String.format("%s;%s;%d;%s",
                    user.getNombre(), user.getCedula(), user.getEdad(), user.getClave());

            escritor.println(datosUsuario);
            return true; 
        } catch (IOException e) {
            System.err.println("Error al escribir en el archivo de usuarios: " + e.getMessage());
            return false; 
        }
    }

    public boolean validarLogin(String usuarioOcedula, String clave, String rutaArchivo) {
        boolean encontrado = false;

  
        String cedulaIngresada = usuarioOcedula.trim();
        String claveIngresada = clave.trim();

        try (BufferedReader lector = new BufferedReader(new FileReader(rutaArchivo))) {
            String linea;

            while ((linea = lector.readLine()) != null) {
                String[] partes = linea.split(";");

                if (partes.length >= 4) {

                    String cedulaGuardada = partes[1].trim();
                    String claveGuardada = partes[3].trim();

                    if (cedulaGuardada.equals(cedulaIngresada) && claveGuardada.equals(claveIngresada)) {
                        encontrado = true;
                        break; 
                    }
                }
            }
        } catch (IOException e) {
            System.err.println("Error al leer el archivo de usuarios: " + e.getMessage());
        }
        return encontrado;
    }
}
