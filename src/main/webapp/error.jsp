<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Error</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #f6dada, #f9e2e2);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .container {
            background: #ffffff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 450px;
            text-align: center;
        }

        h1 {
            color: #d32f2f;
            margin-bottom: 20px;
            font-size: 28px;
        }

        p {
            color: #555;
            font-size: 16px;
            margin-bottom: 30px;
        }

        a {
            display: inline-block;
            background: #2c7a7b;
            color: #fff;
            padding: 12px 24px;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            transition: background 0.3s ease;
        }

        a:hover {
            background: #256f6f;
        }

        .icon {
            font-size: 50px;
            color: #d32f2f;
            margin-bottom: 15px;
        }

        .footer {
            margin-top: 20px;
            font-size: 13px;
            color: #888;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="icon">❌</div>
    <h1>Ocurrió un error</h1>
    
    <%
        String mensaje = request.getParameter("mensaje");
        if (mensaje != null && !mensaje.trim().isEmpty()) {
    %>
        <p><%= mensaje %></p>
    <%
        } else {
    %>
        <p>Ha ocurrido un error inesperado. Por favor, inténtalo de nuevo más tarde.</p>
    <%
        }
    %>

    <a href="login.jsp">⬅ Volver al registro</a>

    <div class="footer">Sistema de Cultivos © 2025</div>
</div>

</body>
</html>
