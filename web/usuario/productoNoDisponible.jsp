<%-- 
    Document   : productoNoDisponible
    Created on : 11 jun 2026, 12:22:15 p.m.
    Author     : gampl
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>

<html>
    <head>
        <title>EDUSAN: Producto no disponible</title>
    </head>
    <body>

        <h1>Producto no disponible</h1>

        <p>
            El producto <b><%=request.getAttribute("producto")%></b>
            ya se encuentra apartado para la fecha
            <b><%=request.getAttribute("fecha")%></b>.
        </p>

        <button onclick="history.back()">
            Regresar
        </button>

    </body>
</html>