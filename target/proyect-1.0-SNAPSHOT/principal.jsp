<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Modelo.DatoUsuario"%>
<%
    DatoUsuario datosPersonales = (DatoUsuario) session.getAttribute("datosPersonales");
    String usuario = (String) session.getAttribute("usuario");
    
    if (datosPersonales == null && usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String nombreUsuario = (datosPersonales != null) ? datosPersonales.getNombre() : usuario;
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AgroSmart Nariño - Menú Principal</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        
        .contenedor-principal {
            background: white;
            border-radius: 25px;
            box-shadow: 0 25px 70px rgba(0,0,0,0.4);
            padding: 45px;
            max-width: 600px;
            width: 100%;
        }
        
        .encabezado {
            text-align: center;
            margin-bottom: 35px;
        }
        
        .encabezado h1 {
            color: #2E7D32;
            font-size: 32px;
            margin-bottom: 10px;
            font-weight: 700;
        }
        
        .bienvenida {
            background: linear-gradient(135deg, #E8F5E9, #C8E6C9);
            padding: 20px;
            border-radius: 15px;
            text-align: center;
            margin-bottom: 30px;
            border-left: 5px solid #2E7D32;
        }
        
        .bienvenida h2 {
            color: #1B5E20;
            font-size: 24px;
            font-weight: 600;
        }
        
        .bienvenida p {
            color: #424242;
            margin-top: 8px;
            font-size: 15px;
        }
        
        .menu-opciones {
            display: grid;
            gap: 15px;
        }
        
        .opcion-menu {
            display: block;
            padding: 20px;
            background: linear-gradient(135deg, #f5f5f5, #e0e0e0);
            border-radius: 15px;
            text-decoration: none;
            color: #333;
            transition: all 0.3s;
            border-left: 5px solid #2E7D32;
        }
        
        .opcion-menu:hover {
            transform: translateX(10px);
            box-shadow: 0 5px 20px rgba(0,0,0,0.2);
            background: linear-gradient(135deg, #E8F5E9, #C8E6C9);
        }
        
        .opcion-menu h3 {
            font-size: 20px;
            color: #2E7D32;
            margin-bottom: 5px;
        }
        
        .opcion-menu p {
            font-size: 14px;
            color: #666;
        }
        
        .boton-cerrar {
            display: block;
            margin-top: 25px;
            padding: 15px;
            background: #f44336;
            color: white;
            text-align: center;
            text-decoration: none;
            border-radius: 12px;
            font-weight: bold;
            font-size: 16px;
            transition: all 0.3s;
        }
        
        .boton-cerrar:hover {
            background: #c62828;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(244, 67, 54, 0.3);
        }
        
        @media (max-width: 600px) {
            .contenedor-principal {
                padding: 30px 20px;
            }
            
            .encabezado h1 {
                font-size: 26px;
            }
            
            .bienvenida h2 {
                font-size: 20px;
            }
        }
    </style>
</head>
<body>
    <div class="contenedor-principal">
        <div class="encabezado">
            <h1>AgroSmart Nariño</h1>
        </div>
        
        <div class="bienvenida">
            <h2>Bienvenido, <%= nombreUsuario %></h2>
            <p>Sistema de Gestión Agrícola</p>
        </div>
        
        <div class="menu-opciones">
            <% if (datosPersonales == null) { %>
                <a href="ingresoDatos.jsp" class="opcion-menu">
                    <h3>Completar Datos Personales</h3>
                    <p>Ingresa tus datos para continuar</p>
                </a>
            <% } else { %>
                <a href="registroCultivo.jsp" class="opcion-menu">
                    <h3>Registrar Nuevo Cultivo</h3>
                    <p>Agrega un nuevo cultivo al sistema</p>
                </a>
                
                <a href="ingresoDatos.jsp" class="opcion-menu">
                    <h3>Mis Datos Personales</h3>
                    <p>Ver o actualizar información personal</p>
                </a>
            <% } %>
        </div>
        
        <a href="LogoutServlet" class="boton-cerrar">
            Cerrar Sesión
        </a>
    </div>
</body>
</html>