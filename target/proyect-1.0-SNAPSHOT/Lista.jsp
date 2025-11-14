<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.io.*, java.util.*, javax.servlet.http.*, Modelo.DatoUsuario" %>
<%@ page import="javax.servlet.ServletContext" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Mis Cultivos</title>
    <style>
        body { 
            font-family: Arial, sans-serif; 
            background: #f5f7fa; 
            padding: 30px; 
        }
        .container { 
            max-width: 1200px; 
            margin: auto; 
            background: white; 
            padding: 25px; 
            border-radius: 10px; 
            box-shadow: 0 8px 20px rgba(0,0,0,0.1); 
        }
        h1 { 
            color: #2c7a7b; 
            border-bottom: 2px solid #2c7a7b; 
            padding-bottom: 5px; 
        }
        table { 
            width: 100%; 
            border-collapse: collapse; 
            margin-top: 20px; 
            box-shadow: 0 2px 5px rgba(0,0,0,0.1); 
        }
        th, td { 
            padding: 12px; 
            border-bottom: 1px solid #e0e0e0; 
            text-align: left; 
        }
        th { 
            background: #2c7a7b; 
            color: white; 
            text-transform: uppercase; 
            font-size: 0.9em; 
        }
        tr:nth-child(even) { 
            background-color: #f9f9f9; 
        }
        .no-data { 
            text-align:center; 
            color: #cc3300; 
            padding: 30px; 
            background-color: #ffe0e0; 
            border-radius: 5px; 
        }
        .botones {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 30px;
        }
        .boton {
            background-color: #2c7a7b;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 6px;
            font-size: 15px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .boton:hover {
            background-color: #276566;
        }
        .boton.secundario {
            background-color: #555;
        }
        .boton.secundario:hover {
            background-color: #333;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>🌱 Mis Cultivos</h1>

<%
    final String RUTA_ARCHIVO_PERSISTENTE = (String) application.getAttribute("ARCHIVO_CULTIVOS_RUTA");
    if (RUTA_ARCHIVO_PERSISTENTE == null) {
        out.println("<p class='no-data' style='background:yellow;'>ATENCIÓN: Ruta de archivo no configurada correctamente. Los datos pueden perderse.</p>");
    }
    final String RUTA_USADA = RUTA_ARCHIVO_PERSISTENTE != null ? RUTA_ARCHIVO_PERSISTENTE : application.getRealPath("cultivos.txt");

    if (session == null) {
%>
    <p class="no-data">No tienes una sesión activa. <a href="login.jsp">Inicia sesión</a>.</p>
<%
    } else {
        DatoUsuario datos = (DatoUsuario) session.getAttribute("datosPersonales");
        String cedulaUsuario = (datos != null) ? datos.getNumeroIdentificacion() : null;

        File archivo = new File(RUTA_USADA);

        if (cedulaUsuario == null) {
%>
    <p class="no-data">No se pudo obtener la cédula del usuario para filtrar los cultivos.</p>
<%
        } else if (!archivo.exists() || archivo.length() == 0) {
%>
    <p class="no-data">No tienes cultivos registrados todavía.</p>
<%
        } else {
            List<String[]> lista = new ArrayList<>();
            try (BufferedReader br = new BufferedReader(new FileReader(archivo))) {
                String linea;
                while ((linea = br.readLine()) != null) {
                    String[] campos = linea.split("\\|");
                    if (campos.length >= 10 && campos[6].equals(cedulaUsuario)) { 
                        lista.add(campos);
                    }
                }
            } catch (Exception e) {
                out.println("<p style='color:red;'>Error leyendo cultivos: " + e.getMessage() + "</p>");
            }

            if (lista.isEmpty()) {
%>
    <p class="no-data">No se encontraron cultivos asociados a la cédula: <strong><%= cedulaUsuario %></strong>.</p>
<%
            } else {
%>
    <table>
        <tr>
            <th>Fecha</th>
            <th>Planta</th>
            <th>Tipo</th>
            <th>Zona</th>
            <th>Municipio</th>
            <th>Cliente</th>
            <th>Cédula</th>
            <th>Edad</th>
            <th>Dirección</th>
            <th>Membresía</th>
        </tr>
<%
                for (String[] datosLinea : lista) {
%>
        <tr>
            <td><%= datosLinea[0] %></td>
            <td><%= datosLinea[1] %></td>
            <td><%= datosLinea[2] %></td>
            <td><%= datosLinea[3] %></td>
            <td><%= datosLinea[4] %></td>
            <td><%= datosLinea[5] %></td>
            <td><%= datosLinea[6] %></td>
            <td><%= datosLinea[7] %></td>
            <td><%= datosLinea[8] %></td>
            <td><%= datosLinea[9] %></td>
        </tr>
<%
                }
%>
    </table>

    <!-- 🔘 Botones -->
    <div class="botones">
        <button class="boton" onclick="window.location.href='registroCultivo.jsp'">Registrar otro cultivo</button>
        <button class="boton secundario" onclick="window.location.href='principal.jsp'">Volver al inicio</button>
    </div>

<%
            } 
        } 
    } 
%>
</div>
</body>
</html>
