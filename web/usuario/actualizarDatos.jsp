<%@page import="java.sql.*"%>
<%@page import="paquetito.conexionBase"%>
<%
    String usuario = request.getParameter("usuario");

    String contrasenaActual = request.getParameter("contrasenaActual");
    String telefonoVerificacion = request.getParameter("telefonoVerificacion");

    String nombreNuevo = request.getParameter("nombreNuevo");
    String apellidoNuevo = request.getParameter("apellidoNuevo");
    String telefonoNuevo = request.getParameter("telefonoNuevo");

    String numeroNuevo = request.getParameter("numeroNuevo");
    String calleNueva = request.getParameter("calleNueva");
    String coloniaNueva = request.getParameter("coloniaNueva");

    try {

        Connection con = conexionBase.conectar();

        // VERIFICAR IDENTIDAD
        String sqlVerifica
                = "SELECT id_direccion FROM cliente "
                + "WHERE usuario=? AND contrasena=? AND telefonoCte=?";

        PreparedStatement psVerifica
                = con.prepareStatement(sqlVerifica);

        psVerifica.setString(1, usuario);
        psVerifica.setString(2, contrasenaActual);
        psVerifica.setString(3, telefonoVerificacion);

        ResultSet rs = psVerifica.executeQuery();

        if (rs.next()) {

            int idDireccion = rs.getInt("id_direccion");

            // ACTUALIZAR CLIENTE
            String sqlCliente
                    = "UPDATE cliente "
                    + "SET nombreCte=?, "
                    + "apellidoCte=?, "
                    + "telefonoCte=? "
                    + "WHERE usuario=?";

            PreparedStatement psCliente
                    = con.prepareStatement(sqlCliente);

            psCliente.setString(1, nombreNuevo);
            psCliente.setString(2, apellidoNuevo);
            psCliente.setString(3, telefonoNuevo);
            psCliente.setString(4, usuario);

            psCliente.executeUpdate();

            // ACTUALIZAR DIRECCION
            String sqlDireccion
                    = "UPDATE direccion "
                    + "SET numero=?, "
                    + "calle=?, "
                    + "colonia=? "
                    + "WHERE id_direccion=?";

            PreparedStatement psDireccion
                    = con.prepareStatement(sqlDireccion);

            psDireccion.setInt(1, Integer.parseInt(numeroNuevo));
            psDireccion.setString(2, calleNueva);
            psDireccion.setString(3, coloniaNueva);
            psDireccion.setInt(4, idDireccion);

            psDireccion.executeUpdate();

%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Actualización Exitosa</title>
    </head>
    <body>

        <script>
            alert("Datos actualizados correctamente");
            window.location.href = "indexJSP.jsp";
        </script>

    </body>
</html>

<%} else {

%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Error</title>
    </head>
    <body>

        <script>
            alert("Los datos de verificación son incorrectos");
            history.back();
        </script>

    </body>
</html>

<%        }

        con.close();

    } catch (Exception e) {

        out.println("Error: " + e);

    }
%>