
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    session.setAttribute("origenPago", "carrito");

    response.sendRedirect("pagarCuenta.jsp");
    return;
%>