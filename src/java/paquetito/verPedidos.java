package paquetito;

import java.sql.*;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;

public class verPedidos {

    public ArrayList<insertarDatosGeneral> obtenerDatitos() {
        ArrayList<insertarDatosGeneral> insertarDatitosGeneralito = new ArrayList<>();

        try {
            String select = """
            select renta.id_renta, cliente.usuario, nombreCte, apellidoCte, telefonoCte, fecha_inicio, fecha_fin, hora_inicio, hora_fin, numero, calle, colonia, nombreProd, metodo_pago, fecha_pago,
            CAST(AES_DECRYPT(num_tarjeta,'p3rs0nal@') AS CHAR) as num_tarjeta, CAST(AES_DECRYPT(nombre_tarjeta,'p3rs0nal@') AS CHAR) as nombre_tarjeta, CAST(AES_DECRYPT(fecha_exp,'p3rs0nal@') AS CHAR) as fecha_exp, CAST(AES_DECRYPT(cvv,'p3rs0nal@') AS CHAR) as cvv,
            case when metodo_pago='efectivo' then 'Efectivo' when metodo_pago='tarjeta'
                 THEN CONCAT(
                        'Tarjeta ****', RIGHT(
                              CAST(AES_DECRYPT(num_tarjeta,'p3rs0nal@') AS CHAR),4
                           ) 
                 ) ELSE metodo_pago
            END AS pago_mostrar
            from renta inner join cliente on cliente.usuario=renta.usuario inner join fecha on renta.id_fecha=fecha.id_fecha inner join direccion
            on direccion.id_direccion=cliente.id_direccion inner join producto on producto.id_producto=renta.id_producto inner join pago on pago.id_pago=renta.id_pago where renta.estado='Activo' order by renta.id_renta desc;
            """;
            Connection con = conexionBase.conectar();
            PreparedStatement sta = con.prepareStatement(select);
            ResultSet rs = sta.executeQuery();

            while (rs.next()) {

                LocalDate fechaInicio = rs.getDate("fecha_inicio").toLocalDate();
                LocalDate fechaFin = rs.getDate("fecha_fin").toLocalDate();

                LocalTime horaInicio = rs.getTime("hora_inicio").toLocalTime();
                LocalTime horaFin = rs.getTime("hora_fin").toLocalTime();

                insertarDatosGeneral rentas = new insertarDatosGeneral();
                rentas.setId_renta(rs.getString("id_renta"));
                rentas.setUsuario(rs.getString("usuario"));
                rentas.setNombre(rs.getString("nombreCte"));
                rentas.setApellido(rs.getString("apellidoCte"));
                rentas.setTelefono(rs.getString("telefonoCte"));

                rentas.setFecha_inicio(fechaInicio);
                rentas.setFecha_fin(fechaFin);
                rentas.setHora_inicio(horaInicio);
                rentas.setHora_fin(horaFin);

                rentas.setNumero(rs.getInt("numero"));
                rentas.setCalle(rs.getString("calle"));
                rentas.setColonia(rs.getString("colonia"));

                rentas.setProducto2(rs.getString("nombreProd"));
                rentas.setPago_mostrar(rs.getString("pago_mostrar"));
                rentas.setNum_tarjeta(rs.getString("num_tarjeta"));
                rentas.setNombre_tarjeta(rs.getString("nombre_tarjeta"));
                rentas.setFecha_exp(rs.getString("fecha_exp"));
                rentas.setCvv(rs.getString("cvv"));

                rentas.setFecha_pago(rs.getTimestamp("fecha_pago"));

                insertarDatitosGeneralito.add(rentas);

            }
            return insertarDatitosGeneralito;

        } catch (Exception error) {
            System.out.println("El error es: " + error);
            return new ArrayList<>();
        }
    }
    
