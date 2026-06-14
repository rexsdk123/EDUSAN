<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="paquetito.verificarUsuario"%>
<%@page import="paquetito.iniciarSesion"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="icon" type="image/png" href="IMG/inflable.png">
        <link rel="stylesheet" href="CSS/red.css">
        <title>EDUSAN: Sesion iniciada</title>
    </head>
    <body>
        <%
            String usuario = request.getParameter("usuario");
            String contrasena = request.getParameter("contrasena");

            if (usuario == null || usuario.trim().isEmpty()
                    || contrasena == null || contrasena.trim().isEmpty()) {

                out.print("<script>");
                out.print("alert('Debe ingresar usuario y contraseña');");
                out.print("window.location='iniciarSesion.html';");
                out.print("</script>");

            } else {

                verificarUsuario ver = new verificarUsuario();

                if (ver.verificarUsuario(usuario, contrasena)) {

                    iniciarSesion is = new iniciarSesion();
                    is.setIDUsuario(usuario);
                    is.setIDContrasena(contrasena);

                    session.setAttribute("usuario", usuario);
                    session.setAttribute("contrasena", contrasena);

                    out.print("<script>");
                    out.print("alert('Se ha iniciado sesión correctamente');");
                    out.print("window.location='indexJSP.jsp';");
                    out.print("</script>");

                } else {

                    out.print("<script>");
                    out.print("alert('Datos incorrectos');");
                    out.print("window.location='iniciarSesion.html';");
                    out.print("</script>");
                }
            }

        %>

    </body>
    <p class="red">Redirigiendo...</p>
</html>
