
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>ARRAYLABS: Rockola</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="shortcut icon" href="IMG/inflable.png" type="image/x-icon">
        <link rel="stylesheet" href="CSS/Nstyle.css">
    </head>
    <style>
        .carousel {
            position: relative;
            width: 550px;
            height: 100%;
            overflow: hidden;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            background: white;
        }

        .imagenesSeguimiento {
            display: flex;
            height: 100%;
        }

        .deslizador {
            width: 550px;
            height: 100%;
        }

        .deslizador img {
            width: 100%;
            height: 100%;
            object-fit: contain;
        }

        .imagenesbotonAnt,
        .imagenesbotonSig {
            position: absolute;
            top: 50%;
            background: #B91C1C;
            color: white;
            border: none;
            font-size: 22px;
            padding: 10px 15px;
            cursor: pointer;
            z-index: 10;
            border-radius: 8px;
        }

        .imagenesbotonAnt:hover,
        .imagenesbotonSig:hover {
            background: #991B1B;
        }

        .imagenesbotonAnt {
            left: 10px;
        }

        .imagenesbotonSig {
            right: 10px;
        }

        .PP {
            min-height: 100vh;
            width: 100%;
            display: flex;
            align-items: center;
            background: #FAFAFA;
        }

        .imgPP {
            height: 650px;
            width: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .imgPP img {
            height: 100%;
            width: 550px;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            background: white;
        }

        .infosPP {
            height: 100%;
            width: 50%;
            display: flex;
            justify-content: center;
        }

        .TextoPP {
            width: 60%;
            background: white;
            border: 1px solid #E5E7EB;
            border-radius: 16px;
            padding: 35px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        hr {
            border: none;
            height: 1px;
            background: #E5E7EB;
            margin-top: 8px;
            margin-bottom: 0;
        }

        .TituloPP {
            font-size: 20px;
            margin-bottom: 10px;
            color: #7F1D1D;
        }

        .ValorPP,
        .ImpuestosPP,
        .InfoPP,
        .botonPP {
            font-family: Arial, sans-serif;
            margin-top: 5px;
            font-size: large;
        }

        .ValorPP {
            color: #B91C1C;
            font-size: 2rem;
            font-weight: bold;
        }

        .DefPP,
        .PenaPP,
        .InfoExtraPP {
            font-family: Arial, sans-serif;
            letter-spacing: 1px;
            display: flex;
            justify-content: space-between;
            color: #4B5563;
        }

        .InfoPP {
            color: #4B5563;
            line-height: 1.7;
        }

        .botonPP {
            margin-top: 20px;
            margin-bottom: 20px;
        }

        .botonPP a {
            display: flex;
            justify-content: center;
            padding: 12px;
            border-radius: 8px;
            background: #B91C1C;
            text-decoration: none;
            color: white;
            font-weight: bold;
            letter-spacing: 1px;
        }

        .botonPP a:hover {
            background: #991B1B;
        }

        .link333 {
            margin-left: 10px;
            color: #B91C1C;
            text-decoration: none;
        }

        .link333:hover {
            color: #7F1D1D;
        }
    </style>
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


        <section class="PP">
            <div class="imgPP">
                <div class="carousel-slide"><img src="IMG/rockola1.jpeg" alt="Rockola"></div>
            </div>
            <div class="infosPP">
                <div class="TextoPP">
                    <div class="TituloPP">
                        <h2>Rockola</h2>
                    </div>
                    <div class="ValorPP">
                        $800 MXN
                    </div>
                    <hr>
                    <div class="ImpuestosPP">
                        Envio gratuito <br><br>
                        (IMPORTATE: UNICAMENTE A LOS ALREDEDORES DE IZTAPALAPA)
                    </div>
                    <hr>
                    <div class="InfoPP">
                        Dimensiones:<br>
                        40 Ancho (centimetros)
                        <br>
                        1 Largo (metros)
                        <br>
                        2 Altura (metros)
                    </div>
                    <div class="botonPP">
                        <a href="indexJSP.jsp"><b>Volver</b></a>
                    </div>
                    <br>
                    <div class="botonPP">
                        <a href="pedidosMod.jsp?categoria=4&indexSeleccionado=13"><b>Agregar al carrito</b></a>
                    </div>
                </div>
            </div>
        </section>
    </body>
</html>

