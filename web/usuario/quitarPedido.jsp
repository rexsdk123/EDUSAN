
<%@page import="java.util.ArrayList"%>
<%@page import="paquetito.insertarDatosGeneral"%>
<%@page import="paquetito.verPedidos"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>EDUSAN: Eliminar renta</title>
        <link rel="stylesheet" href="CSS/quitarPedido.css">
        <link rel="shortcut icon" href="IMG/inflable.png" type="image/x-icon">
    </head>
    <body>
        <%
            verPedidos DP = new verPedidos();
            String eliminar = request.getParameter("eliminar");
            String usuarioEli=request.getParameter("usuarioEliminar");
            ArrayList<insertarDatosGeneral> rentitas = DP.obtenerDatitos();
            int id = Integer.parseInt(request.getParameter("idEliminar"));
            if (eliminar != null && id >= 0) {
                boolean exito = DP.completarPedido(id, rentitas, usuarioEli);
                if (exito == true) {
        %>
        <h1>Renta Eliminada exitosamente</h1>
        <a href="carritoF.jsp">Volver</a>
        <%
        } else {
        %>
        <h1>No fue posible eliminar la renta</h1>
        <%
            }
        } else {
        %>
        <h1>No fue posible eliminar la renta</h1>
        <%
            }
        %>
    </body>
</html>
