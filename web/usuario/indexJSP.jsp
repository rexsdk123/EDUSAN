
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>

<html>
    <head>
        <title>EDUSAN</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="shortcut icon" href="IMG/inflable.png" type="image/x-icon">
        <link rel="stylesheet" href="CSS/Nstyle.css">
    </head>
    <body>
        <header>
            <div class="MARCA">
                <p><a href="indexJSP.jsp"><b>EDUSAN</b></a></p>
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
                <a href="pedidos.html" >Ordenar</a>
                <a href="logout.jsp" class="Inicio">Cerrar sesión</a>
                <%
                    }
                %>
            </div>
        </header>

        <section class="Heroe">
            <img src="IMG/batman1.jpeg" alt="imagen batman" class="imgH">
        </section>

        <section class="Lorem1">
            <div class="Lorem1T">EDUSAN ahora con ARRAYLABS.</div>
            <div class="Lorem2T">Ofrecemos los mejores productos para tus fiestas!!!</div>
        </section>

        <section class="UltimaInfo">
            <div class="ImgU">
                <img src="IMG/actualiza.png" alt="">
                <a href="actualizarDatitos.jsp" class="LinkActualiza">
            </div>
            <div class="TextoU">
                <h1>¿Te mudaste y necesitas cambiar tus datos?</h1>
                <p>Haz click aquí y actualiza tus datos</p>
                </a>
            </div>
        </section>

        <section class="Tresinfos">
            <div class="info1">
                <a href="limpieza.html" class="info11"><h2>Limpieza</h2></a>
            </div>


            <div class="info2">
                <a href="empresa.html"><h2>Empresa</h2></a>
            </div>


            <div class="info3">
                <a href="contactos.html"><h2>Contacto</h2></a>
            </div>


        </section>

        <section class="PP">
            <div class="imgPP">
                <img src="IMG/brincolinNormal.jpeg" alt="Imagen brincolin mediano">
            </div>

            <div class="infosPP">
                <div class="TextoPP">
                    <div class="TituloPP">
                        <h2>Producto popular:</h2>
                        <h2>Brincolin mediano</h2>
                    </div>
                    <div class="ValorPP">
                        $500 MXN
                    </div>
                    <hr>
                    <div class="ImpuestosPP">
                        Envio gratuito <br><br>
                        (IMPORTATE: UNICAMENTE A LOS ALREDEDORES DE IZTAPALAPA)
                    </div>
                    <hr>
                    <div class="InfoPP">
                        Dimensiones:<br>
                        3 Ancho (metros)
                        <br>
                        3 Largo (metros)
                        <br>
                        2.5 Altura (metros)
                    </div>
                </div>
            </div>
        </section>

        <section class="MasArticulos">
            <div class="TituloMA">
                <p>ARTICULO MÁS POPULAR DE CADA SECCIÓN</p>
            </div>
            <div class="Articulos">
                <div class="articulo1">
                    <img src="IMG/brincolinNormal.jpeg" alt="">
                    <h1>BRINCOLINES</h1>
                    <p>Lo clásico de lo clásico. Un trampolín con miles de aventuras por delante.</p>
                </div>
                <div class="articulo2">
                    <img src="IMG/minion1.jpeg" alt="">
                    <h1>INFLABLES</h1>
                    <p>Lo mejor para los peques. Sin duda, otro mundo lleno de aventuras.</p>
                </div>
                <div class="articulo3">
                    <img src="IMG/futbolitoGrande2.jpeg" alt="">
                    <h1>FUTBOLITOS</h1>
                    <p>Un partido de fútbol nunca le cae mal a nadie.</p>
                </div>
                <div class="articulo4">
                    <img src="IMG/rockola1.jpeg" alt="">
                    <h1>ROCKOLA</h1>
                    <p>Todos llevamos al artista dentro. ¡Déjalo salir!</p>
                </div>
            </div>
        </section>
        <section class="UltimaInfo">
            <div class="TextoU">
                <h1>Evita los fraudes</h1>
                <p>Tus pagos están protegidos. Solo solicitamos la información necesaria para procesar pagos con tarjeta de forma segura y nunca compartimos tus datos con terceros.</p>
            </div>
            <div class="ImgU">
                <img src="IMG/fraude.png" alt="">
            </div>
        </section>

        <section class="UltimaInfo">
            <a href="borrarcuenta.html" class="LinkActualiza">
                <div class="TextoU">
                    <h1>¿No crees necesitar más los servicios de EDUSAN?</h1>
                    <p>Haz click aquí y elimina tu cuenta</p>
                </div>
            </a>
            <div class="ImgU">
                <img src="IMG/peligro.png" alt="">
            </div>
        </section>


        <footer class="pie">
            ARRAYLABS
        </footer>
    </body>
</html>

