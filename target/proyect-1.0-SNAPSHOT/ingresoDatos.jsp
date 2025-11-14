<%-- 
    Document   : ingresoDatos.jsp
    Created on : 11/11/2025, 10:11:48 p. m.
    Author     : PC
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AgroSmart Nariño - Ingreso de Datos Personales</title>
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
            max-width: 650px;
            width: 100%;
        }
        
        .encabezado-logo {
            text-align: center;
            margin-bottom: 35px;
        }
        
        .encabezado-logo h1 {
            color: #2E7D32;
            font-size: 36px;
            margin-bottom: 8px;
            font-weight: 700;
        }
        
        .subtitulo-pagina {
            text-align: center;
            color: #5E35B1;
            font-size: 22px;
            margin-bottom: 12px;
            font-weight: 600;
        }
        
        .descripcion-info {
            text-align: center;
            color: #757575;
            font-size: 15px;
            margin-bottom: 35px;
            line-height: 1.5;
        }
        
        .grupo-campo {
            margin-bottom: 28px;
        }
        
        .grupo-campo label {
            display: block;
            margin-bottom: 10px;
            color: #424242;
            font-weight: 600;
            font-size: 15px;
        }
        
        .grupo-campo input {
            width: 100%;
            padding: 14px 18px;
            border: 2.5px solid #E0E0E0;
            border-radius: 12px;
            font-size: 16px;
            transition: all 0.3s ease;
            font-family: inherit;
        }
        
        .grupo-campo input:focus {
            outline: none;
            border-color: #2E7D32;
            box-shadow: 0 0 0 4px rgba(46, 125, 50, 0.12);
        }
        
        .grupo-campo input:hover {
            border-color: #BDBDBD;
        }
        
        .boton-enviar {
            width: 100%;
            padding: 16px;
            background: #2E7D32;
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 19px;
            font-weight: 700;
            cursor: pointer;
            margin-top: 15px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .boton-enviar:hover {
            background: #1B5E20;
        }
        
        .boton-enviar:active {
            background: #0D4715;
        }
        
        .mensaje-error {
            background: #E53935;
            color: white;
            padding: 15px 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            text-align: center;
            font-weight: 500;
        }
        
        .titulo-seccion {
            color: #5E35B1;
            font-size: 17px;
            font-weight: 700;
            margin: 30px 0 18px 0;
            padding-bottom: 10px;
            border-bottom: 3px solid #E1BEE7;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .texto-ayuda {
            font-size: 13px;
            color: #9E9E9E;
            margin-top: 6px;
            font-style: italic;
        }
        
        @media (max-width: 650px) {
            .contenedor-principal {
                padding: 30px 20px;
            }
            
            .encabezado-logo h1 {
                font-size: 28px;
            }
            
            .subtitulo-pagina {
                font-size: 18px;
            }
        }
    </style>
</head>
<body>
    <div class="contenedor-principal">
        <div class="encabezado-logo">
            <h1>AgroSmart Nariño</h1>
        </div>
        
        <div class="subtitulo-pagina">Ingreso de Datos Personales</div>
        <div class="descripcion-info">Complete la información solicitada para acceder al sistema de gestión agrícola</div>
        
        <% 
            String mensajeError = request.getParameter("error");
            if (mensajeError != null) {
                String textoError = "";
                switch(mensajeError) {
                    case "campos":
                        textoError = "Todos los campos son obligatorios";
                        break;
                    case "edad":
                        textoError = "La edad debe estar entre 18 y 120 años";
                        break;
                    case "formato":
                        textoError = "Formato de datos incorrecto";
                        break;
                    default:
                        textoError = "Error al procesar los datos";
                }
        %>
            <div class="mensaje-error"><%= textoError %></div>
        <% } %>
        
        <form action="DatosPersonalesServlet" method="POST" onsubmit="return validarFormulario()">
            
            <div class="titulo-seccion">INFORMACIÓN PERSONAL</div>
            
            <div class="grupo-campo">
                <label for="nombreCompleto">Nombre Completo</label>
                <input type="text" 
                       id="nombreCompleto" 
                       name="nombreCompleto" 
                       placeholder="Escriba su nombre completo"
                       required
                       minlength="3"
                       maxlength="100"
                       autocomplete="name">
                <div class="texto-ayuda">Ejemplo: María Fernanda López García</div>
            </div>
            
            <div class="grupo-campo">
                <label for="edad">Edad</label>
                <input type="number" 
                       id="edad" 
                       name="edad" 
                       placeholder="Escriba su edad en años"
                       required
                       min="18"
                       max="120">
                <div class="texto-ayuda">Debe ser mayor de 18 años</div>
            </div>
            
            <div class="grupo-campo">
                <label for="cedulaIdentidad">Cédula de Identidad</label>
                <input type="text" 
                       id="cedulaIdentidad" 
                       name="cedulaIdentidad" 
                       placeholder="Escriba su número de cédula"
                       required
                       minlength="6"
                       maxlength="20"
                       pattern="[0-9]+">
                <div class="texto-ayuda">Solo números, sin puntos ni espacios</div>
            </div>
            
            <div class="grupo-campo">
                <label for="residenciaActual">Residencia Actual</label>
                <input type="text" 
                       id="residenciaActual" 
                       name="residenciaActual" 
                       placeholder="Escriba su dirección completa"
                       required
                       minlength="10"
                       maxlength="200"
                       autocomplete="street-address">
                <div class="texto-ayuda">Dirección completa: calle, número, barrio, municipio</div>
            </div>
            
            <button type="submit" class="boton-enviar">
                Ingresar al Sistema
            </button>
        </form>
    </div>
    
    <script>
        function validarFormulario() {
            const nombreCompleto = document.getElementById('nombreCompleto').value.trim();
            const edad = parseInt(document.getElementById('edad').value);
            const cedulaIdentidad = document.getElementById('cedulaIdentidad').value.trim();
            const residenciaActual = document.getElementById('residenciaActual').value.trim();
            
            if (nombreCompleto.length < 3) {
                alert('El nombre debe tener al menos 3 caracteres');
                document.getElementById('nombreCompleto').focus();
                return false;
            }
            
            if (isNaN(edad) || edad < 18 || edad > 120) {
                alert('La edad debe estar entre 18 y 120 años');
                document.getElementById('edad').focus();
                return false;
            }
            
            if (cedulaIdentidad.length < 6) {
                alert('La cédula debe tener al menos 6 dígitos');
                document.getElementById('cedulaIdentidad').focus();
                return false;
            }
            
            if (!/^\d+$/.test(cedulaIdentidad)) {
                alert('La cédula solo debe contener números');
                document.getElementById('cedulaIdentidad').focus();
                return false;
            }
            
            if (residenciaActual.length < 10) {
                alert('La dirección debe ser más específica (mínimo 10 caracteres)');
                document.getElementById('residenciaActual').focus();
                return false;
            }
            
            return true;
        }
        
        let enviado = false;
        document.querySelector('form').addEventListener('submit', function() {
            if (enviado) {
                return false;
            }
            enviado = true;
            document.querySelector('.boton-enviar').textContent = 'Procesando...';
        });
    </script>
</body>
</html>