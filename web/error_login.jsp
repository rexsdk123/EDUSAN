<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Debug Login</title>
         <link rel="shortcut icon" href="IMG/inflable.png" type="image/x-icon">
    </head>
    <body>

        <h2>Error de autenticación</h2>

        <p><b>URI solicitada:</b>
            <%= request.getAttribute("jakarta.servlet.forward.request_uri")%>
        </p>

        <p><b>Usuario autenticado:</b>
            <%= request.getRemoteUser()%>
        </p>

        <p><b>Principal:</b>
            <%= request.getUserPrincipal()%>
        </p>

        <p><b>Rol ADMIN:</b>
            <%= request.isUserInRole("ADMIN")%>
        </p>

        <p><b>Rol USUARIO:</b>
            <%= request.isUserInRole("USUARIO")%>
        </p>

        <p><b>Rol USUARIO2:</b>
            <%= request.isUserInRole("USUARIO2")%>
        </p>

    </body>
</html>