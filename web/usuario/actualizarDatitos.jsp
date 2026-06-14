<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Actualizar Datos</title>

        <style>

            *{
                margin:0;
                padding:0;
                box-sizing:border-box;
                font-family:Arial,sans-serif;
            }

            body{
                background:#FAFAFA;
                min-height:100vh;
                color:#1F2937;
            }

            header{
                background:white;
                height:70px;
                display:flex;
                align-items:center;
                justify-content:center;
                border-bottom:1px solid #E5E7EB;
            }

            header h1{
                color:#B91C1C;
            }

            .contenedor{
                width:90%;
                max-width:900px;
                margin:40px auto;
                background:white;
                border:1px solid #E5E7EB;
                border-radius:16px;
                padding:40px;
            }

            .titulo-seccion{
                color:#7F1D1D;
                margin-bottom:20px;
            }

            .grupo{
                margin-bottom:20px;
            }

            label{
                display:block;
                margin-bottom:8px;
                font-weight:bold;
                color:#374151;
            }

            input{
                width:100%;
                padding:12px;
                border:1px solid #D1D5DB;
                border-radius:8px;
                font-size:15px;
            }

            input:focus{
                outline:none;
                border-color:#B91C1C;
            }

            input[readonly]{
                background:#F3F4F6;
                cursor:not-allowed;
            }

            .grid{
                display:grid;
                grid-template-columns:1fr 1fr;
                gap:20px;
            }

            hr{
                border:none;
                height:1px;
                background:#E5E7EB;
                margin:30px 0;
            }

            .btn{
                width:100%;
                padding:14px;
                background:#B91C1C;
                color:white;
                border:none;
                border-radius:8px;
                font-size:16px;
                cursor:pointer;
            }

            .btn:hover{
                background:#991B1B;
            }

            .volver{
                display:block;
                text-align:center;
                margin-top:20px;
                text-decoration:none;
                color:#7F1D1D;
            }

        </style>
    </head>

    <body>

        <header>
            <h1>Actualizar Información</h1>
        </header>

        <div class="contenedor">

            <form action="actualizarDatos.jsp" method="post">

                <h2 class="titulo-seccion">Verificación de identidad</h2>

                <div class="grupo">
                    <label>Usuario</label>
                    <input type="text"
                           name="usuario"

                           <%
                               String usuario = (String) session.getAttribute("usuario");
                           %>
                           value="<%=(usuario)%>"
                           readonly>
                </div>

                <div class="grid">

                    <div class="grupo">
                        <label>Contraseña actual</label>
                        <input type="password"
                               name="contrasenaActual"
                               required>
                    </div>

                    <div class="grupo">
                        <label>Teléfono registrado</label>
                        <input type="text"
                               name="telefonoVerificacion"
                               required>
                    </div>

                </div>

                <hr>

                <h2 class="titulo-seccion">Datos nuevos</h2>

                <div class="grid">

                    <div class="grupo">
                        <label>Nombre</label>
                        <input type="text"
                               name="nombreNuevo"
                               required>
                    </div>

                    <div class="grupo">
                        <label>Apellido</label>
                        <input type="text"
                               name="apellidoNuevo"
                               required>
                    </div>

                    <div class="grupo">
                        <label>Teléfono</label>
                        <input type="text"
                               name="telefonoNuevo"
                               required>
                    </div>

                    <div class="grupo">
                        <label>Número</label>
                        <input type="number"
                               name="numeroNuevo"
                               required>
                    </div>

                </div>

                <div class="grupo">
                    <label>Calle</label>
                    <input type="text"
                           name="calleNueva"
                           required>
                </div>

                <div class="grupo">
                    <label>Colonia</label>
                    <input type="text"
                           name="coloniaNueva"
                           required>
                </div>

                <button type="submit" class="btn">
                    Guardar cambios
                </button>

            </form>

            <a href="indexJSP.jsp" class="volver">
                Volver al inicio
            </a>

        </div>

    </body>
</html>