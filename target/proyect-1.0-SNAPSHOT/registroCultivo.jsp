<%-- Archivo: registroCultivo.jsp --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Registro de Nuevo Cultivo - AgroSmart</title>
        <%-- Opcional: Incluir Bootstrap para un mejor diseño --%>
        <link rel="stylesheet" type="text/css" href="css/estilo.css">
        <style>
    .background-image {
      position: fixed;     
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      object-fit: cover;   
      z-index: -1;         
    }
  </style>
<img src="imagenes/fondo.png" alt="Fondo" class="background-image">
    </head>
    <body>
        <div class="container mt-5">
            <h2>Registro de Cultivo</h2>
            
           
            <form action="CultivoServlet" method="POST">
                
              
                <input type="hidden" name="action" value="registrar">
                
                <hr>
                <h4>Datos del Cultivo</h4>
                
                <div class="form-group">
                    <label for="fechaSiembra">Fecha de Siembra:</label>
                    
                    <input type="date" class="form-control" name="fechaSiembra" required>
                </div>

                <div class="form-group">
                    <label for="nombrePlanta">Nombre de la Planta:</label>
                    <input type="text" class="form-control" name="nombrePlanta" placeholder="Ej: Maíz, Trigo" required>
                </div>

                <div class="form-group">
                    <label for="tipoCultivo">Tipo de Cultivo:</label>
                    <select class="form-control" name="tipoCultivo">
                        <option value="Cereal">Cereal</option>
                        <option value="Hortaliza">Hortaliza</option>
                        <option value="Frutal">Frutal</option>
                        <option value="Otro">Otro</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="zona">Zona Geográfica:</label>
                    <input type="text" class="form-control" name="zona" placeholder="Ej: Zona Norte, Lote 3" required>
                </div>
                
                <div class="form-group">
                    <label for="municipio">Municipio:</label>
                    <input type="text" class="form-control" name="municipio" placeholder="Ej: Pasto, Ipiales" required>
                </div>
                
                <hr>
                <h4>Datos del Cliente</h4>
                
                <div class="form-group">
                    <label for="nombreCliente">Nombre del Cliente:</label>
                    <input type="text" class="form-control" name="nombreCliente" required>
                </div>
                
                <div class="form-group">
                    <label for="direccionCliente">Dirección del Cliente:</label>
                    <input type="text" class="form-control" name="direccionCliente" required>
                </div>
                
                <div class="form-check">
                    <input type="checkbox" class="form-check-input" name="tieneMembresia" value="true">
                    <label class="form-check-label" for="tieneMembresia">¿Tiene membresía activa?</label>
                </div>
                <br>
                
                <button type="submit" class="btn btn-primary">Registrar Cultivo</button>
                <a href="index.jsp" class="btn btn-secondary">Volver al Inicio</a>
            </form>
        </div>
    </body>
</html>
