<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>ARRAYLABS: Inflable Batman</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
         <link rel="stylesheet" href="../CSS/productos.css">
        <link rel="shortcut icon" href="img/inflable.png" type="image/x-icon">
        <script>
            document.addEventListener('DOMContentLoaded', () => {
                const posicion = document.querySelector('.imagenesSeguimiento');
                const deslizar = Array.from(posicion.children);
                const botonSiguiente = document.querySelector('.imagenesbotonSig');
                const botonAnterior = document.querySelector('.imagenesbotonAnt');
                let IndexActual = 0;

                function ActualizarImagen() {
                    const carousel-slideAncho = deslizar[0].getBoundingClientRect().width;
                    posicion.style.transform = 'translateX(-' + (carousel-slideAncho * IndexActual) + 'px)';
                }

                botonSiguiente.addEventListener('click', () => {
                    IndexActual = (IndexActual + 1) % deslizar.length;
                    ActualizarImagen();
                });

                botonAnterior.addEventListener('click', () => {
                    IndexActual = (IndexActual - 1 + deslizar.length) % deslizar.length;
                    ActualizarImagen();
                });

            });
        </script>
    </head>
    <body>
        <section class="PP">
            <div class="imgPP">
                <div class="carousel">
                    <button class="imagenesbotonAnt">&#10094;</button>
                    <div class="imagenesSeguimiento">
                        <div class="carousel-slide"><img src="img/batman2.jpeg" alt="Inflable Batman 1"></div>
                        <div class="carousel-slide"><img src="img/batman1.jpeg" alt="Inflable Batman 2"></div>
                        <div class="carousel-slide"><img src="img/batman3.jpeg" alt="Inflable Batman 3"></div>
                        <div class="carousel-slide"><img src="img/batman4.jpeg" alt="Inflable Batman 4"></div>
                        <div class="carousel-slide"><img src="img/batman5.jpeg" alt="Inflable Batman 5"></div>
                        <div class="carousel-slide"><img src="img/batman6.jpeg" alt="Inflable Batman 6"></div>
                        <div class="carousel-slide"><img src="img/batman7.jpeg" alt="Inflable Batman 7"></div>
                        <div class="carousel-slide"><img src="img/batman8.jpeg" alt="Inflable Batman 8"></div>
                        <div class="carousel-slide"><img src="img/batman9.jpeg" alt="Inflable Batman 9"></div>
                    </div>
                    <button class="imagenesbotonSig">&#10095;</button>
                </div>
            </div>

            <div class="infosPP">
                <div class="TextoPP">
                    <div class="TituloPP">
                        <h2>Inflable batman</h2>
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
                        Dimensiones:
                        <br>
                        2 Ancho (metros)
                        <br>
                        4 Largo (metros)
                        <br>
                        2.2 Altura (metros)
                    </div>
                    <div class="botonPP">
                        <a href="../InflablesJSP.jsp"><b>Volver</b></a>
                    </div>
                    <br>
                    <div class="botonPP">
                        <a href="../pedidosMod.jsp?categoria=2&indexSeleccionado=8"><b>Agregar al carrito</b></a>
                    </div>
                </div>
            </div>
        </section>
    </body>
</html>
