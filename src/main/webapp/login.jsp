<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Iniciar Sesión</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #c3f0ca, #a7d8de);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .login-container {
            background: #ffffff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 400px;
            text-align: center;
        }

        h2 {
            color: #2c7a7b;
            margin-bottom: 20px;
        }

        label {
            display: block;
            text-align: left;
            color: #444;
            font-weight: 600;
            margin-top: 10px;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        input[type="text"]:focus,
        input[type="password"]:focus {
            border-color: #2c7a7b;
            box-shadow: 0 0 5px rgba(44, 122, 123, 0.3);
            outline: none;
        }

        input[type="submit"] {
            background: #2c7a7b;
            color: white;
            border: none;
            padding: 12px 20px;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            margin-top: 20px;
            transition: background 0.3s ease;
        }

        input[type="submit"]:hover {
            background: #256f6f;
        }

        .error {
            color: #d32f2f;
            background: #fdecea;
            border: 1px solid #f5c6cb;
            padding: 10px;
            border-radius: 8px;
            margin-bottom: 15px;
        }

        .register {
            margin-top: 20px;
            font-size: 14px;
        }

        .register a {
            color: #2c7a7b;
            text-decoration: none;
            font-weight: bold;
        }

        .register a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<div class="login-container">
    <h2>🔐 Iniciar Sesión</h2>

    <%
        String error = request.getParameter("error");
        if (error != null) {
    %>
        <div class="error">Usuario o contraseña incorrectos. Inténtalo de nuevo.</div>
    <%
        }
    %>

    <form method="POST" action="LoginServlet">
        <label for="usuario">Usuario (Cédula o Nombre):</label>
        <input type="text" id="usuario" name="usuario" required>

        <label for="clave">Contraseña:</label>
        <input type="password" id="clave" name="clave" required>

        <input type="submit" value="Iniciar Sesión">
    </form>

    <div class="register">
        ¿No tienes cuenta? 
        <a href="registroUsuario.jsp">Regístrate aquí</a>.
    </div>
</div>

</body>
</html>
