/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

import java.util.ArrayList;
import java.util.List;

public class Register {

    private static List<Cultivo> cultivos = new ArrayList<>();

    public static void agregarCultivo(Cultivo c) {
        cultivos.add(c);
    }

    public static List<Cultivo> obtenerCultivos() {
        return cultivos;
    }

    public static void limpiarCultivos() {
        cultivos.clear();
    }
}
