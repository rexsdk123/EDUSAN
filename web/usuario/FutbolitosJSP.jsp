
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>ARRAYLABS: Futbolitos</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="shortcut icon" href="IMG/inflable.png" type="image/x-icon">
        <link rel="stylesheet" href="CSS/Nstyle.css">
    </head>
    <body>
      <header>
            <div class="MARCA">
                <p><a href="indexJSP.jsp"><b>ARRAYLABS</b></a></p>
            </div>

            <%
                String usuario = (String) session.getAttribute("usuario");
            %>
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
            
            
        <section class="MasArticulos">
            <div class="TituloMA">
                <p>FUTBOLITOS</p>
            </div>

            <div class="Articulos">

                <div class="articulo1">
                    <a href="Futbolitos/futbolitoGrande.jsp">
                        <img src="IMG/futbolitoGrande.jpeg" alt="">
                    </a>
                    <h1>FUTBOLITO GRANDE CAFÉ OSCURO</h1>
                    <p>El clásico joven</p>
                </div>
                <div class="articulo2">
                    <a href="Futbolitos/futbolitoGrande2.jsp">
                        <img src="IMG/futbolitoGrande2.jpeg" alt="">
                    </a>
                    <h1>FUTBOLITO GRANDE CAFÉ</h1>
                    <p>El clásico nacional</p>
                </div>
                <div class="articulo3">
                    <a href="Futbolitos/futbolitoChico.jsp">
                        <img src="IMG/futbolitoChiquito.jpeg" alt="">
                    </a>
                    <h1>FUTBOLITO CHICO</h1>
                    <p>Sin varillas, sin nada de qué preocuparse</p>
                </div>
            </div>
        </section>
            
            
    </body>
</html>
