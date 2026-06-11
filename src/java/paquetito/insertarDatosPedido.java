package paquetito;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class insertarDatosPedido {

    public static String resultado = "";

    public static boolean insertarPedidoActualizado(guardarDatosPedidos Datos, String usuario, String contrasena) {

        try {

            String sqlInsertaFecha = "INSERT INTO fecha (fecha_inicio, fecha_fin, hora_inicio, hora_fin) VALUES(?,?,?,?)";

            String sqlInsertaRenta = "INSERT INTO renta (id_fecha, usuario, id_producto, id_pago) VALUES (?,?,?,?)";

            String Sid_fecha = "SELECT id_fecha FROM fecha WHERE fecha_inicio=? AND fecha_fin=? AND hora_inicio=? AND hora_fin=?";
            String Sid_cliente = "SELECT usuario FROM cliente WHERE usuario=? AND contrasena=?";
            String Sid_producto = "SELECT id_producto FROM producto WHERE nombreProd=?";

            Connection con = conexionBase.conectar();

            PreparedStatement PIIFecha = con.prepareStatement(sqlInsertaFecha);
            PreparedStatement PIIRenta = con.prepareStatement(sqlInsertaRenta);
            PreparedStatement PSIFecha = con.prepareStatement(Sid_fecha);
            PreparedStatement PSICliente = con.prepareStatement(Sid_cliente);
            PreparedStatement PSIProd = con.prepareStatement(Sid_producto);

            java.sql.Date sqlFechaInicio = java.sql.Date.valueOf(Datos.getFecha_inicio());
            java.sql.Date sqlFechaFin = java.sql.Date.valueOf(Datos.getFecha_fin());

            java.sql.Time sqlHoraInicio = java.sql.Time.valueOf(Datos.getHora_inicio());
            java.sql.Time sqlHoraFin = java.sql.Time.valueOf(Datos.getHora_fin());

            if (!productoDisponible(
                    Datos.getProducto2(),
                    sqlFechaInicio,
                    sqlFechaFin,
                    sqlHoraInicio,
                    sqlHoraFin)) {

                System.out.println("PRODUCTO YA RENTADO EN ESE HORARIO");

                con.close();
                return false;
            }

            PIIFecha.setDate(1, sqlFechaInicio);
            PIIFecha.setDate(2, sqlFechaFin);
            PIIFecha.setTime(3, sqlHoraInicio);
            PIIFecha.setTime(4, sqlHoraFin);
            PIIFecha.executeUpdate();

            PSIFecha.setDate(1, sqlFechaInicio);
            PSIFecha.setDate(2, sqlFechaFin);
            PSIFecha.setTime(3, sqlHoraInicio);
            PSIFecha.setTime(4, sqlHoraFin);

            PSICliente.setString(1, usuario);
            PSICliente.setString(2, contrasena);

            PSIProd.setString(1, Datos.getProducto2());

            ResultSet rsFecha = PSIFecha.executeQuery();
            ResultSet rsCliente = PSICliente.executeQuery();
            ResultSet rsProducto = PSIProd.executeQuery();

            if (rsFecha.next() && rsCliente.next() && rsProducto.next()) {

                String idFecha = rsFecha.getString("id_fecha");
                String idProducto = rsProducto.getString("id_producto");

                System.out.println("ID PAGO QUE LLEGA: " + Datos.getIdPago());

                PIIRenta.setString(1, idFecha);
                PIIRenta.setString(2, usuario);
                PIIRenta.setString(3, idProducto);
                PIIRenta.setInt(4, Datos.getIdPago());

                PIIRenta.executeUpdate();

                con.close();
                return true;

            } else {
                System.out.println("Error: datos no encontrados");
                con.close();
                return false;
            }

        } catch (Exception error) {
            System.out.println("Error al insertar pedido: " + error);
            return false;
        }
    }

    public String saberNombreProd(int index) {
        int valor = index;
        switch (valor) {
            case 1:
                return "Brincolin chico";
            case 2:
                return "Brincolin mediano";
            case 3:
                return "Brincolin grande";
            case 4:
                return "Brincolin jumbo";
            case 5:
                return "Inflable minion";
            case 6:
                return "Inflable spiderman";
            case 7:
                return "Inflable mario bros";
            case 8:
                return "Inflable batman";
            case 9:
                return "Inflable castillo";
            case 10:
                return "Futbolito grande cafe oscuro";
            case 11:
                return "Futbolito grande cafe";
            case 12:
                return "Futbolito chico";
            case 13:
                return "Rockola";
        }
        return null;
    }

    public static boolean productoDisponible(
            String producto,
            java.sql.Date fechaInicio,
            java.sql.Date fechaFin,
            java.sql.Time horaInicio,
            java.sql.Time horaFin) {

        try {

            Connection con = conexionBase.conectar();

            String sql = """
        SELECT *
        FROM renta r
        INNER JOIN fecha f ON r.id_fecha = f.id_fecha
        INNER JOIN producto p ON r.id_producto = p.id_producto
        WHERE p.nombreProd = ?
        AND (
            (? <= f.fecha_fin AND ? >= f.fecha_inicio)
            AND
            (? < f.hora_fin AND ? > f.hora_inicio)
        )
        """;

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, producto);
            ps.setDate(2, fechaInicio);
            ps.setDate(3, fechaFin);
            ps.setTime(4, horaInicio);
            ps.setTime(5, horaFin);

            ResultSet rs = ps.executeQuery();

            boolean ocupado = rs.next();

            con.close();

            return !ocupado;

        } catch (Exception e) {
            System.out.println("Error al verificar disponibilidad: " + e);
            return false;
        }
    }
    
    public static boolean usuarioYaAparto(
        String usuario,
        String producto,
        java.sql.Date fecha) {

    try {

        Connection con = conexionBase.conectar();

        String sql="""
            SELECT *
            FROM renta r
            INNER JOIN fecha f ON r.id_fecha=f.id_fecha
            INNER JOIN producto p ON r.id_producto=p.id_producto
            WHERE r.usuario=?
            AND p.nombreProd=?
            AND f.fecha_inicio=?
        """;

        PreparedStatement ps=con.prepareStatement(sql);

        ps.setString(1, usuario);
        ps.setString(2, producto);
        ps.setDate(3, fecha);

        ResultSet rs=ps.executeQuery();

        return rs.next();

    } catch(Exception e){
        System.out.println(e);
        return true;
    }

}

}
