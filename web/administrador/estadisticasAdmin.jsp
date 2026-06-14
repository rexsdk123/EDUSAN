<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="paquetito.estadisticasAdmin"%>
<%@page import="java.util.ArrayList"%>
<%@page import="paquetito.productoTop"%>
<%
    estadisticasAdmin est = new estadisticasAdmin();

    int rentas = est.totalRentas();
    int clientes = est.totalClientes();
    int productos = est.totalProductos();
    int activas = est.rentasActivas();
    int totalSemanal = est.rentasActivasTotalSemanal();

    float ingresos = est.ingresosTotales();

    String metodoPago = est.metodoMasUsado();
    String productoTop = est.productoMasRentado();
    String clienteTop = est.clienteMasFrecuente();

    int barraRentas = Math.min(rentas * 5, 100);
    int barraClientes = Math.min(clientes * 5, 100);
    int barraProductos = Math.min(productos * 8, 100);
    int porcentajeActivas = (rentas > 0) ? (activas * 100 / rentas) : 0;

    String ingresosFormateados = String.format("%,.2f", ingresos);

    int tarjeta = est.totalTarjeta();
    int efectivo = est.totalEfectivo();

    int totalPagos = tarjeta + efectivo;

    int porcentajeTarjeta = 0;

    if (totalPagos > 0) {
        porcentajeTarjeta
                = (tarjeta * 100) / totalPagos;
    }

    ArrayList<productoTop> top = est.topProductos();
%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Estadísticas</title>
        <link rel="stylesheet" href="CSS/estadisticasAdmin.css">

    </head>

    <body>

        <div class="contenedor">
            <h1>EDUSAN: Estadísticas</h1>

            <h3>Bienvenido <%= request.getRemoteUser()%></h3>

            <div class="tabs">

                <a href="verPedidosJSP.jsp?tipo=activo" class="link">Pedidos Activos</a>

                <a href="verPedidosJSP.jsp?tipo=finalizado" class="link">Pedidos Completados</a>

                <a href="estadisticasAdmin.jsp" class="link">Estadísticas</a>

            </div>

            <br><br>


            <div class="graficas">
                <div class="grafica">

                    <h2>Productos Más Rentados</h2>

                    <%

                        int maximo = 1;

                        for (productoTop p : top) {

                            if (p.getTotal() > maximo) {

                                maximo = p.getTotal();

                            }
                        }

                        for (productoTop p : top) {

                            int porcentaje
                                    = (p.getTotal() * 100) / maximo;

                    %>

                    <div class="barra">

                        <span>

                            <%=p.getNombre()%> se ha rentado: 

                            <%=p.getTotal()%>

                        </span>

                        <div class="fondo">

                            <div class="relleno"

                                 style="width:<%=porcentaje%>%">

                            </div>

                        </div>

                    </div>

                    <%

                        }

                    %>

                </div>

                <div class="grafica">
                    <h2>Rentas Activas por semana</h2>

                    <div class="indicador">

                        <div class="circulo"
                             style="background:
                             conic-gradient(
                             #B91C1C 0deg <%= porcentajeTarjeta * 3.6%>deg,
                             #E5E7EB <%= porcentajeTarjeta * 3.6%>deg 360deg
                             );">

                            <div class="porcentaje">

                                <%=porcentajeTarjeta%>%

                            </div>

                        </div>

                        <div class="nota">

                            <b><%=tarjeta%></b>

                            pagos con tarjeta de

                            <b><%=totalPagos%></b>

                            pagos registrados.

                        </div>

                        <div class="bloque-info">

                            <p>
                                <b>Tarjeta:</b>
                                <%=tarjeta%>
                            </p>

                            <p>
                                <b>Efectivo:</b>
                                <%=efectivo%>
                            </p>

                            <p>
                                <b>Método dominante:</b>
                                <%=metodoPago%>
                            </p>

                        </div>

                    </div>
                </div>
            </div>

            <div class="cards">
                <div class="card">
                    <h2>Rentas Totales</h2>
                    <div class="valor"><%=rentas%></div>
                </div>

                <div class="card">
                    <h2>Clientes Registrados</h2>
                    <div class="valor"><%=clientes%></div>
                </div>

                <div class="card">
                    <h2>Productos Disponibles</h2>
                    <div class="valor"><%=productos%></div>
                </div>

                <div class="card">
                    <h2>Rentas Activas</h2>
                    <div class="valor"><%=activas%></div>
                </div>

                <div class="card">
                    <h2>Producto Más Rentado</h2>
                    <div class="texto"><%=productoTop%></div>
                </div>

                <div class="card">
                    <h2>Cliente Más Frecuente</h2>
                    <div class="texto"><%=clienteTop%></div>
                </div>

                <div class="card">
                    <h2>Ingresos Totales</h2>
                    <div class="valor">$<%=ingresosFormateados%></div>
                </div>

                <div class="card">
                    <h2>Método de Pago Más Utilizado</h2>
                    <div class="texto"><%=metodoPago%></div>
                </div>
            </div>

            <a href="../index.html" class="volver">Regresar al inicio</a>
        </div>


    </body>
</html>