        public ArrayList<insertarDatosGeneral> obtenerPedidosFinalizados() {
        ArrayList<insertarDatosGeneral> insertarDatitosGeneralito = new ArrayList<>();

        try {
            String select = """
            select renta.id_renta, cliente.usuario, nombreCte, apellidoCte, telefonoCte, fecha_inicio, fecha_fin, hora_inicio, hora_fin, numero, calle, colonia, nombreProd, metodo_pago, fecha_pago,
            CAST(AES_DECRYPT(num_tarjeta,'p3rs0nal@') AS CHAR) as num_tarjeta, CAST(AES_DECRYPT(nombre_tarjeta,'p3rs0nal@') AS CHAR) as nombre_tarjeta, CAST(AES_DECRYPT(fecha_exp,'p3rs0nal@') AS CHAR) as fecha_exp, CAST(AES_DECRYPT(cvv,'p3rs0nal@') AS CHAR) as cvv,
            case when metodo_pago='efectivo' then 'Efectivo' when metodo_pago='tarjeta'
                 THEN CONCAT(
                        'Tarjeta ****', RIGHT(
                              CAST(AES_DECRYPT(num_tarjeta,'p3rs0nal@') AS CHAR),4
                           ) 
                 ) ELSE metodo_pago
            END AS pago_mostrar
            from renta inner join cliente on cliente.usuario=renta.usuario inner join fecha on renta.id_fecha=fecha.id_fecha inner join direccion
            on direccion.id_direccion=cliente.id_direccion inner join producto on producto.id_producto=renta.id_producto inner join pago on pago.id_pago=renta.id_pago where renta.estado='Finalizado' order by renta.id_renta desc;
            """;
            Connection con = conexionBase.conectar();
            PreparedStatement sta = con.prepareStatement(select);
            ResultSet rs = sta.executeQuery();

            while (rs.next()) {

                LocalDate fechaInicio = rs.getDate("fecha_inicio").toLocalDate();
                LocalDate fechaFin = rs.getDate("fecha_fin").toLocalDate();

                LocalTime horaInicio = rs.getTime("hora_inicio").toLocalTime();
                LocalTime horaFin = rs.getTime("hora_fin").toLocalTime();

                insertarDatosGeneral rentas = new insertarDatosGeneral();
                rentas.setId_renta(rs.getString("id_renta"));
                rentas.setUsuario(rs.getString("usuario"));
                rentas.setNombre(rs.getString("nombreCte"));
                rentas.setApellido(rs.getString("apellidoCte"));
                rentas.setTelefono(rs.getString("telefonoCte"));

                rentas.setFecha_inicio(fechaInicio);
                rentas.setFecha_fin(fechaFin);
                rentas.setHora_inicio(horaInicio);
                rentas.setHora_fin(horaFin);

                rentas.setNumero(rs.getInt("numero"));
                rentas.setCalle(rs.getString("calle"));
                rentas.setColonia(rs.getString("colonia"));

                rentas.setProducto2(rs.getString("nombreProd"));
                rentas.setPago_mostrar(rs.getString("pago_mostrar"));
                rentas.setNum_tarjeta(rs.getString("num_tarjeta"));
                rentas.setNombre_tarjeta(rs.getString("nombre_tarjeta"));
                rentas.setFecha_exp(rs.getString("fecha_exp"));
                rentas.setCvv(rs.getString("cvv"));

                rentas.setFecha_pago(rs.getTimestamp("fecha_pago"));

                insertarDatitosGeneralito.add(rentas);

            }
            return insertarDatitosGeneralito;

        } catch (Exception error) {
            System.out.println("El error es: " + error);
            return new ArrayList<>();
        }
    }
    

    public boolean completarPedido(int id, ArrayList<insertarDatosGeneral> Arraysito, String usuario) {
        try {
            String update="update renta set estado='Finalizado' where id_renta=?";
            Connection con = conexionBase.conectar();
            PreparedStatement sta = con.prepareStatement(update);
            sta.setInt(1, id);
            int filasAfectaditas = sta.executeUpdate();
            if (filasAfectaditas > 0) {
                for (int i = 0; i < Arraysito.size(); i++) {
                    if (Arraysito.get(i).getUsuario().equals(usuario)) {
                        Arraysito.remove(i);
                        break;
                    }
                }
                System.out.println("Holaaa");
                return true;
            } else {
                System.out.println("AntiHolaaaa");
                return false;
            }
        } catch (Exception error) {
            System.out.println("El error al borrar es: " + error);
            return false;
        }
    }

}
