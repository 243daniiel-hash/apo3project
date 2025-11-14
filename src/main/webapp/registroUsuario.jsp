<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Registro de Nuevo Usuario</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f9f9f9;
            margin: 50px;
        }
        h1 {
            color: #333;
        }
        form {
            background-color: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px #ccc;
            width: 400px;
        }
        label {
            font-weight: bold;
        }
        input {
            width: 100%;
            margin-bottom: 15px;
            padding: 8px;
        }
        input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            border: none;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background-color: #45a049;
        }
        .links {
            margin-top: 20px;
        }
        .links a {
            color: #007bff;
            text-decoration: none;
        }
        .links a:hover {
            text-decoration: underline;
        }
        .admin-btn {
            display: inline-block;
            background-color: #333;
            color: white;
            padding: 10px;
            border-radius: 5px;
            text-decoration: none;
            margin-top: 10px;
        }
        .admin-btn:hover {
            background-color: #555;
        }
    </style>
</head>
<body>

<h1>Registro de Usuario</h1>

<form method="POST" action="RegistroUsuario">
    <label for="nombre">Nombre Completo:</label><br>
    <input type="text" id="nombre" name="nombre" required><br>

    <label for="cedula">Número de Cédula:</label><br>
    <input type="text" id="cedula" name="cedula" required><br>

    <label for="edad">Edad:</label><br>
    <input type="number" id="edad" name="edad" min="15" required><br>

    <label for="clave">Contraseña:</label><br>
    <input type="password" id="clave" name="clave" required><br>

    <input type="submit" value="Finalizar Registro">
</form>

<div class="links">
    <p>¿Ya tienes cuenta?
        <a href="login.jsp"><b>Inicia Sesión</b></a>
    </p>

    <a href="login.jsp" class="admin-btn">Acceso Administrador</a>
</div>

</body>
</html>
