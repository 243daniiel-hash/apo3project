package servlets;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.util.*;

@WebServlet("/AdminCultivoServlet")
public class AdminCultivo extends HttpServlet {

    private static final String ARCHIVO_CULTIVOS = "cultivos.txt";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String cedulaBuscar = request.getParameter("cedula");

        String rutaBase = getServletContext().getRealPath("/");
        String rutaArchivoCultivos = rutaBase + ARCHIVO_CULTIVOS;

        List<String[]> cultivos = new ArrayList<>();

        File archivo = new File(rutaArchivoCultivos);
        if (archivo.exists()) {
            try (BufferedReader br = new BufferedReader(new FileReader(archivo))) {
                String linea;
                while ((linea = br.readLine()) != null) {
                    String[] datos = linea.split("\\|");
                    
                    if (cedulaBuscar == null || cedulaBuscar.isEmpty() || datos[6].equals(cedulaBuscar)) {
                        cultivos.add(datos);
                    }
                }
            }
        }

        request.setAttribute("cultivos", cultivos);
        request.setAttribute("cedulaBuscar", cedulaBuscar);
        request.getRequestDispatcher("adminCultivos.jsp").forward(request, response);
    }
}
