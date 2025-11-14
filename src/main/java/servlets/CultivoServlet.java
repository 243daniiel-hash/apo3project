package servlets;

import Modelo.DatoUsuario;
import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/CultivoServlet")
public class CultivoServlet extends HttpServlet {

    private static final String ARCHIVO_CULTIVOS = "cultivos.txt"; 

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        
        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if (action == null) {
            response.sendRedirect("error.jsp?mensaje=Acción no especificada");
            return;
        }

        switch (action) {
            case "registrar":
                registrarCultivo(request, response);
                break;
            default:
                response.sendRedirect("error.jsp?mensaje=Acción no válida");
                break;
        }
    }

    private void registrarCultivo(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            
            String fechaSiembra = safeTrim(request.getParameter("fechaSiembra"));
            String nombrePlanta = safeTrim(request.getParameter("nombrePlanta"));
            String tipoCultivo = safeTrim(request.getParameter("tipoCultivo"));
            String zona = safeTrim(request.getParameter("zona"));
            String municipio = safeTrim(request.getParameter("municipio"));
            boolean tieneMembresia = request.getParameter("tieneMembresia") != null;

            
            if (isEmpty(fechaSiembra) || isEmpty(nombrePlanta) || isEmpty(tipoCultivo)) {
                response.sendRedirect("error.jsp?mensaje=Datos incompletos");
                return;
            }

            
            HttpSession session = request.getSession(false);
            if (session == null) {
                response.sendRedirect("login.jsp?error=sin_sesion");
                return;
            }

           
            DatoUsuario datos = (DatoUsuario) session.getAttribute("datosPersonales");

            
            String nombreCliente = null;
            String cedulaCliente = null;
            String edadCliente = "";
            String direccionCliente = "";

            if (datos != null) {
                nombreCliente = safeTrim(datos.getNombre());
                cedulaCliente = String.valueOf(datos.getNumeroIdentificacion());
                edadCliente = String.valueOf(datos.getEdad());
                direccionCliente = safeTrim(datos.getDireccion());
            } else {
                
                String usuarioSesion = (String) session.getAttribute("usuario");
                if (usuarioSesion == null) {
                    response.sendRedirect("login.jsp?error=sin_datos_usuario");
                    return;
                }
                
                nombreCliente = usuarioSesion;
                cedulaCliente = usuarioSesion; 
            }

            
            String rutaBase = getServletContext().getRealPath("/");
            if (!rutaBase.endsWith(File.separator)) {
                rutaBase = rutaBase + File.separator;
            }
            File archivo = new File(rutaBase + ARCHIVO_CULTIVOS);

            
            File carpeta = archivo.getParentFile();
            if (carpeta != null && !carpeta.exists()) {
                boolean ok = carpeta.mkdirs();
                if (!ok) {
                    
                    System.out.println("No se pudo crear carpeta: " + carpeta.getAbsolutePath());
                }
            }

            
            String linea = String.join("|",
                    fechaSiembra,
                    nombrePlanta,
                    tipoCultivo,
                    zona,
                    municipio,
                    safeNull(nombreCliente),
                    safeNull(cedulaCliente),
                    safeNull(edadCliente),
                    safeNull(direccionCliente),
                    (tieneMembresia ? "Sí" : "No")
            );

            synchronized (this) {
                try (BufferedWriter bw = new BufferedWriter(new OutputStreamWriter(
                        new FileOutputStream(archivo, true), "UTF-8"))) {
                    bw.write(linea);
                    bw.newLine();
                }
            }

            
            System.out.println("✅ Cultivo guardado en: " + archivo.getAbsolutePath());
            System.out.println("Línea guardada: " + linea);

            
            response.sendRedirect("Lista.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp?mensaje=" + encodeUrl(e.getMessage()));
        }
    }

    private static boolean isEmpty(String s) {
        return s == null || s.trim().isEmpty();
    }

    private static String safeTrim(String s) {
        return (s == null) ? "" : s.trim();
    }

    private static String safeNull(String s) {
        return (s == null) ? "" : s;
    }

    private static String encodeUrl(String text) {
        try {
            return java.net.URLEncoder.encode(text, "UTF-8");
        } catch (UnsupportedEncodingException ex) {
            return text;
        }
    }

    @Override
    public String getServletInfo() {
        return "Servlet para registrar cultivos (corregido)";
    }
}
