<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>EDUSAN: Error de autenticacion</title>
        <meta charset="UTF-8">
        <link rel="shortcut icon" href="IMG/inflable.png" type="image/x-icon">

        <style>
            *{
                margin:0;
                padding:0;
                box-sizing:border-box;
            }

            body{
                font-family:Arial,sans-serif;
                background:#FAFAFA;
                display:flex;
                justify-content:center;
                align-items:center;
                min-height:100vh;
            }

            .contenedor{
                background:white;
                padding:40px;
                border-radius:16px;
                border:1px solid #E5E7EB;
                text-align:center;
                width:350px;
            }

            h1{
                color:#7F1D1D;
                margin-bottom:15px;
            }

            p{
                color:#4B5563;
                margin-bottom:25px;
            }

            a{
                display:block;
                text-decoration:none;
                background:#B91C1C;
                color:white;
                padding:12px;
                border-radius:8px;
                font-weight:bold;
            }

            a:hover{
                background:#991B1B;
            }
        </style>

    </head>
    <body>


        <%
            String name = (String) request.getAttribute("javax.servlet.forward.request_uri");
            if (name != null && name.contains("/usuario/")) {
        %>
        <div class="contenedor">
            <h1>Acceso denegado</h1>

            <p>
                Fallo el captcha.
            </p>

            <a href="javascript:history.back()">
                Volver a intentar
            </a>
        </div>
        <%
        } else {%>
        <div class="contenedor">
            <h1>Acceso denegado</h1>

            <p>
                Usuario o contraseña incorrectos.
            </p>

            <a href="javascript:history.back()">
                Volver a intentar
            </a>
        </div>
        <%
            }
        %>

    </body>
</html>