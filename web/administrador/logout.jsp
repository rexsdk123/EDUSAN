<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    try {
        request.logout();
    } catch (Exception e) {
    }

    session.invalidate();

    response.sendRedirect("../index.html");
%>