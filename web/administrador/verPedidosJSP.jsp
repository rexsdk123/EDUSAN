<%@page import="paquetito.verPedidos"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.sql.Timestamp"%>
<%@page import="paquetito.insertarDatosGeneral"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>PEDIDOS</title>
        <link rel="stylesheet" href="CSS/verPedidosJSP.css">
    </head>
    <body>


        <h1>EDUSAN: PEDIDOS DE CLIENTES</h1>

        <h3>Bienvenido <%= request.getRemoteUser()%></h3>

        <div class="tabs">

            <a href="verPedidosJSP.jsp?tipo=activo" class="link">Pedidos Activos</a>

            <a href="verPedidosJSP.jsp?tipo=finalizado" class="link">Pedidos Completados</a>
            
            <a href="estadisticasAdmin.jsp" class="link">Estadísticas</a>

        </div>

        <%

            String tipo = request.getParameter("tipo");

            if (tipo == null) {
                tipo = "activo";
            }

            verPedidos DP = new verPedidos();
            ArrayList<insertarDatosGeneral> rentitas;
            if (tipo.equals("finalizado")) {
                rentitas = DP.obtenerPedidosFinalizados();
            } else {
                rentitas = DP.obtenerDatitos();
            }

            if (rentitas.isEmpty()) {
        %>

        <h1>Enhorabuena!!</h1>
        <h2>No hay ninguna renta en curso</h2>

        <%
        } else {

            int tamanoArray = rentitas.size();

            for (int i = 0; i < tamanoArray; i++) {

                insertarDatosGeneral datito = rentitas.get(i);
        %>

        <table>
            <tr>
                <th>Nombre</th>
                <th>Apellido</th>
                <th>Producto</th>
                <th>Teléfono</th>
                <th>Fecha Inicio</th>
                <th>Fecha Fin</th>
                <th>Hora Inicio</th>
                <th>Hora Fin</th>
                    <% if (!tipo.equals("finalizado")) { %>
                <th>Completar Pedido</th>
                    <% }%>
            </tr>

            <tr>
                <td><%=datito.getNombre()%></td>
                <td><%=datito.getApellido()%></td>
                <td><%=datito.getProducto2()%></td>
                <td><%=datito.getTelefono()%></td>
                <td><%=datito.getFecha_inicio()%></td>
                <td><%=datito.getFecha_fin()%></td>
                <td><%=datito.getHora_inicio()%></td>
                <td><%=datito.getHora_fin()%></td>
                <% if (!tipo.equals("finalizado")) {%>
                <td>
                    <form action="quitarRenta.jsp" method="post" name="formularioEliminar">
                        <input type="submit" name="eliminar" value="Completar" class="enviar">

                        <input type="hidden" name="idEliminar"
                               value="<%=datito.getId_renta()%>">

                        <input type="hidden" name="usuarioEliminar"
                               value="<%=datito.getUsuario()%>">
                    </form>
                </td>
                <% }%>
            </tr>
        </table>

        <table>
            <tr>
                <th>Número (Int/Ext)</th>
                <th>Calle</th>
                <th>Colonia</th>
            </tr>
            <tr>
                <td><%=datito.getNumero()%></td>
                <td><%=datito.getCalle()%></td>
                <td><%=datito.getColonia()%></td>
            </tr>
        </table>            

        <table>
            <tr>
                <th>Método de Pago</th>
                <th>Fecha de pago</th>
                    <%
                        if (datito.getNombre_tarjeta() == null) {
                        } else {
                    %>
                <th>Nombre de la tarjeta</th>
                    <%
                        }
                    %>

            </tr>

            <td><%=datito.getPago_mostrar()%></td>
            
            <td><%= new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm:ss").format(datito.getFecha_pago())%></td>

            <%
                if (datito.getNombre_tarjeta() == null) {
                } else {
            %>
            <td><%=datito.getNombre_tarjeta()%></td>
            <%
                }
            %>

        </table>

        <br><br>


        <%
                }
            }
        %>

        <a href="../index.html" class="volver">Regresar al inicio</a>

    </body>


</html>
