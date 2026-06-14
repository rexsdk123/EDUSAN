<%@page import="java.util.ArrayList"%>
<%@page import="paquetito.carritoCompras"%>
<%@page import="paquetito.insertarDatosTraerPedido"%>

<%
    String usuario = (String) session.getAttribute("usuario");

    if (usuario == null) {
        response.sendRedirect("indexJSP.jsp");
        return;
    }

    carritoCompras carrito = new carritoCompras();
    ArrayList<insertarDatosTraerPedido> pedidos
            = carrito.obtenerPedidos(usuario);
%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>EDUSAN: Mis pedidos</title>

        <style>

            body{
                background:#FAFAFA;
                color:#1F2937;
                font-family:Arial,sans-serif;
                padding:40px;
            }

            h1{
                text-align:center;
                margin-bottom:40px;
                color:#7F1D1D;
                font-size:2.8rem;
            }

            .pedido{
                background:white;
                border:1px solid #E5E7EB;
                border-radius:16px;
                padding:25px;
                margin-bottom:25px;

                box-shadow:0 4px 10px rgba(0,0,0,0.05);

                transition:transform .2s ease;
            }

            .pedido:hover{
                transform:translateY(-3px);
            }

            .titulo{
                font-size:1.6rem;
                font-weight:bold;
                color:#B91C1C;
                margin-bottom:15px;
            }

            .pedido p{
                color:#4B5563;
                margin:8px 0;
                line-height:1.6;
            }

            .estado{
                display:inline-block;
                margin-top:15px;
                padding:8px 15px;
                border-radius:20px;
                color:white;
                font-weight:bold;
            }

            .numeroPedido{
                color:#7F1D1D;
                font-weight:bold;
                margin-bottom:10px;
            }

            .volver{
                display:block;
                width:fit-content;

                margin:30px auto;

                padding:12px 24px;

                background:#7F1D1D;
                color:white;

                text-decoration:none;
                border-radius:12px;

                font-weight:bold;

                transition:.3s;
            }

            .volver:hover{
                background:#B91C1C;
            }
        </style>

    </head>
    <body>

        <h1>Historial de rentas</h1>

        <%
            if (pedidos.size() == 0) {
        %>

        <h2>Aún no han comenzado las aventuras... pero puedes ordenar desde cualquier instante</h2>

        <%
        } else {

            for (insertarDatosTraerPedido pedido : pedidos) {
        %>

        <div class="pedido">

            <div class="titulo">
                <%=pedido.getProducto()%>
            </div>

            <p>
                Categoría:
                <%=pedido.getCategoria()%>
            </p>

            <p>
                Precio:
                $<%=pedido.getPrecio()%>
            </p>

            <p>
                Fecha inicio:
                <%=pedido.getFI()%>
            </p>

            <p>
                Fecha fin:
                <%=pedido.getFF()%>
            </p>

            <p>
                Hora inicio:
                <%=pedido.getHI()%>
            </p>

            <p>
                Hora fin:
                <%=pedido.getHF()%>
            </p>

            <span class="estado">
                <%
                    String colorEstado = "#16a34a";

                    if (pedido.getEstado().equals("Finalizado")) {
                        colorEstado = "#dc2626";
                    }
                %>

                <span class="estado"
                      style="background:<%=colorEstado%>;">
                    <%=pedido.getEstado()%>
                </span>

        </div>

        <%
                }
            }
        %>
        <a href="indexJSP.jsp" class="volver">Regresar</a>

    </body>
</html>