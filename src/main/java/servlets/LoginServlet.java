package servlets;

import Modelo.GestionarUsuario;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private static final String archivoUsuarios = "usuarios.txt";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String usuario = request.getParameter("usuario");
        String clave = request.getParameter("clave");

        
        String adminUsuario = "admin";
        String adminClave = "1234";

        if (usuario != null && clave != null) {
           
            if (usuario.equals(adminUsuario) && clave.equals(adminClave)) {
                request.getSession().setAttribute("usuario", "Administrador");
                response.sendRedirect("adminCultivos.jsp");
                return;
            }

            
            String rutaBase = getServletContext().getRealPath("/");
            String rutaArchivoUsuarios = rutaBase + archivoUsuarios;

            GestionarUsuario gestor = new GestionarUsuario();
            boolean loginExitoso = gestor.validarLogin(usuario, clave, rutaArchivoUsuarios);

            if (loginExitoso) {
                request.getSession().setAttribute("usuario", usuario);
                response.sendRedirect("principal.jsp");
            } else {
                
                response.sendRedirect("error.jsp");
            }
        } else {
            response.sendRedirect("login.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }
}

