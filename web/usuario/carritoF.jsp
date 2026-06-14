<%@page import="java.util.ArrayList"%>
<%@page import="paquetito.guardarDatosPedidos"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="CSS/Nstyle3.css" rel="stylesheet" type="text/css">
        <link rel="stylesheet" href="CSS/red.css">
        <link rel="icon" type="image/png"
              href="IMG/inflable.png">
        <title>EDUSAN: Carrito</title>
    </head>
    <body>

        <%
            float totalPagar = 0;

            String usuario = (String) session.getAttribute("usuario");
            String contrasena = (String) session.getAttribute("contrasena");

            if (usuario == null || contrasena == null) {
                out.print("<script>alert('Inicie sesión en una cuenta')</script>");
        %>
        <p class="red">Redirigiendo...</p>
        <%
        } else {

            ArrayList<guardarDatosPedidos> carrito
                    = (ArrayList<guardarDatosPedidos>) session.getAttribute("carrito");
        %>
        <header>
            <div class="MARCA">
                <p><a href="indexJSP.jsp"><b>EDUSAN</b></a></p>
            </div>

            <div class="LINKS">
                <a href="BrincolinesJSP.jsp" class="a1"><b>BRINCOLINES</b></a>
                <a href="InflablesJSP.jsp" class="a2"><b>INFLABLES</b></a>
                <a href="FutbolitosJSP.jsp" class="a3"><b>FUTBOLITOS</b></a>
                <a href="Rockola.jsp" class="a4"><b>ROCKOLA</b></a>
            </div>

            <div class="SESION">
                <%
                    if (usuario == null) {
                %>
                <%
                } else {
                %>
               <a href="verHistorialPedidos.jsp">Ver historial de pedidos</a>
                <a href="carritoF.jsp" class="Carrito">Carrito</a>
                <a href="pedidos.html">Ordenar</a>
                <a href="logout.jsp" class="Inicio">Cerrar sesión</a>
                <%
                    }
                %>
            </div>
        </header>

        <nav>
            <h2>CARRITO DE COMPRAS</h2>
        </nav>

        <main>
            <section>

                <%
                    if (carrito != null && !carrito.isEmpty()) {

                        for (int i = 0; i < carrito.size(); i++) {

                            guardarDatosPedidos datito = carrito.get(i);

                            if (datito.getProducto2().equals("Brincolin chico")) {
                                totalPagar += 400;
                            } else if (datito.getProducto2().equals("Brincolin mediano")) {
                                totalPagar += 500;
                            } else if (datito.getProducto2().equals("Brincolin grande")) {
                                totalPagar += 600;
                            } else if (datito.getProducto2().equals("Brincolin jumbo")) {
                                totalPagar += 800;
                            } else if (datito.getProducto2().equals("Inflable minion")) {
                                totalPagar += 800;
                            } else if (datito.getProducto2().equals("Inflable spiderman")) {
                                totalPagar += 900;
                            } else if (datito.getProducto2().equals("Inflable mario bros")) {
                                totalPagar += 600;
                            } else if (datito.getProducto2().equals("Inflable batman")) {
                                totalPagar += 800;
                            } else if (datito.getProducto2().equals("Inflable castillo")) {
                                totalPagar += 800;
                            } else if (datito.getProducto2().equals("Futbolito grande cafe oscuro")) {
                                totalPagar += 700;
                            } else if (datito.getProducto2().equals("Futbolito grande cafe")) {
                                totalPagar += 700;
                            } else if (datito.getProducto2().equals("Futbolito chico")) {
                                totalPagar += 500;
                            } else if (datito.getProducto2().equals("Rockola")) {
                                totalPagar += 800;
                            }
                %>

                <article>
                    <h3>Producto: <%= datito.getProducto2()%></h3>
                    <p>Fecha inicio: <%= datito.getFecha_inicio()%></p>
                    <p>Fecha fin: <%= datito.getFecha_fin()%></p>
                    <p>Hora inicio: <%= datito.getHora_inicio()%></p>
                    <p>Hora fin: <%= datito.getHora_fin()%></p>

                    <!-- ELIMINAR (por índice) -->
                    <form action="quitarProductoCarrito.jsp" method="post">
                        <input type="hidden" name="idEliminar" value="<%= i%>">
                        <input type="hidden" name="eliminar" value="true">
                        <input type="hidden" name="usuarioEliminar" value="<%= usuario%>">

                        <input type="submit" value="Eliminar" class="enviar">
                    </form>
                </article>

                <%
                    }

                } else {
                %>

                <article>
                    <h3>Agrega un producto</h3>
                    <p>Tu carrito está vacío...</p>
                </article>

                <%
                    }
                %>

            </section>

            <aside>

                <%
                    boolean carritoVacio = (carrito == null || carrito.isEmpty());
                %>

                <%
                    if (carritoVacio) {
                %>
                <h3>Total a Pagar:</h3>
                <p>$0 MXN</p>
                <%
                } else {
                %>
                <h3>Total a Pagar:</h3>
                <p>$<%= totalPagar%> MXN+ envío (Dependiendo la zona en donde se encuentre)</p>
                <%
                    }
                %>


                <form action="establecerOrigenCarrito.jsp" method="post">
                    <input type="submit" name="pagarCuenta" value="Pagar y Ordenar">
                </form>


            </aside>

        </main>

        <%
            }
        %>

    </body>
</html>