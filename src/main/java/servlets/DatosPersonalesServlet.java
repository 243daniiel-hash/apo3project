/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import Modelo.DatoUsuario;

@WebServlet(name = "DatosPersonalesServlet", urlPatterns = {"/DatosPersonalesServlet"})
public class DatosPersonalesServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        String nombre = request.getParameter("nombreCompleto");
        String edadStr = request.getParameter("edad");
        String numeroIdentificacion = request.getParameter("cedulaIdentidad");
        String direccion = request.getParameter("residenciaActual");
        
        if (nombre == null || nombre.trim().isEmpty() ||
            edadStr == null || edadStr.trim().isEmpty() ||
            numeroIdentificacion == null || numeroIdentificacion.trim().isEmpty() ||
            direccion == null || direccion.trim().isEmpty()) {
            response.sendRedirect("ingresoDatos.jsp?error=campos");
            return;
        }
        
        int edad = 0;
        try {
            edad = Integer.parseInt(edadStr.trim());
            if (edad < 18 || edad > 120) {
                response.sendRedirect("ingresoDatos.jsp?error=edad");
                return;
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("ingresoDatos.jsp?error=formato");
            return;
        }
        
        if (!numeroIdentificacion.matches("\\d+")) {
            response.sendRedirect("ingresoDatos.jsp?error=formato");
            return;
        }
        
        DatoUsuario datosPersonales = new DatoUsuario();
        datosPersonales.setNombre(nombre.trim());
        datosPersonales.setEdad(edad);
        datosPersonales.setNumeroIdentificacion(numeroIdentificacion.trim());
        datosPersonales.setDireccion(direccion.trim());
        
        HttpSession session = request.getSession();
        session.setAttribute("datosPersonales", datosPersonales);
        
        response.sendRedirect("registroCultivo.jsp");
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("ingresoDatos.jsp");
    }
}