<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="shortcut icon" href="IMG/inflable.png" type="image/x-icon">
        <style>
            body {
                font-family: Arial, sans-serif;
                background: #FAFAFA;
                color: #4B5563;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
                margin: 0;
            }

            div {
                background: white;
                padding: 35px;
                border-radius: 16px;
                width: 320px;
                border: 1px solid #E5E7EB;
                text-align: center;
            }

            h1,
            h2,
            h3 {
                text-align: center;
                color: #7F1D1D;
                margin-bottom: 20px;
            }

            .texto {
                width: 100%;
                padding: 10px;
                margin: 8px 0 15px 0;
                border: 1px solid #D1D5DB;
                border-radius: 8px;
                background: white;
                color: #1F2937;
            }

            .texto:focus {
                outline: none;
                border-color: #B91C1C;
            }

            .comprobar {
                width: 100%;
                padding: 12px;
                background: #B91C1C;
                border: none;
                color: white;
                border-radius: 8px;
                cursor: pointer;
                font-weight: bold;
            }

            .comprobar:hover {
                background: #991B1B;
            }

            a {
                display: block;
                text-align: center;
                margin-top: 15px;
                text-decoration: none;
                color: #B91C1C;
            }

            a:hover {
                color: #7F1D1D;
            }

            button[type="submit"] {
                width: 100%;
                border: none;
                border-radius: 8px;
                background: #B91C1C;
                color: white;
                font-size: 17px;
                font-weight: 700;
                padding: 15px;
                cursor: pointer;
                margin-top: 10px;
            }

            button[type="submit"]:hover {
                background: #991B1B;
            }

            button[type="submit"]:active {
                background: #7F1D1D;
            }

            article form button[type="submit"] {
                width: auto;
                padding: 12px 20px;
                margin-top: 15px;
                background: #B91C1C;
            }
        </style>
        <title>Acceso Denegado</title>
    </head>
    <body>
        <div style="text-align: center; margin-top:50px;">
            <h1>Acceso Denegado</h1>
            <br><br>
            <h2>No puede acceder a esta sección</h2>
            <br><br>
            <p>No cuenta con los permisos necesarios para ver esta sección</p>
            <br><br>
            <a href="${pageContext.request.contextPath}/logout">
                Salir
            </a>
        </div>
    </body>
</html>
