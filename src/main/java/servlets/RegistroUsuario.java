/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.annotation.WebServlet;

import Modelo.Usuario;
import Modelo.GestionarUsuario;

@WebServlet(name = "RegistroUsuario", urlPatterns = {"/RegistroUsuario"})
public class RegistroUsuario extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String nombre = request.getParameter("nombre");
        String cedula = request.getParameter("cedula");
        String clave = request.getParameter("clave");
        String edadS = request.getParameter("edad");
        int edad = 0;

        if (nombre == null || nombre.isEmpty() || cedula == null || cedula.isEmpty()
                || clave == null || clave.isEmpty() || edadS == null || edadS.isEmpty()) {
            response.sendRedirect("registroUsuario.jsp?error=incompleto");
            return;
        }

        try {
            edad = Integer.parseInt(edadS);
            if (edad <= 0) {
                response.sendRedirect("registroUsuario.jsp?error=edad_invalida");
                return;
            }
        } catch (NumberFormatException e) {

            response.sendRedirect("registroUsuario.jsp?error=edad_no_numerica");
            return;
        }
        Usuario nuevoUsuario = new Usuario(nombre, cedula, edad, clave);
        GestionarUsuario gestor = new GestionarUsuario();
        
        String loginUsers = "usuarios.txt";
        
        String rutaBase = getServletContext().getRealPath("/");
        String rutaArchivoUsuarios = rutaBase + loginUsers;

        System.out.println("Ruta del archivo de usuarios: " + rutaArchivoUsuarios);
        
        try {
            if (gestor.registrarUsuario(nuevoUsuario, rutaArchivoUsuarios)) {
                response.sendRedirect("registroUsuarioExitoso.jsp");
            } else {
                response.sendRedirect("registroUsuario.jsp?error=bd_fallo");
            }
        } catch (Exception error) {
            error.printStackTrace();
            response.sendRedirect("error.jsp?mensaje=Error interno del servidor.");
        }

    }
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.sendRedirect("registroUsuario.jsp");
    }

    @Override
    public String getServletInfo() {
        return "Servlet para registro de usuarios";
    }
}

