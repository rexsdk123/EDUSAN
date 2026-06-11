
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>

<html>
    <head>
        <title>ARRAYLABS: Inflables</title>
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
                <p>INFLABLES</p>
            </div>

            <div class="Articulos">
                <div class="articulo1">
                    <a href="Inflables/minion.jsp">
                        <img src="IMG/minion1.jpeg" alt="">
                    </a>
                    <h1>INFLABLE MINION</h1>
                    <p>Banana, banana!! Lo mejor para los pequeños villanos</p>
                </div>
                <div class="articulo2">
                    <a href="Inflables/spiderman.jsp">
                        <img src="IMG/spiderman1.jpeg" alt="">
                    </a>
                    <h1>INFLABLE SPIDERMAN</h1>
                    <p>Un gran inflable conlleva una gran diversión</p>
                </div>
                <div class="articulo3">
                    <a href="Inflables/marioBros.jsp">
                        <img src="IMG/marioBros5.jpeg" alt="">
                    </a>
                    <h1>INFLABLE MARIO BROS</h1>
                    <p>El mejor dúo de personajes de los videojuegos llega para tu fiesta</p>
                </div>
                <div class="articulo4">
                    <a href="Inflables/batman.jsp">
                        <img src="IMG/batman2.jpeg" alt="">
                    </a>
                    <h1>INFLABLE BATMAN</h1>
                    <p>SOY BATMAN!!!</p>
                </div>
            </div>
            <br><br>
            <div class="Articulos">
                <div class="articulo1">
                    <a href="Inflables/castillo.jsp">
                        <img src="IMG/castillo6.jpeg" alt="">
                    </a>
                    <h1>INFLABLE CASTILLO</h1>
                    <p>Un reino de aventuras sin límites</p>
                </div>
            </div>
        </section>
    </body>
</html>
