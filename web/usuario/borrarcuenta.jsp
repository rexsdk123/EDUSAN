<%-- 
    Document   : borrarcuenta
    Created on : 14 jun 2026, 6:30:22 a.m.
    Author     : gampl
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="paquetito.conexionBase"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>

        <%
            String usuario = request.getParameter("usuario");
            String password = request.getParameter("password");
            String seguridad = request.getParameter("seguridad");
            int filas=0;
    
            try {

                if (!"ELIMINAR MI CUENTA".equals(seguridad)) {
        %>

        <script>
            alert("La frase de seguridad es incorrecta.");
            history.back();
        </script>

    
        
        <%
        } else {
            Connection con = conexionBase.conectar();

            con.setAutoCommit(false);

            try {

                // Borrar rentas
                PreparedStatement psRenta
                        = con.prepareStatement(
                                "DELETE FROM renta WHERE usuario=?");
                psRenta.setString(1, usuario);
                psRenta.executeUpdate();

                // Borrar pagos
                PreparedStatement psPago
                        = con.prepareStatement(
                                "DELETE FROM pago WHERE usuario=?");
                psPago.setString(1, usuario);
                psPago.executeUpdate();

                // Obtener dirección asociada
                PreparedStatement psDir
                        = con.prepareStatement(
                                "SELECT id_direccion FROM cliente "
                                + "WHERE usuario=?");

                psDir.setString(1, usuario);

                ResultSet rs = psDir.executeQuery();

                int idDireccion = -1;

                if (rs.next()) {
                    idDireccion = rs.getInt("id_direccion");
                }

                // Borrar cliente
                PreparedStatement psCliente
                        = con.prepareStatement(
                                "DELETE FROM cliente "
                                + "WHERE usuario=? AND contrasena=?");

                psCliente.setString(1, usuario);
                psCliente.setString(2, password);

                filas = psCliente.executeUpdate();

                // Borrar dirección
                if (filas > 0 && idDireccion != -1) {

                    PreparedStatement psDireccion
                            = con.prepareStatement(
                                    "DELETE FROM direccion "
                                    + "WHERE id_direccion=?");

                    psDireccion.setInt(1, idDireccion);

                    psDireccion.executeUpdate();
                }

                con.commit();

            } catch (Exception e) {

                con.rollback();
                throw e;

            }

            if (filas > 0) {
        %>

        <script>
            alert("La cuenta se eliminó correctamente. Hasta luego...");
            window.location.href = "logout.jsp";
        </script>

        <%
        } else {
        %>

        <script>
            alert("Usuario o contraseña incorrectos.");
            history.back();
        </script>

        <%
                }
            }

        } catch (Exception e) {
        %>

        <script>
            alert("Ocurrió un error al eliminar la cuenta.");
            history.back();
        </script>

        <%
            }
        %>

</html>
