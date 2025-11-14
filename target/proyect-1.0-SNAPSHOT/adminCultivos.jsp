<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Panel del Administrador - Cultivos</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"> 
    
    <style>
        :root {
            --primary-color: #2c3e50;
            --secondary-color: #1e8449;
            --light-bg: #ecf0f1;
            --border-color: #bdc3c7;
        }

        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            margin: 0; 
            padding: 30px; 
            background: var(--light-bg); 
            color: var(--primary-color);
        }
        
        h1 { 
            color: var(--primary-color); 
            border-bottom: 4px solid var(--secondary-color);
            padding-bottom: 10px;
            margin-bottom: 25px;
            display: inline-block;
        }

        /* BOTÓN VOLVER */
        .back-btn {
            float: right;
            margin-top: 10px;
            background-color: #7f8c8d;
            color: white;
            padding: 10px 18px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s;
        }

        .back-btn:hover {
            background-color: #636e72;
        }

        .search-container {
            background-color: white;
            padding: 15px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
            display: flex;
            gap: 10px;
            align-items: center;
        }
        
        .search-container label {
            font-weight: bold;
            color: var(--primary-color);
        }

        .search-container input[type="text"] {
            padding: 8px 12px;
            border: 1px solid var(--border-color);
            border-radius: 4px;
            flex-grow: 1;
            max-width: 300px;
        }
        
        .search-container button, .search-container a {
            padding: 8px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            font-weight: bold;
            transition: background-color 0.3s;
        }
        
        .search-container button {
            background-color: var(--secondary-color);
            color: white;
        }
        
        .search-container button:hover {
            background-color: #156535;
        }
        
        .search-container a {
            background-color: #95a5a6; 
            color: white;
        }
        
        .search-container a:hover {
            background-color: #7f8c8d;
        }

        table { 
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
            overflow: hidden;
        }
        
        th, td { 
            border: none;
            padding: 12px 15px; 
            text-align: left;
            border-bottom: 1px solid #ecf0f1;
        }
        
        th { 
            background: var(--primary-color);
            color: white;
            text-transform: uppercase;
            font-size: 0.85em;
            letter-spacing: 0.05em;
            font-weight: 600;
        }

        tr:nth-child(even) {
            background-color: #f7f7f7;
        }
        
        tr:hover {
            background-color: #eaf2f8;
        }
        
        .message {
            padding: 15px;
            background-color: #fceceb;
            color: #c0392b;
            border: 1px solid #e74c3c;
            border-radius: 5px;
            margin-top: 20px;
        }
    </style>
</head>

<body>

    <!-- BOTÓN VOLVER AL INICIO -->
    <a href="login.jsp" class="back-btn">← Volver al inicio</a>

    <h1>🌿 Panel de Cultivos (Administrador)</h1> 

    <form action="AdminCultivoServlet" method="get" class="search-container">
        <label for="cedula">Buscar por Cédula:</label>
        <input type="text" id="cedula" name="cedula"
               value="<%= request.getAttribute("cedulaBuscar") != null ? request.getAttribute("cedulaBuscar") : "" %>">
        <button type="submit">🔍 Buscar</button>
        <a href="AdminCultivoServlet">Ver todos</a>
    </form>

    <%
        List<String[]> cultivos = (List<String[]>) request.getAttribute("cultivos");

        if (cultivos == null || cultivos.isEmpty()) {
    %>
        <p class="message">No se encontraron cultivos.</p>
    <%
        } else {
    %>
        <table>
            <thead>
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
            </thead>
            <tbody>
    <%
            for (String[] datos : cultivos) {
                if (datos == null || datos.length < 10) continue;
    %>
                <tr>
                    <td><%= datos[0] %></td>
                    <td><%= datos[1] %></td>
                    <td><%= datos[2] %></td>
                    <td><%= datos[3] %></td>
                    <td><%= datos[4] %></td>
                    <td><%= datos[5] %></td>
                    <td><%= datos[6] %></td>
                    <td><%= datos[7] %></td>
                    <td><%= datos[8] %></td>
                    <td><%= datos[9] %></td>
                </tr>
    <%
            }
    %>
            </tbody>
        </table>
    <%
        }
    %>

</body>
</html>
