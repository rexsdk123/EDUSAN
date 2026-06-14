<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>EDUSAN</title>
        <meta charset="UTF-8">        
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="icon" type="image/png"
              href="IMG/inflable.png">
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
        <script>
            window.onload = function () {
                document.getElementById("usu").reset();
                document.getElementById("contra").reset();
                document.getElementById("verificacion").reset();
            };
        </script>
    </head>
    <body>
        <div>
            <%
                String name = (String) request.getAttribute("javax.servlet.forward.request_uri");
                if (name != null && name.contains("/usuario/")) {
            %>
            <h1>¿Eres un robot?</h1>
            <br><br>
            <form method="post" action="<%= request.getContextPath()%>/j_security_check">
                <input type="hidden" name="j_username" autocomplete="username" required class="texto" value="USUARIO" />
                <br/><br/>
                <label>Escibre SoyHumano:</label>
                <input type="text" name="j_password" autocomplete="current-password" required class="texto" id="verificacion"/>
                <br/><br/><br>
                <button type="submit">Entrar</button>
            </form>
            <%
            } else {%>
            <h1>Administrador</h1>
            <br><br>
            <form method="post" action="<%= request.getContextPath()%>/j_security_check">
                <label>Usuario:</label>
                <input type="text" name="j_username" autocomplete="username" required class="texto" id="usu"/>
                <br/><br/>
                <label>Contraseña:</label>
                <input type="password" name="j_password" autocomplete="current-password" required class="texto" id="contra" />
                <br/><br/><br>
                <button type="submit">Entrar</button>
            </form>
            <%
                }
            %>
            <br>
            <a href="../index.html">Volver</a>
        </div>
    </body>
</html>
